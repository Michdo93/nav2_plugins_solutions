# Start SIM
./neobotix_ros2/start_basic_neobotix_sim.sh

# Move Neobotix-400
source install/setup.bash;reset;ros2 run teleop_twist_keyboard teleop_twist_keyboard 

# Compile
colcon build --packages-select cartographer_slam map_server localization_server path_planner_server

# Start mapping with Cartographer
source install/setup.bash;reset;ros2 launch cartographer_slam cartographer.launch.py

# Save map
colcon_cd cartographer_slam/config
ros2 run nav2_map_server map_saver_cli -f neobotix_area

#  Map server
source install/setup.bash;reset;ros2 launch map_server nav2_map_server.launch.py

# Localization with Maps server
source install/setup.bash;reset;ros2 launch localization_server localization.launch.py

# Path PLanner
source install/setup.bash;reset;ros2 launch path_planner_server pathplanner.launch.py