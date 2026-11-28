# Operating Systems
## Project Description

This project demonstrates basic Operating Systems concepts using C programming and Linux commands. It covers process creation using `fork()`, managing background processes, stopping and resuming processes, linking multiple C files, and understanding how programs are loaded and their shared libraries are used.

## Features and Exercises

| # | Exercise | What you practice |
|---|----------|-------------------|
| 1 | **Using `fork()` in C** | Creating a child process and telling parent from child by the value `fork()` returns (`process_creation.c`) |
| 2 | **Starting processes in the background** | Running `sleep 300 &` and listing background jobs with `jobs` |
| 3 | **Stopping processes** | Finding a PID with `ps aux \| grep sleep`, ending it with `kill <PID>`, and verifying it is gone |
| 4 | **Pausing and resuming a process** | Using `kill -STOP <PID>` and `kill -CONT <PID>` |
| 5 | **Role of the linker** | Compiling and linking `file1.c` and `file2.c` into one executable, then modifying a file and observing the effect |
| 6 | **Role of the loader** | Using `ldd` on `simple_program` to identify the shared libraries loaded at run time |

## Requirements

- A Linux environment (Ubuntu, Debian, WSL, or a virtual machine)
- `gcc` (GNU Compiler Collection)
- `make`
- `ldd` (pre-installed on most Linux systems)

Install the tools on Ubuntu or Debian:

```bash
sudo apt install gcc make
```

## How to Compile and Run Using the Makefile

Build all programs with one command:

```bash
make
```

This runs the three `gcc` commands in the Makefile:

```bash
gcc process_creation.c -o process_creation
gcc file1.c file2.c -o output_program
gcc simple_program.c -o simple_program
```

Run the programs:

```bash
./process_creation    # Exercise 1
./output_program      # Exercise 5
./simple_program      # Exercise 6
```

List the shared libraries used by `simple_program` (Exercise 6):

```bash
ldd simple_program
```

### Shell commands for Exercises 2 to 4

These exercises are done directly in the terminal, so they are not part of the Makefile:

```bash
sleep 300 &              # start a background process
jobs                     # list background jobs
ps aux | grep sleep      # find the PID
kill <PID>               # stop the process
kill -STOP <PID>         # pause the process
kill -CONT <PID>         # resume the process
```

## Project Structure

```
.
├── Makefile              # builds all three programs with `make`
├── process_creation.c    # Exercise 1: fork()
├── file1.c               # Exercise 5: defines hello()
├── file2.c               # Exercise 5: main() calls hello()
├── simple_program.c      # Exercise 6: program inspected with ldd
└── README.md
```
