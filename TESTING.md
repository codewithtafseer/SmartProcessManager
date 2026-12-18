# Testing Checklist

Run these checks on Fedora after building and launching the application.

## Build checks

- [ ] `pkg-config --modversion gtk4` returns a version.
- [ ] `make clean` completes.
- [ ] `make` completes without errors.
- [ ] `spm` executable exists.

## GUI checks

- [ ] Application window opens.
- [ ] Sidebar navigation works.
- [ ] Window can be resized.
- [ ] Exit button closes the window.

## Monitoring checks

- [ ] Dashboard shows CPU, RAM, process count, and uptime.
- [ ] CPU percentage changes over time.
- [ ] Memory data is displayed.
- [ ] Process list contains live processes.
- [ ] Search filters by name or exact PID.

## Process operations

- [ ] Priority manager accepts valid PID and nice values.
- [ ] Invalid PID is rejected.
- [ ] Permission failures are displayed.
- [ ] Controller asks for confirmation.
- [ ] PID 1 and the SPM PID are protected.
- [ ] Test SIGTERM only on a harmless process created for testing.

## Logging and system details

- [ ] `activity.log` is created after an event/startup.
- [ ] Activity Logs page displays log contents.
- [ ] System Information page shows kernel and host information.

Record the Fedora release and date of testing. Do not mark a check complete unless it was actually tested.
