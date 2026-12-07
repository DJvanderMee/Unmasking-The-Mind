"""PsychoPy laptop task for the Unmasking the Mind joint finger-tapping task.

The CSV output deliberately preserves the original logfile columns and event
markers. Key presses retain the historical session_1 value; round assignment
is determined from the start_session_N and start_pause_N markers.
"""

import csv
import os
import re
import time
from datetime import datetime

from psychopy import core, event, gui, sound, visual

ROUND_DURATION_S = 24.0
PAUSE_DURATION_S = 5.0


def safe_filename(text):
    text = text.lower().strip()
    text = re.sub(r"[^a-z0-9]+", "_", text)
    return text.strip("_") or "unknown_dyad"


def main():
    while True:
        info = {"Participant left": "", "Participant right": ""}
        dialog = gui.DlgFromDict(info, title="Unmasking the Mind — Finger Tapping")
        if not dialog.OK:
            core.quit()

        participant_left = info["Participant left"].strip()
        participant_right = info["Participant right"].strip()
        if participant_left and participant_right:
            break

        missing_dialog = gui.Dlg(title="Participant IDs required")
        missing_dialog.addText("Enter both the left and right participant IDs.")
        missing_dialog.show()

    logged_ids = f"{participant_left} + {participant_right}"

    win = visual.Window(
        fullscr=True,
        color="black",
        units="height",
        allowGUI=False,
    )
    phase_label = visual.TextStim(
        win,
        text="",
        color="white",
        height=0.08,
        wrapWidth=1.3,
    )
    instruction = visual.TextStim(
        win,
        text=(
            "Finger tapping\n\n"
            "Press the Z and M keys as simultaneously as possible.\n"
            "Do not speak. There is no external pacing cue or leader.\n\n"
            "The task has four rounds, each lasting about 24 seconds,\n"
            "with a 5-second pause between rounds.\n\n"
            "Press SPACE to begin."
        ),
        color="white",
        height=0.035,
        wrapWidth=1.3,
    )
    instruction.draw()
    win.flip()
    event.waitKeys(keyList=["space"])
    event.clearEvents()

    task_clock = core.Clock()
    # Anchor the PsychoPy task clock to Unix time.
    before_ns = time.time_ns()
    anchor_task_s = task_clock.getTime()
    after_ns = time.time_ns()
    task_zero_unix_ns = (before_ns + after_ns) // 2 - round(anchor_task_s * 1_000_000_000)
    ting = sound.Sound(value=1200, secs=0.12, volume=0.5)
    rows = []

    def add_row(event_type, session="X", key="X", identifier="X", timestamp=None):
        if timestamp is None:
            timestamp = task_clock.getTime()
        rows.append(
            {
                "Unnamed: 0": len(rows),
                "type": event_type,
                "session": session,
                "key_pressed": key,
                "ID": identifier,
                "time": timestamp,
                "keypress_unix_ns": (
                    task_zero_unix_ns + round(timestamp * 1_000_000_000)
                    if event_type == "key_press" else None
                ),
            }
        )

    def record_presses():
        # Keep the original logfile convention: key-press rows have session_1.
        # Round membership is recovered from the boundary marker timestamps.
        presses = event.getKeys(keyList=["z", "m"], timeStamped=task_clock)
        for key, timestamp in sorted(presses, key=lambda item: item[1]):
            add_row("key_press", "session_1", key, logged_ids, timestamp)

    def show_phase_until(label, deadline):
        phase_label.text = label
        while task_clock.getTime() < deadline:
            record_presses()
            phase_label.draw()
            win.flip()
        record_presses()

    def save_output():
        output_dir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "data")
        os.makedirs(output_dir, exist_ok=True)
        pair_filename = "_".join(
            sorted(
                [
                    safe_filename(participant_left),
                    safe_filename(participant_right),
                ]
            )
        )
        date_stamp = datetime.now().strftime("%Y-%m-%d")
        filename = f"logfile_fingertapping_{pair_filename}_{date_stamp}.csv"
        output_path = os.path.join(output_dir, filename)

        fieldnames = ["Unnamed: 0", "type", "session", "key_pressed", "ID", "time", "keypress_unix_ns"]
        with open(output_path, "w", newline="", encoding="utf-8") as csv_file:
            writer = csv.DictWriter(csv_file, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(rows)
        return output_path

    for round_number in range(1, 5):
        round_start = task_clock.getTime()
        add_row(f"start_session_{round_number}", timestamp=round_start)
        show_phase_until(f"Round {round_number}", round_start + ROUND_DURATION_S)

        if round_number < 4:
            pause_start = task_clock.getTime()
            add_row(f"start_pause_{round_number}", timestamp=pause_start)
            ting.play()
            show_phase_until("Break", pause_start + PAUSE_DURATION_S)
            ting.play()
        else:
            add_row("end_session_4", timestamp=task_clock.getTime())
            ting.play()

    output_path = save_output()
    completion = visual.TextStim(
        win,
        text=(
            "Task complete\n\n"
            f"Data saved as:\n{os.path.basename(output_path)}\n\n"
            "Press SPACE to close."
        ),
        color="white",
        height=0.04,
        wrapWidth=1.3,
    )
    completion.draw()
    win.flip()
    event.waitKeys(keyList=["space"])
    win.close()

    print(f"Saved fingertapping logfile: {output_path}")
    core.quit()


if __name__ == "__main__":
    main()
