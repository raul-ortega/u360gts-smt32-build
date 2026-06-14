# u360gts STM32 Firmware Builder

This repository provides a Docker-based environment to automatically download and compile the latest native firmware from the [u360gts](https://github.com/raul-ortega/u360gts) repository. 

Using Docker eliminates the need to manually install the ARM GCC toolchain, Make, or any other compilation dependencies on your host machine. The container clones the latest `master` branch, builds the project, and delivers the compiled binaries directly to your local folder.

---

## Prerequisites

You only need to have **Docker** installed on your system:
* [Get Docker](https://docs.docker.com/get-docker/)

---

## How to Use It

You can choose between two alternatives: running the pre-built image directly from Docker Hub, or building the Docker image yourself from the source files in this repository.

### Option 1: Run via Docker Hub (Fastest)
You do not need to clone this repository or build anything. Simply run the following command in the terminal folder where you want to receive the compiled firmware files (`.bin` / `.hex`).

**On Linux / macOS:**

```bash
docker run --rm -v "${PWD}":/output raulya/u360gts-stm32:latest
```

**On Windows (Command Prompt - CMD):**

```dos
docker run --rm -v "%cd%":/output raulya/u360gts-stm32:latest
```

**On Windows (PowerShell):**

```PowerShell
docker run --rm -v "${PWD}":/output raulya/u360gts-stm32:latest
```

### Option 2: Build and Run Locally

If you want to customize the environment or prefer to build the Docker image yourself, follow these steps:

**1. Clone this repository:**

```bash
git clone https://github.com/raul-ortega/u360gts-smt32-build.git
cd u360gts-smt32-build
```

**2. Build the Docker image:**

```bash
docker build -t u360gts-stm32:latest .
```

**3. Run the local image to compile the firmware:**

Using the volume flag (-v), the compiled binaries will be copied into your current working directory.

```bash
docker run --rm -v "${PWD}":/output u360gts-stm32:latest
```

## How it Works Under the Hood

1. **Environment Setup:** The container is based on Ubuntu and installs `gcc-arm-none-eabi`, `make`, `cmake`, and `git`.

2. **Fetching Source:** Upon execution `(docker run)`, the container pulls the absolute latest commit from the `u360gts` master branch dynamically.

3. **Compilation:** It automatically invokes the native `make` process.

4. **Artifact Extraction:** The generated `.bin` or `.hex` firmware files are transferred to the `/output` directory, which maps directly back to your host machine's current directory thanks to the `-v` volume flag.

5. **Cleanup:** The `--rm` flag ensures the container safely deletes its temporary runtime files after completion, keeping your system clean.

## License

This build automation tool is provided as-is. For details regarding the firmware itself, please refer to the original [u360gts License](https://github.com/raul-ortega/u360gts).