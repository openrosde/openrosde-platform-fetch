# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/2.0.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- **Breaking:** The platform on ROS 1 is now `fetch-ros1`, and its workspace moves from `ros/` to `ros1/` (#4).
  Migration: update the core and this repository together, then run `bash ./SWITCH-ROBOT-PLATFORM.bash fetch-ros1`, while the core still accepts the old name `fetch` with a warning.
- Every command that moves the real robot has a warning beside it, and `README.md` says what has run on real hardware so far (#4).

### Removed

- **Breaking:** The Terminator layouts are gone, since `RUN-TMUX-SESSION.bash` opens the same terminals (#4).

### Fixed

- The arm stops on an invalid or stale command, where the relay turned an invalid one into its speed limit (#4).
- The example behavior no longer drives to a waypoint inside a wall (#4).
- The bringup reports a restart of the Chrony service that failed (#4).

[Unreleased]: https://github.com/openrosde/openrosde-platform-fetch/commits/dev
