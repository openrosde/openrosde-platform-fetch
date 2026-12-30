#!/usr/bin/env python3

"""Check the relay 'fetch_cartesian_twist_control.py' on commands and a clock of its own, for 'ci/check-in-container.bash'.

It loads the node with a publisher, a timer, and a clock that this check replaces, so it needs no ROS master, starts no node, and reaches no topic, then checks:
- that a command above the limits comes out at the limits, and that one below them comes out as it is,
- that a value that is not finite comes out as zero rather than at the limit,
- that zeros come out once the commands stop,
- and that zeros still come out when the clock goes back after the last command, and when it catches up.

Usage: python3 ./ci/check-relay.py
"""

import importlib.util
import os
import sys
from unittest import mock

import rospy
from geometry_msgs.msg import TwistStamped

RELAY_FILE = os.path.join(
    os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
    "ros1/fetch_catkin_ws/src/openrosde_fetch_teleop/scripts/fetch_cartesian_twist_control.py",
)

# Defaults of the relay, in m/s, rad/s, and seconds.
MAX_LINEAR = 0.05
MAX_ANGULAR = 0.10
SEND_PERIOD = 0.05


class RelayCheck(object):
    def __init__(self):
        self.now = 100.0
        self.sent = []
        self.failures = []
        publisher = mock.Mock()
        publisher.publish = self.sent.append
        for name, value in (
            ("init_node", mock.Mock()),
            ("get_param", lambda name, default=None: default),
            ("Publisher", mock.Mock(return_value=publisher)),
            ("Subscriber", mock.Mock()),
            ("Service", mock.Mock()),
            ("Timer", mock.Mock()),
        ):
            mock.patch.object(rospy, name, value).start()
        mock.patch.object(rospy.Time, "now", lambda: rospy.Time.from_sec(self.now)).start()
        specification = importlib.util.spec_from_file_location("fetch_cartesian_twist_control", RELAY_FILE)
        module = importlib.util.module_from_spec(specification)
        specification.loader.exec_module(module)
        self.relay = module.FetchCartesianTwistControlNode()

    def receive(self, linear=(0.0, 0.0, 0.0), angular=(0.0, 0.0, 0.0)):
        command = TwistStamped()
        command.header.frame_id = "base_link"
        command.twist.linear.x, command.twist.linear.y, command.twist.linear.z = linear
        command.twist.angular.x, command.twist.angular.y, command.twist.angular.z = angular
        self.relay.incoming_cmd_vel_callback(command)

    def expect(self, description, linear=(0.0, 0.0, 0.0), angular=(0.0, 0.0, 0.0)):
        """Let the relay send one message, and compare it with the expected one."""
        self.relay.outgoing_cmd_vel_callback(None)
        twist = self.sent[-1].twist
        values = (twist.linear.x, twist.linear.y, twist.linear.z, twist.angular.x, twist.angular.y, twist.angular.z)
        if values == tuple(linear) + tuple(angular):
            print("The relay sent {0} for {1}.".format(values, description))
        else:
            self.failures.append("The relay sent {0} rather than {1} for {2}.".format(values, tuple(linear) + tuple(angular), description))


def main():
    check = RelayCheck()

    check.receive((0.02, -0.02, 0.0), (0.0, 0.05, -0.05))
    check.expect("a command below the limits", (0.02, -0.02, 0.0), (0.0, 0.05, -0.05))
    check.receive((1.0, -1.0, 0.0), (0.0, 1.0, -1.0))
    check.expect("a command above the limits", (MAX_LINEAR, -MAX_LINEAR, 0.0), (0.0, MAX_ANGULAR, -MAX_ANGULAR))
    for value in (float("nan"), float("inf"), float("-inf")):
        check.receive((0.02, value, 0.0), (0.0, 0.0, value))
        check.expect("a command with '{0}' on two axes".format(value), (0.02, 0.0, 0.0))

    check.receive((0.02, 0.0, 0.0))
    check.now += 0.5 * SEND_PERIOD
    check.expect("a command half a period old", (0.02, 0.0, 0.0))
    check.now += 5.0
    check.expect("a command that stopped")

    # The clock goes back right after a command, then reaches the time of that command again.
    check.now = 600.0
    check.receive((0.02, 0.0, 0.0))
    check.now = 1.0
    check.expect("a command from before the clock went back")
    check.now = 600.0
    check.expect("the same command once the clock caught up")
    check.receive((0.02, 0.0, 0.0))
    check.expect("the next command", (0.02, 0.0, 0.0))

    for failure in check.failures:
        print("FAIL: " + failure)
    if check.failures:
        return 1
    print("PASS: the relay limits every command and stops with it.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
