#include<ros/ros.h>
#include<rei_robot_base/SetIO.h>
#include<rei_robot_base/Int8.h>
#include<rei_robot_base/CarData.h>
#include <mutex>

bool bottomIO = 0;//定义变量用于存储检测顶升机构到达底部的io信号
bool topIO = 0;//定义变量用于存储检测顶升机构到达顶部的io信号
ros::ServiceClient motorCtrlClient;
std::mutex mtx;
void io_sub_cb(const rei_robot_base::CarData & car_data)
{
  std::lock_guard<std::mutex> myLock(mtx);
  bottomIO = car_data.input_io[0];//记录顶升机构是否到达底部
  topIO = car_data.input_io[1];//记录顶升机构是否到达顶部
}
bool JackingCallback(rei_robot_base::Int8::Request &req,
          rei_robot_base::Int8::Response &res){

  rei_robot_base::Int8 srv;
  ros::Rate loop(20);
  if(req.data==1){
    if(topIO){
      res.success = true;
      return true;
    }
    srv.request.data = -1;
    motorCtrlClient.call(srv);
    while(ros::ok()&&(!topIO)){
      loop.sleep();
    }
    
  }else if(req.data==-1){
    if(bottomIO){
      res.success = true;
      return true;
    }
    srv.request.data = 1;
    motorCtrlClient.call(srv);
    while(ros::ok()&&(!bottomIO)){
      loop.sleep();
    }
  }else{
    res.success = false;
    return true;
  }
  res.success = true;
  srv.request.data = 0;
  motorCtrlClient.call(srv);
  return true;
}
int main(int argc,char** argv)
{  
  ros::init(argc,argv,"jacking_control_node");//初始化ros
  ros::NodeHandle n;//定义句柄
  ros::Subscriber ioSub = n.subscribe("/car_data",10,io_sub_cb);//定义一个订阅器订阅car_data话题，指定回调函数io_sub_cd
  motorCtrlClient = n.serviceClient<rei_robot_base::Int8>("set_extra_motor");//定义客户端用于/Set_Motor服务的调用
  ros::ServiceServer jackingServer = n.advertiseService("jacking_control", JackingCallback);
  ros::service::waitForService("set_extra_motor");//等待服务开启
  ros::MultiThreadedSpinner s(2);
  ros::spin(s);
  rei_robot_base::Int8 stop;
  stop.request.data = 0;
  motorCtrlClient.call(stop);
  return 0;
}
