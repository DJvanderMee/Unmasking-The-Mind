"""Reconstructed PsychoPy task for the naturalistic social-interaction paradigm.

Run inside PsychoPy Standalone for the real experiment:
    python social_interaction_task.py

Run a headless, accelerated timing/logging test:
    python social_interaction_task.py --dry-run
"""

from __future__ import annotations

import argparse
import csv
import json
import time
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Callable, Iterable


BASE_DIR = Path(__file__).resolve().parent
DEFAULT_CONFIG = BASE_DIR / "task_config.json"


@dataclass(frozen=True)
class Period:
    code: str
    display_label: str
    output_label: str
    duration_seconds: float
    instruction: str


def load_config(path: Path) -> dict:
    with path.open("r", encoding="utf-8") as stream:
        return json.load(stream)


def build_periods(
    config: dict,
    *,
    test_mode: bool = False,
    dry_run: bool = False,
) -> list[Period]:
    if dry_run:
        duration_key = "dry_run_duration_seconds"
    elif test_mode:
        duration_key = "test_duration_seconds"
    else:
        duration_key = "duration_seconds"
    periods = []
    for entry in config["periods"]:
        duration = entry.get(duration_key, entry["duration_seconds"])
        periods.append(
            Period(
                code=entry["code"],
                display_label=entry["display_label"],
                output_label=entry["output_label"],
                duration_seconds=float(duration),
                instruction=entry["instruction"],
            )
        )
    return periods


class TimestampLogger:
    fieldnames = (
        "participant_left",
        "participant_right",
        "run_id",
        "period_order",
        "period_code",
        "period_label",
        "event",
        "planned_duration_seconds",
        "elapsed_seconds",
        "utc_timestamp",
        "local_timestamp",
        "status",
    )

    def __init__(
        self,
        output_path: Path,
        participant_left: str,
        participant_right: str,
        run_id: str,
    ):
        self.output_path = output_path
        self.participant_left = participant_left
        self.participant_right = participant_right
        self.run_id = run_id
        output_path.parent.mkdir(parents=True, exist_ok=True)
        self._stream = output_path.open("w", encoding="utf-8", newline="")
        self._writer = csv.DictWriter(self._stream, fieldnames=self.fieldnames)
        self._writer.writeheader()
        self._stream.flush()

    def record(
        self,
        *,
        period_order: int,
        period: Period,
        event: str,
        elapsed_seconds: float,
        status: str = "completed",
    ) -> None:
        now_local = datetime.now().astimezone()
        self._writer.writerow(
            {
                "participant_left": self.participant_left,
                "participant_right": self.participant_right,
                "run_id": self.run_id,
                "period_order": period_order,
                "period_code": period.code,
                "period_label": period.output_label,
                "event": event,
                "planned_duration_seconds": f"{period.duration_seconds:.3f}",
                "elapsed_seconds": f"{elapsed_seconds:.6f}",
                "utc_timestamp": now_local.astimezone(timezone.utc).isoformat(timespec="milliseconds"),
                "local_timestamp": now_local.isoformat(timespec="milliseconds"),
                "status": status,
            }
        )
        self._stream.flush()

    def close(self) -> None:
        self._stream.close()


def run_dry_task(
    periods: Iterable[Period],
    logger: TimestampLogger,
    *,
    sleep: Callable[[float], None] = time.sleep,
) -> None:
    task_start = time.perf_counter()
    for order, period in enumerate(periods, start=1):
        start = time.perf_counter()
        logger.record(
            period_order=order,
            period=period,
            event="start",
            elapsed_seconds=start - task_start,
        )
        sleep(period.duration_seconds)
        end = time.perf_counter()
        logger.record(
            period_order=order,
            period=period,
            event="end",
            elapsed_seconds=end - task_start,
        )


def format_duration_nl(duration_seconds: float) -> str:
    if duration_seconds % 60 == 0:
        minutes = int(duration_seconds // 60)
        unit = "minuut" if minutes == 1 else "minuten"
        return f"{minutes} {unit}"
    seconds = int(duration_seconds)
    unit = "seconde" if seconds == 1 else "seconden"
    return f"{seconds} {unit}"


def run_psychopy_task(
    config: dict,
    periods: list[Period],
    logger: TimestampLogger,
    *,
    test_mode: bool = False,
) -> None:
    try:
        from psychopy import core, event, sound, visual
    except ImportError as exc:
        raise SystemExit(
            "PsychoPy is not installed in this Python environment. Open this script "
            "from PsychoPy Standalone, or use --dry-run for a headless test."
        ) from exc

    display = config["display"]
    window = visual.Window(
        size=tuple(display["size"]),
        fullscr=bool(display["fullscreen"]),
        color=display["background_color"],
        units="height",
    )
    text_stim = visual.TextStim(
        window,
        color=display["text_color"],
        height=float(display["text_height"]),
        wrapWidth=float(display["wrap_width"]),
        alignText="center",
    )
    signal_config = config["end_signal"]
    signal_tones = [
        sound.Sound(
            value=float(frequency),
            secs=float(signal_config["tone_duration_seconds"]),
            volume=float(signal_config["volume"]),
            hamming=True,
        )
        for frequency in signal_config["frequencies_hz"]
    ]

    def play_end_signal() -> None:
        repetitions = int(signal_config["repetitions"])
        tone_duration = float(signal_config["tone_duration_seconds"])
        tone_gap = float(signal_config["gap_between_tones_seconds"])
        repetition_gap = float(signal_config["gap_between_repetitions_seconds"])

        for repetition in range(repetitions):
            for tone_index, tone in enumerate(signal_tones):
                tone.play()
                core.wait(tone_duration)
                if tone_index < len(signal_tones) - 1:
                    core.wait(tone_gap)
            if repetition < repetitions - 1:
                core.wait(repetition_gap)
    task_clock = core.Clock()
    before_ns = time.time_ns()
    anchor_task_s = task_clock.getTime()
    after_ns = time.time_ns()
    task_zero_unix_ns = (before_ns + after_ns) // 2 - round(anchor_task_s * 1_000_000_000)

    keypress_path = logger.output_path.with_name(
        f"{logger.output_path.stem.removesuffix('_timestamps')}_keypresses.csv"
    )
    keypress_stream = None

    def wait_for_space_or_escape(context, period_order="", period_code=""):
        nonlocal keypress_stream
        key, timestamp = event.waitKeys(
            keyList=["space", "escape"], timeStamped=task_clock
        )[0]
        if key == "space":
            if keypress_stream is None:
                keypress_stream = keypress_path.open("w", encoding="utf-8", newline="")
                csv.writer(keypress_stream).writerow([
                    "participant_left", "participant_right", "run_id", "context",
                    "period_order", "period_code", "key", "elapsed_seconds", "keypress_unix_ns",
                ])
            csv.writer(keypress_stream).writerow([
                logger.participant_left, logger.participant_right, logger.run_id, context,
                period_order, period_code, key, f"{timestamp:.6f}",
                task_zero_unix_ns + round(timestamp * 1_000_000_000),
            ])
            keypress_stream.flush()
        return key

    try:
        text_stim.text = config["introduction"]["overview_text"]
        text_stim.draw()
        window.flip()
        if wait_for_space_or_escape("overview") == "escape":
            return

        text_stim.text = config["introduction"]["signal_text"]
        text_stim.draw()
        window.flip()
        if wait_for_space_or_escape("signal_instructions") == "escape":
            return
        play_end_signal()

        text_stim.text = config["introduction"]["ready_text"]
        text_stim.draw()
        window.flip()
        if wait_for_space_or_escape("ready") == "escape":
            return

        for order, period in enumerate(periods, start=1):
            duration_text = format_duration_nl(period.duration_seconds)
            text_stim.text = (
                f"{period.display_label}\n\n"
                f"Duur: {duration_text}\n\n"
                f"Instructie: {period.instruction}\n\n"
                "Druk op de spatiebalk om te beginnen."
            )
            text_stim.draw()
            window.flip()
            if wait_for_space_or_escape("period_start", order, period.code) == "escape":
                logger.record(
                    period_order=order,
                    period=period,
                    event="abort",
                    elapsed_seconds=task_clock.getTime(),
                    status="aborted",
                )
                return

            period_clock = core.Clock()
            logger.record(
                period_order=order,
                period=period,
                event="start",
                elapsed_seconds=task_clock.getTime(),
            )

            while period_clock.getTime() < period.duration_seconds:
                remaining = max(0.0, period.duration_seconds - period_clock.getTime())
                minutes = int(remaining // 60)
                seconds = int(remaining % 60)
                if display["show_countdown"]:
                    text_stim.text = f"{period.display_label}\n\n{period.instruction}\n\n{minutes:02d}:{seconds:02d}"
                else:
                    text_stim.text = ""
                text_stim.draw()
                window.flip()
                if "escape" in event.getKeys(keyList=["escape"]):
                    logger.record(
                        period_order=order,
                        period=period,
                        event="abort",
                        elapsed_seconds=task_clock.getTime(),
                        status="aborted",
                    )
                    return

            logger.record(
                period_order=order,
                period=period,
                event="end",
                elapsed_seconds=task_clock.getTime(),
            )
            play_end_signal()

        text_stim.text = config["completion_text"]
        text_stim.draw()
        window.flip()
        wait_for_space_or_escape("completion")
    finally:
        if keypress_stream is not None:
            keypress_stream.close()
        window.close()
        core.quit()


def safe_identifier(value: str) -> str:
    cleaned = "".join(character for character in value.strip() if character.isalnum() or character in "-_" )
    return cleaned or "unknown"


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", type=Path, default=DEFAULT_CONFIG)
    parser.add_argument("--participant-left", default="")
    parser.add_argument("--participant-right", default="")
    parser.add_argument("--run", default="1")
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument("--test-mode", action="store_true")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    config = load_config(args.config)
    participant_left = args.participant_left
    participant_right = args.participant_right

    if (not participant_left or not participant_right) and not args.dry_run:
        try:
            from psychopy import gui
        except ImportError as exc:
            raise SystemExit(
                "PsychoPy is required for the participant dialog. Use PsychoPy Standalone "
                "or provide --participant together with --dry-run."
            ) from exc
        info = {
            "Participant Left": participant_left,
            "Participant Right": participant_right,
            "Run": args.run,
        }
        dialog = gui.DlgFromDict(info, title="Naturalistic Social Interaction")
        if not dialog.OK:
            return
        participant_left = info["Participant Left"]
        participant_right = info["Participant Right"]
        run_id = info["Run"]
    else:
        participant_left = participant_left or "TEST-L"
        participant_right = participant_right or "TEST-R"
        run_id = args.run

    participant_left = safe_identifier(str(participant_left))
    participant_right = safe_identifier(str(participant_right))
    run_id = safe_identifier(str(run_id))
    test_mode = bool(args.test_mode)
    periods = build_periods(config, test_mode=test_mode, dry_run=bool(args.dry_run))
    stamp = datetime.now().strftime("%Y%m%dT%H%M%S")
    run_label = "TEST_" if args.dry_run or test_mode else ""
    filename = (
        f"{run_label}left-{participant_left}_right-{participant_right}_"
        f"run-{run_id}_{stamp}_timestamps.csv"
    )
    output_path = BASE_DIR / config["output_directory"] / filename
    logger = TimestampLogger(
        output_path,
        participant_left,
        participant_right,
        run_id,
    )

    try:
        if args.dry_run:
            run_dry_task(periods, logger)
            print(output_path)
        else:
            run_psychopy_task(config, periods, logger, test_mode=test_mode)
    finally:
        logger.close()


if __name__ == "__main__":
    main()
