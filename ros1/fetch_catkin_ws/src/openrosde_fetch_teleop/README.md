# openrosde_fetch_teleop

The `openrosde_fetch_teleop` package provides the launch files and node for end effector teleoperation of a Fetch robot.

- Maintainer: Lotfi El Hafi ([lotfi@coarobo.com](mailto:lotfi@coarobo.com)).
- Author: Lotfi El Hafi ([lotfi@coarobo.com](mailto:lotfi@coarobo.com)).
- License: [Apache-2.0](../../../../LICENSE).

## Overview

The Fetch has a native Cartesian twist controller (`robot_controllers/CartesianTwistController`). This package provides a thin relay node that:

1. Subscribes to an end effector velocity command `geometry_msgs/TwistStamped` on `fetch_ee_cmd_vel`, for example published by a teleoperation application on a mixed reality headset.
2. Clamps the command to safe linear and angular velocity limits.
3. Republishes it at a fixed rate (at least 20 Hz) to `arm_controller/cartesian_twist/command`, sending zeros when the input goes stale so the arm holds its pose instead of drifting.

The relay starts in velocity control by default, so teleoperation is live as soon as the launch file runs and the user does not need to switch controllers.

`fetch_teleop.launch` is the main entry point. It starts the relay node `fetch_cartesian_twist_control.py`, and `fetch_teleop_default.launch` of `openrosde_fetch_launch` includes it for the panes of the platform.

The origin of this node is the Fetch-era `fetch_servoing` package (author: Gustavo Garcia), ported into OpenRoSDE.

## Full Teleop Stack

> [!WARNING]
> The arm follows every command as soon as the launch file runs, so keep a person beside a real Fetch, with its stop button within reach, before you start it.

```shell
roslaunch openrosde_fetch_teleop fetch_teleop.launch
```

This is the main entry point for teleoperation. It starts the relay already in velocity control. Publish `geometry_msgs/TwistStamped` end effector velocity commands on `fetch_ee_cmd_vel` and the Fetch arm end effector moves accordingly.

Parameters:

- `input_twist_topic`: Input end effector twist command. Defaults to `fetch_ee_cmd_vel`.
- `command_out_topic`: Output topic consumed by the Fetch Cartesian twist controller. Defaults to `/arm_controller/cartesian_twist/command`.
- `start_in_velocity_control`: If `true`, teleoperation is live on launch with no manual switch. Defaults to `true`.
- `send_period`: Steady send period in seconds. Fetch needs a continuous stream or the arm can fall. Defaults to `0.050`.
- `command_timeout`: Age in seconds above which a command is stale and the arm stops. Raise it for an input device that sends less than 20 commands per second, and the arm then moves for that much longer once the commands end. Defaults to `send_period`.
- `action_server_timeout`: Longest wait in seconds for the action server of the arm before a switch to the position control is refused. Defaults to `5.0`.
- `max_linear_velocity`: Maximum linear velocity in m/s. Keep it small for safety. Defaults to `0.05`.
- `max_angular_velocity`: Maximum angular velocity in rad/s. Keep it small for safety. Defaults to `0.10`.

## Clients

Any client that publishes `geometry_msgs/TwistStamped` on `fetch_ee_cmd_vel` drives the relay, such as a teleoperation application connected through `rosbridge` on port `9090` (`openrosde_launch:rosbridge_server_default.launch`).
The relay forwards the commands only while they keep coming, so a client that stops publishing, or loses its connection, leaves the arm holding its pose.

## Controller Switching

The service `fetch_switch_controllers` toggles the internal forwarding state. It is not required for normal teleoperation because the node starts in velocity control.

Disable forwarding and hold the current arm position, which the node does in this order, so that the arm never follows both controllers, and it goes back to forwarding when the arm does not hold:

```shell
rosservice call /fetch_switch_controllers "fetch_controller_name: 'position_control'"
```

Re-enable forwarding of end effector velocity commands:

```shell
rosservice call /fetch_switch_controllers "fetch_controller_name: 'velocity_control'"
```

## Runtime Prerequisites

This package does not launch the robot driver, controllers, or MoveIt. Before launching the teleoperation node, make sure the rest of the Fetch stack is available in your ROS graph:

- A running Fetch (real robot or Gazebo simulation) publishing `/joint_states` and accepting the `arm_controller/cartesian_twist/command` topic.
- The `robot_controllers/CartesianTwistController` available under `arm_controller/cartesian_twist`. On the real robot this is part of the onboard controller configuration. In the OpenRoSDE Gazebo simulation it is added by the patch `patches/ros1/fetch_catkin_ws/src/fetch_gazebo/0001-add-cartesian-twist-controller.patch`.

## Simulation Note

The Cartesian twist controller is not part of the default Fetch Gazebo controller set. The OpenRoSDE patch defines it under `arm_controller` and adds it to the Gazebo controller load list so the controller manager instantiates it. The controller stays stopped until `arm_controller/cartesian_twist/command` receives its first message, then it starts and preempts the arm trajectory controller for the duration of teleoperation.
