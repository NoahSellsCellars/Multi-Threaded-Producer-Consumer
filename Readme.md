# Multi-Threaded Producer-Consumer System

**Author:** Noah Sellers  
**Language:** C (POSIX Threads)

## Overview

This program is a C-based demonstration of high-concurrency architecture, implementing a multi-process, multi-threaded **producer-consumer** solution.

The system orchestrates data flow between a parent process (Producers) and a child process (Consumers), utilizing **Semaphores**, **Mutexes**, and **Shared Memory** to ensure thread safety and eliminate race conditions.

### Core Functionality
1.  **Producer Layer:** Spawns 10 threads in the parent process. Each generates 500 random numbers (Total: 5,000).
2.  **Data Pipeline:** Transmits data from Parent to Child via a bounded pipe.
3.  **Consumer Layer:** Spawns 20 threads in the child process. Each reads 250 numbers and computes local sums.
4.  **Aggregation:** The child process aggregates all thread calculations and writes the final average to `output.txt`.

---

## Technical Architecture

The architecture relies on a `fork()` to separate the production logic from the consumption logic, using a `pipe()` for Inter-Process Communication (IPC).

### 1. Synchronization (The Bounded Buffer)
To prevent buffer overflow or underflow, the pipe is treated as a **Bounded Buffer** of size 100.
* **Semaphores (Shared Memory):**
    * `open_slots`: Tracks available write space. Initialized to `BUFFER_SIZE`.
    * `full_slots`: Tracks available data to read. Initialized to `0`.
* **Mutexes:**
    * `write_mutex`: Ensures atomic writes by producers.
    * `read_mutex`: Ensures atomic reads by consumers.

### 2. Process & Thread Management
* **Parent Process:** Manages the lifecycle of 10 `producer_threads`.
* **Child Process:** Manages the lifecycle of 20 `consumer_threads` and the shared `sums` array.

---

## Concurrency Concepts Applied

This project demonstrates practical engineering application of the following concepts:

* **Process Management:** Lifecycle management using `fork()` and `wait()`.
* **IPC (Inter-Process Communication):** Unidirectional data flow using `pipe()`.
* **Multithreading:** POSIX thread orchestration (`pthread_create`, `pthread_join`).
* **Race Condition Prevention:** Granular locking using `pthread_mutex_t`.
* **Resource Counting:** Bounded buffer implementation using `sem_t`.
* **Shared Memory:** Memory mapping (`mmap`) to share synchronization primitives across process boundaries.
* **I/O Redirection:** Using `dup2()` to redirect `stdout` to file streams.

---

## How to Run

### Prerequisites
* GCC Compiler
* Linux/Unix Environment (or WSL on Windows)

### 1. Compile

**Method 1: Using Make (Recommended)**
```bash
make