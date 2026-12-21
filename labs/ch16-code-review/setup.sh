#!/usr/bin/env bash
# Chapter 16 lab: review a pull request locally.
# Sam's branch add-due-dates has been revised once after review; the first
# version is kept as add-due-dates-v1 so you can compare them.
#
#   bash labs/ch16-code-review/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo todo-cli
as_person "Alex Kim" "alex@example.com"

write todo.py <<'TXT'
import sys

TASKS = []


def add(title):
    TASKS.append({"title": title})


def show():
    for number, task in enumerate(TASKS, start=1):
        print(f"{number}. {task['title']}")
TXT
write README.md <<'TXT'
# todo-cli

A tiny to-do list for the terminal.
TXT
commit_at "2026-11-20 09:00:00 +0000" "Add task list with add and show"

write .github/CODEOWNERS <<'TXT'
# Each line: a file pattern, then the people or teams who must review it.
*               @alex-kim
/docs/          @sam-patel
*.py            @alex-kim @chen-wei
TXT
commit_at "2026-11-20 10:00:00 +0000" "Add CODEOWNERS"

# Sam's first version of the pull request.
git switch --quiet -c add-due-dates
as_person "Sam Patel" "sam@example.com"
write todo.py <<'TXT'
import sys

TASKS = []


def add(title, due=None):
    TASKS.append({"title": title, "due": due})


def show():
    for number, task in enumerate(TASKS, start=1):
        print(f"{number}. {task['title']}")
TXT
commit_at "2026-11-21 09:00:00 +0000" "Store an optional due date with each task"

write todo.py <<'TXT'
import sys

TASKS = []


def add(title, due=None):
    TASKS.append({"title": title, "due": due})


def show():
    for number, task in enumerate(TASKS, start=1):
        print(f"{number}. {task['title']}")
        print("due:", task['due'])
TXT
commit_at "2026-11-21 09:30:00 +0000" "Show due dates"
git branch --quiet -m add-due-dates add-due-dates-v1

# Meanwhile, main moves on.
git switch --quiet main
as_person "Alex Kim" "alex@example.com"
write README.md <<'TXT'
# todo-cli

A tiny to-do list for the terminal.

Run `python todo.py` to see your tasks.
TXT
commit_at "2026-11-21 11:00:00 +0000" "Explain how to run the tool"

# Sam's second version: rebased onto main, second commit reworked after review.
git switch --quiet -c add-due-dates
as_person "Sam Patel" "sam@example.com"
write todo.py <<'TXT'
import sys

TASKS = []


def add(title, due=None):
    TASKS.append({"title": title, "due": due})


def show():
    for number, task in enumerate(TASKS, start=1):
        print(f"{number}. {task['title']}")
TXT
commit_at "2026-11-22 09:00:00 +0000" "Store an optional due date with each task"

write todo.py <<'TXT'
import sys

TASKS = []


def add(title, due=None):
    TASKS.append({"title": title, "due": due})


def show():
    for number, task in enumerate(TASKS, start=1):
        line = f"{number}. {task['title']}"
        if task["due"]:
            line += f" (due {task['due']})"
        print(line)
TXT
commit_at "2026-11-22 09:30:00 +0000" "Show due dates after the task title"
git switch --quiet main

done_msg todo-cli
