#!/bin/bash

# This script runs the checks of the Fetch platform inside the container of a setup, as part of the CI of OpenRoSDE.
# 'ci/run-extension-checks.bash' of the core runs it once the Catkin workspaces of the setup are built and sourced, in the container that 'ci/test-ros-workspaces.bash' disconnected from every network.
#
# Usage: bash ./ci/check-in-container.bash <robot-setup>
#
# <robot-setup>: The setup that the CI tests, which activates this platform, such as 'fetch-ros1'.

################################################################################

# Resolve the folder of the checks.
OPENROSDE_FETCH_CI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Check the Fetch in a setup of the Fetch only, since a setup of another platform may still activate this repository.
if [ "${OPENROSDE_ROBOT_PLATFORM}" != "fetch-ros1" ]; then
  echo "Skipping the checks of the Fetch, since the setup '$1' runs the platform '${OPENROSDE_ROBOT_PLATFORM}'."
  exit 0
fi

# Run every check even when an earlier one fails.
OPENROSDE_FETCH_EXIT_CODE=0

# Check the limits and the stop of the relay first, on commands and a clock that the check makes up, which starts no node.
PYTHONDONTWRITEBYTECODE=1 python3 "${OPENROSDE_FETCH_CI_DIR}/check-relay.py" || OPENROSDE_FETCH_EXIT_CODE=1

# Check the Fetch over 'rosbridge'.
bash "${OPENROSDE_FETCH_CI_DIR}/check-rosbridge.bash" || OPENROSDE_FETCH_EXIT_CODE=1

# Drive the Fetch to both waypoints of its example behavior, for a single lap.
bash "${OPENROSDE_FETCH_CI_DIR}/check-example-behavior.bash" 1 || OPENROSDE_FETCH_EXIT_CODE=1
exit "${OPENROSDE_FETCH_EXIT_CODE}"
