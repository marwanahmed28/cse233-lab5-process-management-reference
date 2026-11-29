# CSE233 Lab 5 - Process Management

This project contains the examples from Lab 5: creating a process with `fork()`, running and controlling jobs in the shell, linking C files, and checking shared libraries.

## Requirements

Linux, GCC, GNU Make, and `ldd`. On Ubuntu or Debian, install GCC and Make with `sudo apt install build-essential`.

## Build and run

```sh
make
make run
make run-loader
```

`make` builds the programs. `make run` runs them. `make run-loader` runs the simple program and shows its libraries. Run `make clean` to remove the compiled files. See [answers.txt](answers.txt) for explanations and the shell examples.

The parent and child messages can appear in either order.

## Screenshot

This is a text excerpt from the successful Ubuntu run. [Open the GitHub Actions log](https://github.com/marwanahmed28/cse233-lab5-process-management-reference/actions/runs/46300736577).

![Build and run output](screenshots/run-output.png)

## License

MIT. See [LICENSE](LICENSE).

The README sections follow [Make a README](https://www.makeareadme.com/).
