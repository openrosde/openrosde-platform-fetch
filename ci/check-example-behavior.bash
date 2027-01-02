#!/bin/bash

################################################################################

# This script checks that the FlexBE example behavior of the Fetch on ROS 1 moves the robot for several laps in Gazebo, as part of the CI of OpenRoSDE.
# It starts 'ci/fetch_behavior_check.launch', the Fetch in Gazebo without a GUI with its navigation, then runs the behavior with 'ci/check-simulated-behavior.py' of the core, which measures every motion.
# It starts nothing in a container that has a network, so that only the simulated robot can move.
# 'ci/check-no-motion.bash' of the core allows its launch file, since 'ci/allowed-simulation-launches.txt' names it.
#
# Usage: bash ./ci/check-example-behavior.bash [<laps>]
#
# <laps>: Times that the behavior goes through its motions.
#         Default value is '3'.

################################################################################

# Resolve the folder of the checks, and load what the checks in Gazebo share.
OPENROSDE_FETCH_CI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${OPENROSDE_CONTAINER_ROOT_DIR}/ci/simulation-functions.bash" || exit 1
openrosde-prepare-simulation

################################################################################

# Start the simulation in a process group of its own, then run the behavior against it.
echo "Starting the Fetch in Gazebo with its navigation, with no network..."
setsid roslaunch -p "${OPENROSDE_SIMULATION_MASTER_PORT}" "${OPENROSDE_FETCH_CI_DIR}/fetch_behavior_check.launch" < /dev/null > "${OPENROSDE_SIMULATION_LOG_FILE}" 2>&1 &
OPENROSDE_SIMULATION_PID=$!
timeout 900 python3 "${OPENROSDE_CONTAINER_ROOT_DIR}/ci/check-simulated-behavior.py" openrosde_fetch_flexbe_behaviors.fetch_example_behavior_sm FetchExampleBehaviorSM --model fetch --laps "${1:-3}"
