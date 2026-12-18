# Smart Process Manager (SPM)

A C-based desktop application project for monitoring and managing processes on Fedora Linux. The graphical interface is built with GTK 4, while system information is collected from Linux `/proc` and standard Linux process APIs.

## Project Features

- Dashboard with CPU usage, memory usage, process count, and system uptime.
- Process list showing PID, process name, state, memory usage, nice value, and user ID.
- Search processes by PID or name.
- View and adjust process priority using Linux nice values.
- Request process termination with confirmation.
- CPU and memory threshold alerts.
- Activity logging to `activity.log`.
- System information and uptime display.

> This is an educational Operating Systems Lab project. Actions on processes owned by other users may require additional permissions. The application should normally be run as the logged-in user, not with `sudo`.

## Technology Stack

- Language: C
- GUI: GTK 4
- Build system: GNU Make
- Compiler: GCC
- Platform: Fedora Linux (64-bit, x86_64)
- System interfaces: Linux `/proc`, POSIX/Linux process APIs

## Requirements

Install the required development tools on Fedora:

```bash
sudo dnf install gcc make gtk4-devel pkgconf-pkg-config git -y
```

## Build and Run

Clone the repository:

```bash
git clone https://github.com/YOUR-USERNAME/SmartProcessManager.git
cd SmartProcessManager
```

Build the application:

```bash
make clean
make
```

Run it:

```bash
./spm
```

Replace `YOUR-USERNAME` with the GitHub account that owns the repository.

## Project Structure

```text
SmartProcessManager/
├── src/
│   ├── main.c
│   ├── backend.c
│   └── spm.h
├── docs/
├── scripts/
├── Makefile
├── INSTALL.md
├── TESTING.md
├── TESTING_REPORT.md
├── QUICK_START.txt
└── README.md
```

The exact contents may vary slightly with the project revision.

## Notes and Limitations

- The project targets a modern 64-bit Fedora environment with GTK 4 development packages.
- Fedora 21 (32-bit/i686) is not a suitable build environment for this GTK 4 project.
- Process priority changes and termination requests can be restricted by Linux permissions.
- CPU usage is calculated from successive `/proc/stat` samples; memory information is read from `/proc/meminfo`.
- Successful compilation and GUI execution must be verified on the target Fedora installation. ZIP integrity alone does not prove that the application builds or runs.

## Team

| Name | Roll Number |
|---|---:|
| Tafseer Abbas | 72369 |
| M. Mahin Noor | 72458 |
| Zunaira Aftab | Not provided |

## License

See the `LICENSE` file included in this repository.
