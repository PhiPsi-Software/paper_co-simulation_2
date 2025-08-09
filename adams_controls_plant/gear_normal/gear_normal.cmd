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
if condition = (! db_exists(".colors.COLOR_R195G190B185"))
!
color create  &
   color_name = .colors.COLOR_R195G190B185  &
   red_component = 0.768627451  &
   blue_component = 0.7294117647  &
   green_component = 0.7490196078
!
else 
!
color modify  &
   color_name = .colors.COLOR_R195G190B185  &
   red_component = 0.768627451  &
   blue_component = 0.7294117647  &
   green_component = 0.7490196078
!
end 
!
if condition = (! db_exists(".colors.COLOR_R129G129B190"))
!
color create  &
   color_name = .colors.COLOR_R129G129B190  &
   red_component = 0.5098039216  &
   blue_component = 0.7490196078  &
   green_component = 0.5098039216
!
else 
!
color modify  &
   color_name = .colors.COLOR_R129G129B190  &
   red_component = 0.5098039216  &
   blue_component = 0.7490196078  &
   green_component = 0.5098039216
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
   model_name = PMSM
!
view erase
!
!-------------------------------- Data storage --------------------------------!
!
!
data_element create variable  &
   variable_name = .PMSM.Reaction_torque  &
   adams_id = 15  &
   initial_condition = 0.0  &
   function = ""
!
data_element create variable  &
   variable_name = .PMSM.OMEGA  &
   adams_id = 16  &
   initial_condition = 0.0  &
   function = ""
!
!--------------------------------- Materials ----------------------------------!
!
!
material create  &
   material_name = .PMSM.dw465_50  &
   adams_id = 1  &
   density = 7.65  &
   youngs_modulus = 1.96E+05  &
   poissons_ratio = 0.24
!
material create  &
   material_name = .PMSM.steel  &
   adams_id = 2  &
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
   default_coordinate_system = .PMSM.ground
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .PMSM.ground.MARKER_38  &
   adams_id = 38  &
   location = -3.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker attributes  &
   marker_name = .PMSM.ground.MARKER_38  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.ground.MARKER_12  &
   adams_id = 12  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker attributes  &
   marker_name = .PMSM.ground.MARKER_12  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.ground.MARKER_15  &
   adams_id = 15  &
   location = -0.1133546692, -0.1489671155, -1.063351483E-02  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM.ground.MARKER_15  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.ground.MARKER_49  &
   adams_id = 49  &
   location = -0.1720380837, -0.173420357, -3.4448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .PMSM.ground.MARKER_35  &
   adams_id = 35  &
   location = 0.0, -0.145787501, 3.506290619E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker attributes  &
   marker_name = .PMSM.ground.MARKER_35  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.ground.MARKER_53  &
   adams_id = 53  &
   location = -0.1720380837, -0.173420357, -3.4448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .PMSM.ground.MARKER_43  &
   adams_id = 43  &
   location = 0.0, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
!--------------------------------- _17_9___1 ----------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ground
!
part create rigid_body name_and_position  &
   part_name = .PMSM._17_9___1  &
   adams_id = 2  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM._17_9___1
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .PMSM._17_9___1.PSMAR  &
   adams_id = 16  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM._17_9___1.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .PMSM._17_9___1.cm  &
   adams_id = 17  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 90.0d, 90.0d, 0.0d
!
marker create  &
   marker_name = .PMSM._17_9___1.MARKER_3  &
   adams_id = 3  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM._17_9___1.MARKER_3  &
   visibility = off
!
marker create  &
   marker_name = .PMSM._17_9___1.MARKER_11  &
   adams_id = 11  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker attributes  &
   marker_name = .PMSM._17_9___1.MARKER_11  &
   visibility = off
!
marker create  &
   marker_name = .PMSM._17_9___1.MARKER_13  &
   adams_id = 13  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker attributes  &
   marker_name = .PMSM._17_9___1.MARKER_13  &
   visibility = off
!
marker create  &
   marker_name = .PMSM._17_9___1.MARKER_37  &
   adams_id = 37  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker attributes  &
   marker_name = .PMSM._17_9___1.MARKER_37  &
   visibility = off
!
part create rigid_body mass_properties  &
   part_name = .PMSM._17_9___1  &
   material_type = .PMSM.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .PMSM._17_9___1  &
   color = WHITE
!
!-------------------------------- _17_9___1_2 ---------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ground
!
part create rigid_body name_and_position  &
   part_name = .PMSM._17_9___1_2  &
   adams_id = 3  &
   location = 0.0, 1.0E-03, -4.0E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM._17_9___1_2
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .PMSM._17_9___1_2.MARKER_48  &
   adams_id = 48  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .PMSM._17_9___1_2.PSMAR  &
   adams_id = 18  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM._17_9___1_2.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .PMSM._17_9___1_2.cm  &
   adams_id = 19  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 90.0d, 90.0d, 0.0d
!
marker create  &
   marker_name = .PMSM._17_9___1_2.MARKER_51  &
   adams_id = 51  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .PMSM._17_9___1_2.MARKER_52  &
   adams_id = 52  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
part create rigid_body mass_properties  &
   part_name = .PMSM._17_9___1_2  &
   material_type = .PMSM.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .PMSM._17_9___1_2  &
   color = WHITE
!
!------ spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_ ------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ground
!
part create rigid_body name_and_position  &
   part_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_  &
   adams_id = 4  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_.PSMAR  &
   adams_id = 20  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_.cm  &
   adams_id = 21  &
   location = -0.1208546692, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 90.0d, 0.0d
!
marker create  &
   marker_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_.MARKER_4  &
   adams_id = 4  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
part create rigid_body mass_properties  &
   part_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_  &
   material_type = .PMSM.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_  &
   color = COLOR_R195G190B185
!
!------ spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_ ------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ground
!
part create rigid_body name_and_position  &
   part_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_  &
   adams_id = 5  &
   location = 0.0, 1.0E-03, -4.0E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_.MARKER_50  &
   adams_id = 50  &
   location = -0.1720380837, -0.174420357, -3.0448706074E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_.PSMAR  &
   adams_id = 22  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_.cm  &
   adams_id = 23  &
   location = -0.1208546692, -0.174420357, -3.0448706074E-02  &
   orientation = 0.0d, 90.0d, 0.0d
!
part create rigid_body mass_properties  &
   part_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_  &
   material_type = .PMSM.steel
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_  &
   color = COLOR_R195G190B185
!
!----------------------------------- DINGZI -----------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ground
!
part create rigid_body name_and_position  &
   part_name = .PMSM.DINGZI  &
   adams_id = 24  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.DINGZI
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .PMSM.DINGZI.PSMAR  &
   adams_id = 24  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM.DINGZI.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.DINGZI.cm  &
   adams_id = 25  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 90.0d, 0.0d
!
marker create  &
   marker_name = .PMSM.DINGZI.MARKER_5  &
   adams_id = 5  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker create  &
   marker_name = .PMSM.DINGZI.MARKER_8  &
   adams_id = 8  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker create  &
   marker_name = .PMSM.DINGZI.MARKER_14  &
   adams_id = 14  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .PMSM.DINGZI.MARKER_34  &
   adams_id = 34  &
   location = 0.0, -0.145787501, 3.506290619E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
part create rigid_body mass_properties  &
   part_name = .PMSM.DINGZI  &
   material_type = .PMSM.dw465_50
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .PMSM.DINGZI  &
   color = COLOR_R129G129B190
!
!---------------------------------- ZHUANZI -----------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ground
!
part create rigid_body name_and_position  &
   part_name = .PMSM.ZHUANZI  &
   adams_id = 33  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ZHUANZI
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .PMSM.ZHUANZI.PSMAR  &
   adams_id = 26  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM.ZHUANZI.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.ZHUANZI.cm  &
   adams_id = 27  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .PMSM.ZHUANZI.MARKER_7  &
   adams_id = 7  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM.ZHUANZI.MARKER_7  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.ZHUANZI.MARKER_36  &
   adams_id = 36  &
   location = -8.0581462153E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker attributes  &
   marker_name = .PMSM.ZHUANZI.MARKER_36  &
   visibility = off
!
part create rigid_body mass_properties  &
   part_name = .PMSM.ZHUANZI  &
   mass = 1.9902303912E-04  &
   center_of_mass_marker = .PMSM.ZHUANZI.cm  &
   ixx = 6.0830731614E-08  &
   iyy = 6.0830731614E-08  &
   izz = 1.2E-04  &
   ixy = 0.0  &
   izx = 0.0  &
   iyz = 0.0
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .PMSM.ZHUANZI  &
   color = COLOR_R129G129B190
!
!------------------------------------ TAO -------------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ground
!
part create rigid_body name_and_position  &
   part_name = .PMSM.TAO  &
   adams_id = 34  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.TAO
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .PMSM.TAO.PSMAR  &
   adams_id = 28  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .PMSM.TAO.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .PMSM.TAO.cm  &
   adams_id = 29  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 270.0d, 90.0d, 90.0d
!
marker create  &
   marker_name = .PMSM.TAO.MARKER_6  &
   adams_id = 6  &
   location = -2.6E-02, -0.1376686102, 2.2921324549E-03  &
   orientation = 0.0d, 0.0d, 0.0d
!
part create rigid_body mass_properties  &
   part_name = .PMSM.TAO  &
   material_type = .PMSM.dw465_50
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .PMSM.TAO  &
   color = COLOR_R129G129B190  &
   visibility = off
!
! ****** Graphics from Parasolid file ******
!
file parasolid read  &
   file_name = "gear_normal.xmt_txt"  &
   model_name = .PMSM
!
geometry attributes  &
   geometry_name = .PMSM._17_9___1.SOLID1  &
   color = WHITE
!
geometry attributes  &
   geometry_name = .PMSM._17_9___1_2.SOLID2  &
   color = WHITE
!
geometry attributes  &
   geometry_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_.SOLID3  &
   color = COLOR_R195G190B185
!
geometry attributes  &
   geometry_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_.SOLID4  &
   color = COLOR_R195G190B185
!
geometry attributes  &
   geometry_name = .PMSM.DINGZI.SOLID23  &
   color = COLOR_R129G129B190
!
geometry attributes  &
   geometry_name = .PMSM.ZHUANZI.SOLID32  &
   color = COLOR_R129G129B190
!
geometry attributes  &
   geometry_name = .PMSM.TAO.SOLID33  &
   color = COLOR_R129G129B190
!
!---------------------------------- Contacts ----------------------------------!
!
!
contact create  &
   contact_name = .PMSM.CONTACT_1  &
   adams_id = 1  &
   type = solid_to_solid  &
   i_geometry_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_.SOLID3  &
   j_geometry_name = .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_.SOLID4  &
   stiffness = 1.0E+08  &
   damping = 1.0E+04  &
   exponent = 2.2  &
   dmax = 1.0E-04
!
!----------------------------------- Joints -----------------------------------!
!
!
constraint create joint revolute  &
   joint_name = .PMSM.JOINT_10  &
   adams_id = 10  &
   i_marker_name = .PMSM._17_9___1_2.MARKER_48  &
   j_marker_name = .PMSM.ground.MARKER_49
!
constraint attributes  &
   constraint_name = .PMSM.JOINT_10  &
   name_visibility = off  &
   size_of_icons = 1.0E-02
!
constraint create joint fixed  &
   joint_name = .PMSM.JOINT_2  &
   adams_id = 2  &
   i_marker_name = .PMSM._17_9___1.MARKER_3  &
   j_marker_name =   &
                   .PMSM.spur_gear_gb_GB___Spur_gear_2M_17T_20PA_15FW____S17A75H50L18_0N_.MARKER_4
!
constraint attributes  &
   constraint_name = .PMSM.JOINT_2  &
   visibility = on  &
   name_visibility = off  &
   size_of_icons = 1.0E-02
!
constraint create joint fixed  &
   joint_name = .PMSM.JOINT_3  &
   adams_id = 3  &
   i_marker_name = .PMSM.DINGZI.MARKER_5  &
   j_marker_name = .PMSM.TAO.MARKER_6
!
constraint attributes  &
   constraint_name = .PMSM.JOINT_3  &
   visibility = on  &
   name_visibility = off  &
   size_of_icons = 1.0E-02
!
constraint create joint fixed  &
   joint_name = .PMSM.JOINT_4  &
   adams_id = 4  &
   i_marker_name = .PMSM.ZHUANZI.MARKER_7  &
   j_marker_name = .PMSM.DINGZI.MARKER_8
!
constraint attributes  &
   constraint_name = .PMSM.JOINT_4  &
   visibility = on  &
   name_visibility = off  &
   size_of_icons = 1.0E-02
!
constraint create joint fixed  &
   joint_name = .PMSM.JOINT_11  &
   adams_id = 11  &
   i_marker_name =   &
                   .PMSM.spur_gear_gb_GB___Spur_gear_2M_34T_20PA_15FW____S34A75H50L18_0N_.MARKER_50  &
   j_marker_name = .PMSM._17_9___1_2.MARKER_51
!
constraint attributes  &
   constraint_name = .PMSM.JOINT_11  &
   name_visibility = off  &
   size_of_icons = 1.0E-02
!
constraint create joint revolute  &
   joint_name = .PMSM.JOINT_6  &
   adams_id = 6  &
   i_marker_name = .PMSM._17_9___1.MARKER_11  &
   j_marker_name = .PMSM.ground.MARKER_12
!
constraint attributes  &
   constraint_name = .PMSM.JOINT_6  &
   visibility = on  &
   name_visibility = off  &
   size_of_icons = 1.0E-02
!
constraint create joint fixed  &
   joint_name = .PMSM.JOINT_7  &
   adams_id = 7  &
   i_marker_name = .PMSM._17_9___1.MARKER_13  &
   j_marker_name = .PMSM.DINGZI.MARKER_14
!
constraint attributes  &
   constraint_name = .PMSM.JOINT_7  &
   active = off  &
   visibility = on  &
   name_visibility = off  &
   size_of_icons = 1.0E-02
!
constraint create joint fixed  &
   joint_name = .PMSM.JOINT_8  &
   adams_id = 8  &
   i_marker_name = .PMSM.DINGZI.MARKER_34  &
   j_marker_name = .PMSM.ground.MARKER_35
!
constraint attributes  &
   constraint_name = .PMSM.JOINT_8  &
   active = off  &
   visibility = on  &
   name_visibility = off  &
   size_of_icons = 1.0E-02
!
constraint create joint fixed  &
   joint_name = .PMSM.JOINT_9  &
   adams_id = 9  &
   i_marker_name = .PMSM.ZHUANZI.MARKER_36  &
   j_marker_name = .PMSM._17_9___1.MARKER_37
!
constraint attributes  &
   constraint_name = .PMSM.JOINT_9  &
   visibility = on  &
   name_visibility = off  &
   size_of_icons = 1.0E-02
!
!----------------------------------- Forces -----------------------------------!
!
!
force create direct single_component_force  &
   single_component_force_name = .PMSM.SFORCE_6  &
   adams_id = 6  &
   type_of_freedom = rotational  &
   i_marker_name = .PMSM._17_9___1_2.MARKER_52  &
   j_marker_name = .PMSM.ground.MARKER_53  &
   action_only = on  &
   function = ""
!
!----------------------------- Simulation Scripts -----------------------------!
!
!
simulation script create  &
   sim_script_name = .PMSM.Last_Sim  &
   commands =   &
              "simulation single_run transient type=auto_select initial_static=no end_time=3.0E-02 step_size=6.0E-06 model_name=.PMSM"
!
!-------------------------- Adams View UDE Instances --------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ground
!
undo begin_block suppress = yes
!
ude create instance  &
   instance_name = .PMSM.Controls_Plant_5  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
ude create instance  &
   instance_name = .PMSM.Controls_Plant_6  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
ude create instance  &
   instance_name = .PMSM.gear_normal  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.input_channels  &
   object_value = .PMSM.OMEGA
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.output_channels  &
   object_value = .PMSM.Reaction_torque
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.file_name  &
   string_value = "Controls_Plant_5"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.host  &
   string_value = "DESKTOP-KEIPL8S"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_5.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .PMSM.Controls_Plant_5
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.input_channels  &
   object_value = .PMSM.OMEGA
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.output_channels  &
   object_value = .PMSM.Reaction_torque
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.file_name  &
   string_value = "Controls_Plant_6"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.host  &
   string_value = "DESKTOP-KEIPL8S"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.Controls_Plant_6.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .PMSM.Controls_Plant_6
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .PMSM.gear_normal.input_channels  &
   object_value = .PMSM.OMEGA
!
variable modify  &
   variable_name = .PMSM.gear_normal.output_channels  &
   object_value = .PMSM.Reaction_torque
!
variable modify  &
   variable_name = .PMSM.gear_normal.file_name  &
   string_value = "gear_normal"
!
variable modify  &
   variable_name = .PMSM.gear_normal.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .PMSM.gear_normal.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .PMSM.gear_normal.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .PMSM.gear_normal.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .PMSM.gear_normal.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .PMSM.gear_normal.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .PMSM.gear_normal.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .PMSM.gear_normal.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .PMSM.gear_normal.host  &
   string_value = "DESKTOP-KEIPL8S"
!
variable modify  &
   variable_name = .PMSM.gear_normal.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .PMSM.gear_normal.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .PMSM.gear_normal.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .PMSM.gear_normal.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .PMSM.gear_normal.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .PMSM.gear_normal.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.gear_normal.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.gear_normal.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.gear_normal.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .PMSM.gear_normal.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .PMSM.gear_normal
!
undo end_block
!
!------------------------------ Dynamic Graphics ------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .PMSM.ground
!
geometry create shape force  &
   force_name = .PMSM.SFORCE_6_force_graphic_1  &
   adams_id = 16  &
   force_element_name = .PMSM.SFORCE_6  &
   applied_at_marker_name = .PMSM._17_9___1_2.MARKER_52
!
geometry create shape gcontact  &
   contact_force_name = .PMSM.GCONTACT_15  &
   adams_id = 15  &
   contact_element_name = .PMSM.CONTACT_1  &
   force_display = components
!
geometry attributes  &
   geometry_name = .PMSM.GCONTACT_15  &
   color = RED
!
!---------------------------------- Motions -----------------------------------!
!
!
constraint create motion_generator  &
   motion_name = .PMSM.MOTION_1  &
   adams_id = 1  &
   type_of_freedom = rotational  &
   joint_name = .PMSM.JOINT_6  &
   time_derivative = velocity  &
   function = ""
!
constraint attributes  &
   constraint_name = .PMSM.MOTION_1  &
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
   model_name = PMSM  &
   create_results_file = off
!
!---------------------------------- Measures ----------------------------------!
!
!
measure create object  &
   measure_name = .PMSM.MOTJ  &
   from_first = yes  &
   object = .PMSM.JOINT_6  &
   characteristic = element_torque  &
   component = mag_component  &
   create_measure_display = no
!
data_element attributes  &
   data_element_name = .PMSM.MOTJ  &
   color = WHITE
!
measure create object  &
   measure_name = .PMSM.JOINT_10_MEA_1  &
   from_first = yes  &
   object = .PMSM.JOINT_10  &
   characteristic = element_torque  &
   component = z_component
!
data_element attributes  &
   data_element_name = .PMSM.JOINT_10_MEA_1  &
   color = WHITE
!
measure create object  &
   measure_name = .PMSM.JOINT_6_MEA_1  &
   from_first = yes  &
   object = .PMSM.JOINT_6  &
   characteristic = element_torque  &
   component = mag_component
!
data_element attributes  &
   data_element_name = .PMSM.JOINT_6_MEA_1  &
   color = WHITE
!
!---------------------------- Adams View Variables ----------------------------!
!
!
variable create  &
   variable_name = .PMSM.dlgs  &
   integer_value = 1
!
!---------------------------- Function definitions ----------------------------!
!
!
constraint modify motion_generator  &
   motion_name = .PMSM.MOTION_1  &
   function = "VARVAL(.PMSM.OMEGA)"
!
data_element modify variable  &
   variable_name = .PMSM.Reaction_torque  &
   function = ".PMSM.JOINT_6_MEA_1"
!
data_element modify variable  &
   variable_name = .PMSM.OMEGA  &
   function = "0"
!
force modify direct single_component_force  &
   single_component_force_name = .PMSM.SFORCE_6  &
   function = "STEP(time,0.4,0,0.4001,70)"
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .PMSM.Controls_Plant_5
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .PMSM.Controls_Plant_6
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .PMSM.gear_normal
!
!--------------------------- Expression definitions ---------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = ground
!
material modify  &
   material_name = .PMSM.steel  &
   density = (7801.0(kg/meter**3))  &
   youngs_modulus = (2.07E+11(Newton/meter**2))
!
geometry modify shape force  &
   force_name = .PMSM.SFORCE_6_force_graphic_1  &
   applied_at_marker_name = (.PMSM.SFORCE_6.i)
!
model display  &
   model_name = PMSM
