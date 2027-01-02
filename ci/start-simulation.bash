#!/bin/bash

################################################################################

# This script starts the simulated Fetch in Gazebo without a window, with its navigation, and ends with the simulation.
# 'ci/check-example-behavior.bash' and the benchmark of the core start it, each after 'openrosde-prepare-simulation' of the core has named the network of the simulation.
# It starts nothing in a container that has a network, so that only the simulated robot can move.
# 'ci/check-no-motion.bash' of the core allows the launch file, since 'ci/allowed-simulation-launches.txt' names it.
#
# Usage: bash ./ci/start-simulation.bash

################################################################################

# Resolve the folder of the checks, and refuse a container with a network.
OPENROSDE_FETCH_CI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${OPENROSDE_CONTAINER_ROOT_DIR}/ci/simulation-functions.bash" || exit 1
openrosde-refuse-network

# Replace this script with the simulation, so that a signal to one reaches the other.
exec roslaunch -p "${OPENROSDE_SIMULATION_MASTER_PORT}" "${OPENROSDE_FETCH_CI_DIR}/fetch_behavior_check.launch"
