# CSE233 Lab 5: Process Management

This repository is an instructor reference for the CSE233 Operating Systems
Lab 5. It demonstrates process creation with `fork()`, linking multiple C
source files into one executable, and inspecting the shared libraries used by
a program. The remaining lab exercises use Linux shell commands to start,
stop, pause, and resume a process.

## Contents

- `process_creation.c` creates a child process with `fork()`.
- `file1.c` and `file2.c` demonstrate linking two source files together.
- `simple_program.c` is used to inspect dynamic library dependencies.
- `answers.txt` explains each exercise and the roles of the linker and loader.
- `Makefile` provides build, run, loader-inspection, and clean targets.

## Requirements

- Linux (Ubuntu, Debian, or another distribution)
- GCC and GNU Make
- `ldd` for the shared-library exercise

On Ubuntu or Debian, install the compiler and Make with:

```sh
sudo apt update
sudo apt install build-essential
```

`ldd` is included with the standard C library tools on most Linux systems.

## Build and run

Compile all programs:

```sh
make
```

Run each C program:

```sh
make run
```

Inspect the simple program's shared-library dependencies:

```sh
make run-loader
```

Remove generated executable files:

```sh
make clean
```

The `fork()` example prints a parent-process line and a child-process line.
Their order can vary. The two-file example prints:

```text
Hello from file1!
```

The loader example prints:

```text
This is a simple program.
```

`ldd` then lists the system libraries used by `simple_program`; exact paths
depend on the Linux distribution and architecture.

## Lab shell exercises

The background-process exercises are shell commands, so GCC does not compile
them. Their explanations and commands are in [`answers.txt`](answers.txt).
For example, `sleep 300 &` starts a background process, `jobs` lists jobs in
the current shell, `kill <PID>` requests termination, and `kill -STOP <PID>` /
`kill -CONT <PID>` pause and resume a process.

## Screenshots

[`screenshots/github-actions-build-and-run.png`](screenshots/github-actions-build-and-run.png)
shows the compiler commands and actual output from the successful Ubuntu
GitHub Actions run. [Open the full build and run log](https://github.com/marwanahmed28/cse233-lab5-process-management-reference/actions/runs/46300736577).

## Support

For a correction or question about the example, open an issue in this
repository and include the command and output you observed.

## Contributing

Improvements are welcome through GitHub issues and pull requests. Please keep
each change focused, update the relevant explanation in `answers.txt`, and
confirm that `make clean all`, `make run`, and `make run-loader` work on Linux.

## Acknowledgments

Prepared as an educational reference from the CSE233 Lab 5 handout. This
README follows the suggested project sections from [Make a README](https://www.makeareadme.com/).

## License

Released under the [MIT License](LICENSE).

## Project status

This is a small teaching example. The code is intentionally limited to the
topics covered by Lab 5.
