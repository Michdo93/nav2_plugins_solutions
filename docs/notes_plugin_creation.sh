# Creation of COStMaps Plugin:
# https://navigation.ros.org/plugin_tutorials/docs/writing_new_costmap2d_plugin.html

cd ~/ros2_ws/src
ros2 pkg create --build-type ament_cmake custom_nav2_costmap_plugin --dependencies rclcpp nav2_costmap_2d pluginlib

# Create the plugin xml definition file, with the name of the plugin class by convention

# Add the CMakelists lines to compile teh plugin and install it

        # === Build ===

        add_library(${lib_name} SHARED
                    src/gradient_layer.cpp)
        include_directories(include)

        # === Installation ===

        install(TARGETS ${lib_name}
                DESTINATION lib)


        # === Ament work ===

        # pluginlib_export_plugin_description_file() installs gradient_layer.xml
        # file into "share" directory and sets ament indexes for it.
        # This allows the plugin to be discovered as a plugin of required type.
        pluginlib_export_plugin_description_file(nav2_costmap_2d gradient_layer.xml)
        ament_target_dependencies(${lib_name} ${dep_pkgs})
        ament_package()

# Add the export insid ethe package.xml

    <export>
        <costmap_2d plugin="${prefix}/gradient_layer.xml" />
        ...
    </export>


# Create new Yaml files for navigation that USE this plugin

# Add in the setup.py the path to the subfolder
(os.path.join('share', package_name, 'config/custom_costmap'), glob('config/custom_costmap/*.yaml')),

# We set the namespace the same as teh package just for consistency
colcon build --packages-select custom_nav2_costmap_plugin cartographer_slam map_server localization_server path_planner_server

# Check its there once compiled:
ls install/path_planner_server/share/path_planner_server/config/custom_costmap/

# Launch and test
./neobotix_ros2/start_basic_neobotix_sim.sh
source install/setup.bash;reset;ros2 launch localization_server localization.launch.py
source install/setup.bash;reset;ros2 launch path_planner_server pathplanner_custom_costmap_plugin.launch.py


## ERROR that might appear:

## 1
Original error:

According to the loaded plugin descriptions the class nav2_costmap_2d::GradientLayer with base class type nav2_costmap_2d::Layer
does not exist.

Declared types are:
custom_nav2_costmap_plugin/GradientLayer
nav2_costmap_2d::InflationLayer
nav2_costmap_2d::KeepoutFilter
nav2_costmap_2d::ObstacleLayer
nav2_costmap_2d::RangeSensorLayer
nav2_costmap_2d::SpeedFilter
nav2_costmap_2d::StaticLayer
nav2_costmap_2d::VoxelLayer
nav2_gradient_costmap_plugin/GradientLayer

[controller_server-1] [ERROR] [1653906546.980253062] []: Caught exception in callback for transition 10
[controller_server-1] [ERROR] [1653906546.980262194] []: Original error: According to the loaded plugin descriptions the class nav2_costmap_2d::GradientLayer with base class type nav2_costmap_2d::Layer does not exist. Declared types are  custom_nav2_costmap_plugin/GradientLayer nav2_costmap_2d::InflationLayer nav2_costmap_2d::KeepoutFilter nav2_costmap_2d::ObstacleLayer nav2_costmap_2d::RangeSensorLayer nav2_costmap_2d::SpeedFilter nav2_costmap_2d::StaticLayer nav2_costmap_2d::VoxelLayer nav2_gradient_costmap_plugin/GradientLayer
[controller_server-1] [WARN] [1653906546.980285060] []: Error occurred while doing error handling.
[controller_server-1] [FATAL] [1653906546.980291384] [controller_server]: Lifecycle node controller_server does not have error state implemented
[lifecycle_manager-5] [ERROR] [1653906546.980565461] [lifecycle_manager_pathplanner]: Failed to change state for node: controller_server
[lifecycle_manager-5] [ERROR] [1653906546.980589065] [lifecycle_manager_pathplanner]: Failed to bring up all requested nodes. Aborting bringup.


# >>>>> THIS ERROR is becuase the xml name has to be teh same as the one used in the yaml


###########################
# PATH PLANNING PLUGIN
###########################

cd ~/ros2_ws/src
ros2 pkg create --build-type ament_cmake custom_nav2_planner_plugin --dependencies rclcpp rclcpp_action rclcpp_lifecycle std_msgs visualization_msgs nav2_util nav2_msgs nav_msgs geometry_msgs builtin_interfaces tf2_ros nav2_costmap_2d nav2_core pluginlib

colcon build --packages-select custom_nav2_costmap_plugin cartographer_slam map_server localization_server path_planner_server custom_nav2_planner_plugin


# Now we execute
# Launch and test
./neobotix_ros2/start_basic_neobotix_sim.sh
source install/setup.bash;reset;ros2 launch localization_server localization.launch.py
source install/setup.bash;reset;ros2 launch path_planner_server pathplanner_straightlineplanner_plugin.launch.py

# GridBased is hardcoded and we need to use that name.
# https://github.com/ros-planning/navigation2/blob/galactic/nav2_planner/src/planner_server.cpp
# For some reason , we need to set the same name GridBased
# https://navigation.ros.org/configuration/packages/configuring-planner-server.html
# 


###########################
# Controller PLUGIN
###########################
# Exmplanation: https://github.com/ros-planning/navigation2/tree/b92561bd8deba1589f5739ffffd71594adadc2f4/nav2_regulated_pure_pursuit_controller

cd ~/ros2_ws/src
ros2 pkg create --build-type ament_cmake custom_nav2_controller_plugin --dependencies rclcpp geometry_msgs nav2_costmap_2d pluginlib nav_msgs nav2_util nav2_core tf2

  
   
colcon build --packages-select custom_nav2_costmap_plugin cartographer_slam map_server localization_server path_planner_server custom_nav2_planner_plugin custom_nav2_controller_plugin

  
# Now we execute
# Launch and test
./neobotix_ros2/start_basic_neobotix_sim.sh
source install/setup.bash;reset;ros2 launch localization_server localization.launch.py
source install/setup.bash;reset;ros2 launch path_planner_server pathplanner_purepursuit_controller_plugin.launch.py
  
  
  
  
  