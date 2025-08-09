!
!-------------------------- Default Units for Model ---------------------------!
!
!
defaults units  &
   length = meter  &
   angle = deg  &
   force = newton  &
   mass = kg  &
   time = sec
!
defaults units  &
   coordinate_system_type = cartesian  &
   orientation_type = body313
!
!--------------------------- Model Specific Colors ----------------------------!
!
!
if condition = (! db_exists(".colors.COLOR_R194G189B184"))
!
color create  &
   color_name = .colors.COLOR_R194G189B184  &
   red_component = 0.7647058824  &
   blue_component = 0.7254901961  &
   green_component = 0.7450980392
!
else 
!
color modify  &
   color_name = .colors.COLOR_R194G189B184  &
   red_component = 0.7647058824  &
   blue_component = 0.7254901961  &
   green_component = 0.7450980392
!
end 
!
if condition = (! db_exists(".colors.COLOR_R128G128B189"))
!
color create  &
   color_name = .colors.COLOR_R128G128B189  &
   red_component = 0.5058823529  &
   blue_component = 0.7450980392  &
   green_component = 0.5058823529
!
else 
!
color modify  &
   color_name = .colors.COLOR_R128G128B189  &
   red_component = 0.5058823529  &
   blue_component = 0.7450980392  &
   green_component = 0.5058823529
!
end 
!
!------------------------ Default Attributes for Model ------------------------!
!
!
defaults attributes  &
   inheritance = bottom_up  &
   icon_visibility = on  &
   grid_visibility = off  &
   size_of_icons = 5.0E-02  &
   spacing_for_grid = 1.0
!
!--------------------------- Plugins used by Model ----------------------------!
!
!
plugin load  &
   plugin_name = .MDI.plugins.controls
!
!------------------------------ Adams View Model ------------------------------!
!
!
model create  &
   model_name = pmsm
!
view erase
!
!-------------------------------- Data storage --------------------------------!
!
!
data_element create variable  &
   variable_name = .pmsm.omega  &
   adams_id = 2  &
   initial_condition = 0.0  &
   function = ""
!
data_element create variable  &
   variable_name = .pmsm.Reaction_torque  &
   adams_id = 3  &
   initial_condition = 0.0  &
   function = ""
!
!--------------------------------- Materials ----------------------------------!
!
!
material create  &
   material_name = .pmsm.steel  &
   adams_id = 1  &
   density = 7801.0  &
   youngs_modulus = 2.07E+11  &
   poissons_ratio = 0.29
!
!-------------------------------- Rigid Parts ---------------------------------!
!
! Create parts and their dependent markers and graphics
!
!----------------------------------- ground -----------------------------------!
!
!
! ****** Ground Part ******
!
defaults model  &
   part_name = ground
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .pmsm.ground.MARKER_8  &
   adams_id = 8  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .pmsm.ground.MARKER_12  &
   adams_id = 12  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .pmsm.ground.MARKER_34  &
   adams_id = 34  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
!--------------------------------- _17_9___1 ----------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
part create rigid_body name_and_position  &
   part_name = .pmsm._17_9___1  &
   adams_id = 2  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm._17_9___1
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .pmsm._17_9___1.PSMAR  &
   adams_id = 15  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .pmsm._17_9___1.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .pmsm._17_9___1.MARKER_11  &
   adams_id = 11  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .pmsm._17_9___1.MARKER_14  &
   adams_id = 14  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .pmsm._17_9___1.MARKER_33  &
   adams_id = 33  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .pmsm._17_9___1.cm  &
   adams_id = 16  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 90.0d, 90.0d, 0.0d
!
part create rigid_body mass_properties  &
   part_name = .pmsm._17_9___1  &
   material_type = .pmsm.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .pmsm._17_9___1  &
   color = WHITE
!
!-------------------------------- _17_9___1_2 ---------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
part create rigid_body name_and_position  &
   part_name = .pmsm._17_9___1_2  &
   adams_id = 3  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm._17_9___1_2
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .pmsm._17_9___1_2.MARKER_1  &
   adams_id = 1  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker create  &
   marker_name = .pmsm._17_9___1_2.PSMAR  &
   adams_id = 17  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .pmsm._17_9___1_2.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .pmsm._17_9___1_2.MARKER_9  &
   adams_id = 9  &
   location = -0.15, -5.0E-02, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker create  &
   marker_name = .pmsm._17_9___1_2.MARKER_7  &
   adams_id = 7  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .pmsm._17_9___1_2.cm  &
   adams_id = 18  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
part create rigid_body mass_properties  &
   part_name = .pmsm._17_9___1_2  &
   material_type = .pmsm.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .pmsm._17_9___1_2  &
   color = WHITE
!
!---------------------------------- chilun1 -----------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
part create rigid_body name_and_position  &
   part_name = .pmsm.chilun1  &
   adams_id = 4  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.chilun1
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .pmsm.chilun1.PSMAR  &
   adams_id = 19  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .pmsm.chilun1.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .pmsm.chilun1.MARKER_2  &
   adams_id = 2  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker create  &
   marker_name = .pmsm.chilun1.cm  &
   adams_id = 20  &
   location = -0.1208546692, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
part create rigid_body mass_properties  &
   part_name = .pmsm.chilun1  &
   material_type = .pmsm.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .pmsm.chilun1  &
   color = COLOR_R194G189B184
!
!----------------------------------- dingzi -----------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
part create rigid_body name_and_position  &
   part_name = .pmsm.dingzi  &
   adams_id = 23  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.dingzi
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .pmsm.dingzi.MARKER_3  &
   adams_id = 3  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker create  &
   marker_name = .pmsm.dingzi.MARKER_31  &
   adams_id = 31  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .pmsm.dingzi.PSMAR  &
   adams_id = 21  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .pmsm.dingzi.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .pmsm.dingzi.cm  &
   adams_id = 22  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
part create rigid_body mass_properties  &
   part_name = .pmsm.dingzi  &
   material_type = .pmsm.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .pmsm.dingzi  &
   color = COLOR_R128G128B189
!
!---------------------------------- zhuanzi -----------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
part create rigid_body name_and_position  &
   part_name = .pmsm.zhuanzi  &
   adams_id = 32  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.zhuanzi
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .pmsm.zhuanzi.MARKER_10  &
   adams_id = 10  &
   location = -0.15, -5.0E-02, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker create  &
   marker_name = .pmsm.zhuanzi.MARKER_32  &
   adams_id = 32  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .pmsm.zhuanzi.PSMAR  &
   adams_id = 23  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .pmsm.zhuanzi.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .pmsm.zhuanzi.cm  &
   adams_id = 24  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
part create rigid_body mass_properties  &
   part_name = .pmsm.zhuanzi  &
   mass = 2.6016083544E-02  &
   center_of_mass_marker = .pmsm.zhuanzi.cm  &
   ixx = 7.9517296227E-06  &
   iyy = 7.9517296227E-06  &
   izz = 1.2E-04  &
   ixy = 0.0  &
   izx = 0.0  &
   iyz = 0.0
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .pmsm.zhuanzi  &
   color = COLOR_R128G128B189
!
!------------------------------------ tao -------------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
part create rigid_body name_and_position  &
   part_name = .pmsm.tao  &
   adams_id = 33  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.tao
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .pmsm.tao.MARKER_4  &
   adams_id = 4  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker create  &
   marker_name = .pmsm.tao.PSMAR  &
   adams_id = 25  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .pmsm.tao.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .pmsm.tao.cm  &
   adams_id = 26  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 90.0d, 90.0d, 0.0d
!
part create rigid_body mass_properties  &
   part_name = .pmsm.tao  &
   material_type = .pmsm.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .pmsm.tao  &
   color = COLOR_R128G128B189
!
!------------------------------- PMSM_step_1_30 -------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
part create rigid_body name_and_position  &
   part_name = .pmsm.PMSM_step_1_30  &
   adams_id = 34  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.PMSM_step_1_30
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .pmsm.PMSM_step_1_30.PSMAR  &
   adams_id = 27  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .pmsm.PMSM_step_1_30.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .pmsm.PMSM_step_1_30.cm  &
   adams_id = 28  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
part create rigid_body mass_properties  &
   part_name = .pmsm.PMSM_step_1_30  &
   density = 1000.0
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .pmsm.PMSM_step_1_30  &
   active = off  &
   color = COLOR_R128G128B189  &
   visibility = off
!
!---------------------------------- chilun2 -----------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
part create rigid_body name_and_position  &
   part_name = .pmsm.chilun2  &
   adams_id = 35  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.chilun2
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .pmsm.chilun2.MARKER_13  &
   adams_id = 13  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .pmsm.chilun2.PSMAR  &
   adams_id = 29  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .pmsm.chilun2.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .pmsm.chilun2.cm  &
   adams_id = 30  &
   location = -0.1208546692, -0.1745457708, -3.0399588543E-02  &
   orientation = 180.0d, 21.3874766056d, 180.0d
!
part create rigid_body mass_properties  &
   part_name = .pmsm.chilun2  &
   material_type = .pmsm.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .pmsm.chilun2  &
   color = WHITE
!
! ****** Graphics from Parasolid file ******
!
file parasolid read  &
   file_name = "gear_breakage.xmt_txt"  &
   model_name = .pmsm
!
geometry attributes  &
   geometry_name = .pmsm._17_9___1.SOLID1  &
   color = WHITE
!
geometry attributes  &
   geometry_name = .pmsm._17_9___1_2.SOLID2  &
   color = WHITE
!
geometry attributes  &
   geometry_name = .pmsm.chilun1.SOLID3  &
   color = COLOR_R194G189B184
!
geometry attributes  &
   geometry_name = .pmsm.dingzi.SOLID22  &
   color = COLOR_R128G128B189
!
geometry attributes  &
   geometry_name = .pmsm.zhuanzi.SOLID31  &
   color = COLOR_R128G128B189
!
geometry attributes  &
   geometry_name = .pmsm.tao.SOLID32  &
   color = COLOR_R128G128B189
!
geometry attributes  &
   geometry_name = .pmsm.PMSM_step_1_30.SOLID33  &
   color = COLOR_R128G128B189
!
geometry attributes  &
   geometry_name = .pmsm.chilun2.SOLID34  &
   color = WHITE
!
!---------------------------------- Contacts ----------------------------------!
!
!
contact create  &
   contact_name = .pmsm.CONTACT_1  &
   adams_id = 1  &
   type = solid_to_solid  &
   i_geometry_name = .pmsm.chilun1.SOLID3  &
   j_geometry_name = .pmsm.chilun2.SOLID34  &
   stiffness = 1.0E+08  &
   damping = 1.0E+04  &
   exponent = 2.2  &
   dmax = 1.0E-04
!
!----------------------------------- Joints -----------------------------------!
!
!
constraint create joint fixed  &
   joint_name = .pmsm.JOINT_1  &
   adams_id = 1  &
   i_marker_name = .pmsm._17_9___1_2.MARKER_1  &
   j_marker_name = .pmsm.chilun1.MARKER_2
!
constraint attributes  &
   constraint_name = .pmsm.JOINT_1  &
   name_visibility = off
!
constraint create joint fixed  &
   joint_name = .pmsm.JOINT_2  &
   adams_id = 2  &
   i_marker_name = .pmsm.dingzi.MARKER_3  &
   j_marker_name = .pmsm.tao.MARKER_4
!
constraint attributes  &
   constraint_name = .pmsm.JOINT_2  &
   name_visibility = off
!
constraint create joint fixed  &
   joint_name = .pmsm.JOINT_5  &
   adams_id = 5  &
   i_marker_name = .pmsm._17_9___1_2.MARKER_9  &
   j_marker_name = .pmsm.zhuanzi.MARKER_10
!
constraint attributes  &
   constraint_name = .pmsm.JOINT_5  &
   name_visibility = off
!
constraint create joint revolute  &
   joint_name = .pmsm.JOINT_4  &
   adams_id = 4  &
   i_marker_name = .pmsm._17_9___1_2.MARKER_7  &
   j_marker_name = .pmsm.ground.MARKER_8
!
constraint attributes  &
   constraint_name = .pmsm.JOINT_4  &
   name_visibility = off
!
constraint create joint revolute  &
   joint_name = .pmsm.JOINT_6  &
   adams_id = 6  &
   i_marker_name = .pmsm._17_9___1.MARKER_11  &
   j_marker_name = .pmsm.ground.MARKER_12
!
constraint attributes  &
   constraint_name = .pmsm.JOINT_6  &
   name_visibility = off
!
constraint create joint fixed  &
   joint_name = .pmsm.JOINT_7  &
   adams_id = 7  &
   i_marker_name = .pmsm.chilun2.MARKER_13  &
   j_marker_name = .pmsm._17_9___1.MARKER_14
!
constraint attributes  &
   constraint_name = .pmsm.JOINT_7  &
   name_visibility = off
!
constraint create joint fixed  &
   joint_name = .pmsm.JOINT_8  &
   adams_id = 8  &
   i_marker_name = .pmsm.dingzi.MARKER_31  &
   j_marker_name = .pmsm.zhuanzi.MARKER_32
!
constraint attributes  &
   constraint_name = .pmsm.JOINT_8  &
   name_visibility = off
!
!----------------------------------- Forces -----------------------------------!
!
!
force create direct single_component_force  &
   single_component_force_name = .pmsm.SFORCE_1  &
   adams_id = 1  &
   type_of_freedom = rotational  &
   i_marker_name = .pmsm._17_9___1.MARKER_33  &
   j_marker_name = .pmsm.ground.MARKER_34  &
   action_only = on  &
   function = ""
!
!----------------------------- Simulation Scripts -----------------------------!
!
!
simulation script create  &
   sim_script_name = .pmsm.Last_Sim  &
   commands =   &
              "simulation single_run transient type=auto_select initial_static=no end_time=1.0 number_of_steps=50 model_name=.pmsm"
!
!-------------------------- Adams View UDE Instances --------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
undo begin_block suppress = yes
!
ude create instance  &
   instance_name = .pmsm.Controls_Plant_canquechilun  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
ude create instance  &
   instance_name = .pmsm.Controls_Plant_canquechilun1  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
ude create instance  &
   instance_name = .pmsm.Controls_Plant_canquechilun_70liju  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
ude create instance  &
   instance_name = .pmsm.Controls_Plant_1  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
ude create instance  &
   instance_name = .pmsm.gear_breakage  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.input_channels  &
   object_value = .pmsm.omega
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.output_channels  &
   object_value = .pmsm.Reaction_torque
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.file_name  &
   string_value = "Controls_Plant_canquechilun"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.host  &
   string_value = "DESKTOP-IDL910D"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .pmsm.Controls_Plant_canquechilun
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.input_channels  &
   object_value = .pmsm.omega
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.output_channels  &
   object_value = .pmsm.Reaction_torque
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.file_name  &
   string_value = "Controls_Plant_canquechilun1"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.host  &
   string_value = "DESKTOP-IDL910D"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun1.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .pmsm.Controls_Plant_canquechilun1
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.input_channels  &
   object_value = .pmsm.omega
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.output_channels  &
   object_value = .pmsm.Reaction_torque
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.file_name  &
   string_value = "Controls_Plant_canquechilun_70liju"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.host  &
   string_value = "DESKTOP-IDL910D"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_canquechilun_70liju.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .pmsm.Controls_Plant_canquechilun_70liju
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.input_channels  &
   object_value = .pmsm.omega
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.output_channels  &
   object_value = .pmsm.Reaction_torque
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.file_name  &
   string_value = "Controls_Plant_1"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.host  &
   string_value = "DESKTOP-KEIPL8S"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.Controls_Plant_1.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .pmsm.Controls_Plant_1
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .pmsm.gear_breakage.input_channels  &
   object_value = .pmsm.omega
!
variable modify  &
   variable_name = .pmsm.gear_breakage.output_channels  &
   object_value = .pmsm.Reaction_torque
!
variable modify  &
   variable_name = .pmsm.gear_breakage.file_name  &
   string_value = "gear_breakage"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.gear_breakage.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.gear_breakage.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .pmsm.gear_breakage.host  &
   string_value = "DESKTOP-KEIPL8S"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .pmsm.gear_breakage.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .pmsm.gear_breakage.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.gear_breakage.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.gear_breakage.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.gear_breakage.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .pmsm.gear_breakage.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .pmsm.gear_breakage
!
undo end_block
!
!------------------------------ Dynamic Graphics ------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .pmsm.ground
!
geometry create shape force  &
   force_name = .pmsm.SFORCE_1_force_graphic_1  &
   adams_id = 39  &
   force_element_name = .pmsm.SFORCE_1  &
   applied_at_marker_name = .pmsm._17_9___1.MARKER_33
!
geometry create shape gcontact  &
   contact_force_name = .pmsm.GCONTACT_38  &
   adams_id = 38  &
   contact_element_name = .pmsm.CONTACT_1  &
   force_display = components
!
geometry attributes  &
   geometry_name = .pmsm.GCONTACT_38  &
   color = RED
!
!---------------------------------- Motions -----------------------------------!
!
!
constraint create motion_generator  &
   motion_name = .pmsm.MOTION_1  &
   adams_id = 1  &
   type_of_freedom = rotational  &
   joint_name = .pmsm.JOINT_4  &
   time_derivative = velocity  &
   function = ""
!
constraint attributes  &
   constraint_name = .pmsm.MOTION_1  &
   name_visibility = off
!
!---------------------------------- Accgrav -----------------------------------!
!
!
force create body gravitational  &
   gravity_field_name = ACCGRAV_1  &
   x_component_gravity = 0.0  &
   y_component_gravity = -9.80665  &
   z_component_gravity = 0.0
!
!----------------------------- Analysis settings ------------------------------!
!
!
output_control set results  &
   model_name = pmsm  &
   create_results_file = off
!
!---------------------------------- Measures ----------------------------------!
!
!
measure create object  &
   measure_name = .pmsm.JOINT_4_MEA_1  &
   from_first = yes  &
   object = .pmsm.JOINT_4  &
   characteristic = element_torque  &
   component = z_component  &
   create_measure_display = no
!
data_element attributes  &
   data_element_name = .pmsm.JOINT_4_MEA_1  &
   color = WHITE
!
!---------------------------- Function definitions ----------------------------!
!
!
constraint modify motion_generator  &
   motion_name = .pmsm.MOTION_1  &
   function = "VARVAL(.pmsm.omega)"
!
data_element modify variable  &
   variable_name = .pmsm.omega  &
   function = "0"
!
data_element modify variable  &
   variable_name = .pmsm.Reaction_torque  &
   function = ".pmsm.JOINT_4_MEA_1"
!
force modify direct single_component_force  &
   single_component_force_name = .pmsm.SFORCE_1  &
   function = "STEP(time,0.4,0,0.4001,70)"
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .pmsm.Controls_Plant_canquechilun
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .pmsm.Controls_Plant_canquechilun1
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .pmsm.Controls_Plant_canquechilun_70liju
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .pmsm.Controls_Plant_1
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .pmsm.gear_breakage
!
!--------------------------- Expression definitions ---------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = ground
!
material modify  &
   material_name = .pmsm.steel  &
   density = (7801.0(kg/meter**3))  &
   youngs_modulus = (2.07E+11(Newton/meter**2))
!
geometry modify shape force  &
   force_name = .pmsm.SFORCE_1_force_graphic_1  &
   applied_at_marker_name = (.pmsm.SFORCE_1.i)
!
model display  &
   model_name = pmsm
