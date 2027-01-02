# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/2.0.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- The tests run the example behavior on ROS 1 in Gazebo and check that the robot follows each move, and that it stops when the behavior stops (#10).
- The robot takes part in the benchmark of OpenRoSDE, which gives every robot the same missions in simulation, and the CI runs each mission once (#10).

### Fixed

- The simulated base turns as fast as it is asked to, right after a fast motion too, so that the navigation no longer gives up on a turn (#10).
- The example behavior sends its waypoints in the frame of the map, and no longer in that of the odometry, which drifts (#10).

## [4.0.0-beta.1] - 2026-12-31

Version 4 of the Fetch follows the new names of OpenRoSDE, and stays on ROS 1, since no driver on ROS 2 was found for this robot.
It goes with the core 4.0 of OpenRoSDE.
It is a beta, since this version has never run on a real Fetch, so keep a person beside the robot, with its emergency stop at hand, for its first motions.
When the twist commands of the arm end, they can overlap for some seconds with the pose that the arm goes back to hold (#3).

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

## [3.1.0] - 2026-12-31

The first version of the Fetch in its own repository.
It goes with the core 3.1 of OpenRoSDE.
Do not drive the arm of a real Fetch by twist commands: the relay turns an invalid command into its speed limit, which the next version corrects.

### Added

- The platform `fetch` runs the Fetch Robotics Fetch on ROS 1 Noetic, with MoveIt, navigation, a relay for twist commands of the arm, and Gazebo.

[Unreleased]: https://github.com/openrosde/openrosde-platform-fetch/compare/v4.0.0-beta.1...dev
[4.0.0-beta.1]: https://github.com/openrosde/openrosde-platform-fetch/compare/v3.1.0...v4.0.0-beta.1
[3.1.0]: https://github.com/openrosde/openrosde-platform-fetch/releases/tag/v3.1.0
