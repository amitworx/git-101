# Git 101: labs and examples

Practice repositories, sample hooks, configs and exercise solutions for the book
*Git 101: Version Control from Your First Commit to Confident Collaboration* by Amit Sharma.

## Quick start

You need a Bash shell and Git 2.40 or newer; the transcripts were made with Git 2.56. A few labs need newer Git: chapter 23 uses `git refs migrate` (Git 2.46), chapter 19 uses hooks in configuration (Git 2.54), and chapter 25 uses `git history` (Git 2.56) and the separate `git filter-repo` tool (`pip install git-filter-repo`). On Windows, use **Git Bash**, which comes with Git for Windows.

```
git clone https://github.com/amitworx/git-101
cd git-101
bash labs/ch01-why-git/setup.sh
cd playground/spice-route
```

Each lab script builds a practice repository inside `playground/`. Running a script again deletes that lab's old copy and builds it fresh, so you can always start over.

The scripts use fixed names, emails and dates, so the commit hashes in your practice repositories match the ones printed in the book.

## Layout

- `labs/chNN-topic/setup.sh`: builds the practice repository for chapter NN.
- `labs/chNN-topic/commands.txt`: the commands the chapter asks you to run.
- `labs/chNN-topic/expected.out`: the exact output printed in the book.
- `lib/common.sh`: helpers the lab scripts share.
- `tests/`: runs every lab and checks its output against `expected.out`.

## Run the tests

```
bash tests/run-all.sh
```

The tests run on Linux, macOS and Windows in GitHub Actions.

## License

MIT. See `LICENSE`.
