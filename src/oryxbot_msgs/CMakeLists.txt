cmake_minimum_required(VERSION 2.8.3)
project(oryxbot_msgs)

## Compile as C++11, supported in ROS Kinetic and newer
# add_compile_options(-std=c++11)

## Find catkin macros and libraries
## if COMPONENTS list like find_package(catkin REQUIRED COMPONENTS xyz)
## is used, also find other catkin packages
find_package(catkin REQUIRED COMPONENTS
  geometry_msgs
  actionlib_msgs
  actionlib
  message_generation
  std_msgs
)
 add_message_files(
   FILES
   car_cmd.msg
   car_data.msg
   qr_vertex.msg
   qr_info.msg
   ar_pose.msg
   dobot_control.msg
   point2d.msg	
 )

 add_service_files(
   FILES
   SetRelativeMove.srv
   SetArPose.srv
   SetCharge.srv
   get_zero.srv
   set_zero.srv
   pick_place.srv
   pick_marker.srv
   goto_position.srv
   workbench2robot.srv
   camera2world.srv
   camera2robot.srv
   custom_coordinate_pick.srv
   vision_pick.srv
   custom_coordinate_place.srv
   robot_coordinate_place.srv
   nav_goal.srv
   standard_mode.srv
   track.srv
   SetIO.srv
   SetMotor.srv
 )

add_action_files(FILES
  center.action
)

generate_messages(
  DEPENDENCIES
  actionlib_msgs
  geometry_msgs   std_msgs
)
catkin_package(
   CATKIN_DEPENDS geometry_msgs message_runtime
)

include_directories(
  ${catkin_INCLUDE_DIRS}
)

foreach(dir msg srv action)
  install(DIRECTORY ${dir}/
    DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}/${dir})
endforeach(dir)