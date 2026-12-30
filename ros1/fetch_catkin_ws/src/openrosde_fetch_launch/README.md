# openrosde_fetch_launch

The `openrosde_fetch_launch` package provides launch files for the Fetch Robotics Fetch platform.

- Maintainer: Lotfi El Hafi ([lotfi@coarobo.com](mailto:lotfi@coarobo.com)).
- Author: Lotfi El Hafi ([lotfi@coarobo.com](mailto:lotfi@coarobo.com)).

## Gazebo Simulation

The Gazebo simulation wrappers in this package are:

- `fetch_bringup_default_gazebo.launch`
- `fetch_navigation_default_gazebo.launch`
- `fetch_moveit_default.launch`
- `fetch_rviz_default.launch`
- `fetch_teleop_default.launch`

Recommended startup order:

```shell
roslaunch openrosde_fetch_launch fetch_bringup_default_gazebo.launch
roslaunch openrosde_fetch_launch fetch_navigation_default_gazebo.launch
roslaunch openrosde_fetch_launch fetch_moveit_default.launch
roslaunch openrosde_fetch_launch fetch_rviz_default.launch
roslaunch openrosde_fetch_launch fetch_teleop_default.launch
```

To start the same Gazebo stack in the `tmux` session of the platform:

```shell
bash ./RUN-TMUX-SESSION.bash "${USER}" default-gazebo
```

## Real Robot

Recommended startup order:

```shell
roslaunch openrosde_fetch_launch fetch_bringup_default_realworld.launch
roslaunch openrosde_fetch_launch fetch_mapping_default.launch
roslaunch openrosde_fetch_launch fetch_moveit_default.launch
roslaunch openrosde_fetch_launch fetch_rviz_default.launch
roslaunch openrosde_fetch_launch fetch_teleop_default.launch
```

To start the same real robot stack in the `tmux` session of the platform:

```shell
bash ./RUN-TMUX-SESSION.bash "${USER}" default-realworld
```

## Launch Files

| Launch File | Description |
| --- | --- |
| `fetch_bringup_default_gazebo.launch` | Fetch Robotics Fetch Gazebo simulation |
| `fetch_bringup_default_realworld.launch` | Fetch Robotics Fetch real robot bringup |
| `fetch_navigation_default_gazebo.launch` | Navigation stack (Gazebo) |
| `fetch_mapping_default.launch` | SLAM mapping (build_map) |
| `fetch_moveit_default.launch` | MoveIt motion planning |
| `fetch_rviz_default.launch` | RViz visualization |
| `fetch_teleop_default.launch` | End effector teleoperation, with the relay of `openrosde_fetch_teleop` |

## FlexBE Behavior

To start the FlexBE behavior engine and app:

```shell
roslaunch openrosde_launch flexbe_app_default.launch
```

Load the `Fetch Example Behavior` behavior in the FlexBE App and press **Start**.
