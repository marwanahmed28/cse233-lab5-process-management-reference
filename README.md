# CSE233 Lab 5 - Process Management

This project contains the C and shell examples from Lab 5. They cover process creation with `fork()`, starting and controlling a process from the shell, linking two C files, and checking a program's shared libraries.

## Requirements

- Linux
- GCC and GNU Make
- `ldd` for the loader example

On Ubuntu or Debian, install GCC and Make with `sudo apt install build-essential`.

## Build and run

```sh
make
make run
make run-loader
```

`make` builds the three programs. `make run` runs them all. `make run-loader` runs `simple_program` and then lists its shared-library dependencies with `ldd`. Use `make clean` to remove the built programs.

The parent and child lines from `process_creation` may appear in either order. The shell exercises from the handout are explained in [`answers.txt`](answers.txt).

## Screenshot

The image is a short view of the successful Ubuntu run. [Open the original GitHub Actions log](https://github.com/marwanahmed28/cse233-lab5-process-management-reference/actions/runs/46300736577).

![Build and run output](screenshots/github-actions-build-and-run.png)

## Contributing

For a correction, open an issue or pull request. Please keep the examples within the topics covered in Lab 5.

## License

MIT. See [LICENSE](LICENSE).

## README reference

The sections follow the guidance in [Make a README](https://www.makeareadme.com/).
