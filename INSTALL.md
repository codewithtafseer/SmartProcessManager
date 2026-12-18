# Fedora Installation & Run Guide (Beginner)

These steps assume the final ZIP is named `SmartProcessManager-Fedora-GUI.zip` and is in Fedora's Downloads folder. If the folder inside the ZIP has a different name, use the exact name shown by `ls`.

## 1. Open Terminal

Press `Ctrl + Alt + T`. If that shortcut does not work, open Activities, search for Terminal, and launch it.

## 2. Check 64-bit architecture

```bash
uname -m
```

Expected output on a 64-bit x86 Fedora system:

```text
x86_64
```

## 3. Update Fedora

```bash
sudo dnf upgrade --refresh -y
```

Enter your Fedora account password if requested. Password characters are not shown while typing; that is normal.

## 4. Install all required packages

```bash
sudo dnf install gcc make gtk4-devel pkgconf-pkg-config unzip -y
```

This installs GCC (C compiler), Make (build tool), GTK 4 development files, pkg-config support, and unzip.

## 5. Verify GTK 4

```bash
pkg-config --modversion gtk4
```

A GTK 4 version number should appear. If not, install the packages from Step 4 again and inspect any DNF error.

## 6. Go to Downloads

```bash
cd ~/Downloads
```

List the files:

```bash
ls
```

Make sure `SmartProcessManager-Fedora-GUI.zip` is present. Linux filenames are case-sensitive.

## 7. Extract the ZIP

```bash
unzip SmartProcessManager-Fedora-GUI.zip
```

List the extracted folder:

```bash
ls
```

Enter the project directory:

```bash
cd SmartProcessManager-Fedora-GUI
```

If the folder name differs, use the exact extracted folder name shown by `ls`.

## 8. Confirm the project directory

```bash
pwd
```

Then:

```bash
ls
```

You should see `Makefile`, `src`, `include`, and project documentation.

## 9. Build the application

```bash
make clean
```

Then:

```bash
make
```

If the build succeeds, the executable `spm` should be created. Check it:

```bash
ls -l spm
```

## 10. Run the GUI

```bash
./spm
```

The SPM desktop window should appear. Run it from Fedora's graphical desktop session, not a text-only/headless session.

## 11. Use the application

- Overview: CPU, memory, process count, uptime.
- Process Manager: live process table and search.
- CPU Monitor: CPU percentage.
- Memory Monitor: total/available/used memory.
- Priority Manager: enter PID and choose nice value (-20 to 19).
- Process Controller: enter PID and confirm SIGTERM.
- Alerts: CPU 80% and RAM 85% default thresholds.
- Activity Logs: recorded actions and alerts.
- System Information: Linux distribution, kernel, architecture, hostname, uptime.

## 12. Run it again later

After a successful build, use:

```bash
cd ~/Downloads/SmartProcessManager-Fedora-GUI
./spm
```

If your folder is elsewhere, change the path accordingly. You do not need to rebuild unless the source code changes.

## 13. Rebuild after code changes

```bash
make clean
make
```

Then:

```bash
./spm
```

## 14. Common errors

### `gtk4` not found

```bash
sudo dnf install gtk4-devel pkgconf-pkg-config -y
```

### `gcc: command not found`

```bash
sudo dnf install gcc -y
```

### `make: command not found`

```bash
sudo dnf install make -y
```

### `unzip: command not found`

```bash
sudo dnf install unzip -y
```

### `No such file or directory`

Check where you are:

```bash
pwd
```

List files:

```bash
ls
```

You may be in the wrong directory, or the ZIP may not have been extracted.

### Build errors

Save the full build output:

```bash
make 2>&1 | tee build-error.log
```

Share `build-error.log` with your developer/assistant to diagnose the actual compiler errors.

### Application does not open

Run it from the terminal:

```bash
./spm
```

Read the error output. GTK requires an active graphical display session.

### Permission denied

Do not automatically run the whole application using `sudo`. Normal monitoring should work as your regular user. Linux permissions may prevent changing priority or terminating processes owned by another user.

## 15. VirtualBox / VMware note

If Fedora is inside VirtualBox or VMware, first transfer the ZIP from Windows into Fedora using a shared folder, drag-and-drop (if enabled), or USB. Then follow the same terminal commands above. Shared-folder setup differs between VirtualBox and VMware.

## 16. Safety

- Do not terminate PID 1 or essential system processes.
- Test termination only with a harmless process you started.
- SIGTERM requests graceful termination; it may not stop a process instantly.
- Do not assume an action succeeded unless the application reports that the system call succeeded.
