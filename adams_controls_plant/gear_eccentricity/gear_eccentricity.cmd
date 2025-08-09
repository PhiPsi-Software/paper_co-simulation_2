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
if condition = (! db_exists(".colors.COLOR_R206G215B230"))
!
color create  &
   color_name = .colors.COLOR_R206G215B230  &
   red_component = 0.8078431373  &
   blue_component = 0.9058823529  &
   green_component = 0.8431372549
!
else 
!
color modify  &
   color_name = .colors.COLOR_R206G215B230  &
   red_component = 0.8078431373  &
   blue_component = 0.9058823529  &
   green_component = 0.8431372549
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
   model_name = Adams_Model
!
view erase
!
!-------------------------------- Data storage --------------------------------!
!
!
data_element create variable  &
   variable_name = .Adams_Model.Maxwell_omega  &
   adams_id = 1  &
   function = ""
!
data_element create variable  &
   variable_name = .Adams_Model.Adams_fanliju  &
   adams_id = 2  &
   function = ""
!
!--------------------------------- Materials ----------------------------------!
!
!
material create  &
   material_name = .Adams_Model.materials_ground_1  &
   adams_id = 1  &
   density = 7900.0  &
   youngs_modulus = 2.1E+11  &
   poissons_ratio = 0.3
!
material create  &
   material_name = .Adams_Model.materials__17_1_1  &
   adams_id = 2  &
   density = 7900.0  &
   youngs_modulus = 2.1E+11  &
   poissons_ratio = 0.3
!
material create  &
   material_name = .Adams_Model.materials__34_1_1  &
   adams_id = 3  &
   density = 7900.0  &
   youngs_modulus = 2.1E+11  &
   poissons_ratio = 0.3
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
part modify rigid_body name_and_position  &
   part_name = ground  &
   adams_id = 3
!
defaults model  &
   part_name = ground
!
defaults coordinate_system  &
   default_coordinate_system = .Adams_Model.ground
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .Adams_Model.ground.MARKER_Revolute__17_1_ground_ground  &
   adams_id = 4  &
   location = -0.12312, 1.087E-02, 8.0E-02  &
   orientation = 90.0d, 90.0d, 0.0d
!
marker create  &
   marker_name = .Adams_Model.ground.MARKER_Revolute__34_1_ground_ground  &
   adams_id = 7  &
   location = -0.12312, 3.18E-03, 2.933E-02  &
   orientation = 90.0d, 80.0d, 0.0d
!
marker create  &
   marker_name = .Adams_Model.ground.MARKER_2  &
   adams_id = 2  &
   location = -0.1231194309, 3.1843841984E-03, 2.9329142802E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
part create rigid_body mass_properties  &
   part_name = .Adams_Model.ground  &
   material_type = .Adams_Model.materials_ground_1
!
!----------------------------------- _17_1 ------------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .Adams_Model.ground
!
part create rigid_body name_and_position  &
   part_name = .Adams_Model._17_1  &
   adams_id = 1  &
   comments = "17_1"  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .Adams_Model._17_1
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .Adams_Model._17_1.MARKER_Revolute__17_1_ground__17_1  &
   adams_id = 3  &
   location = -0.12312, 1.087E-02, 8.0E-02  &
   orientation = 90.0d, 90.0d, 0.0d
!
marker create  &
   marker_name = .Adams_Model._17_1.PSMAR  &
   adams_id = 8  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .Adams_Model._17_1.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .Adams_Model._17_1.cm  &
   adams_id = 9  &
   location = -0.1231194308, 1.0873426622E-02, 8.0004978701E-02  &
   orientation = 359.999999979d, 24.4246531705d, 8.4947663594E-08d
!
part create rigid_body mass_properties  &
   part_name = .Adams_Model._17_1  &
   material_type = .Adams_Model.materials__17_1_1
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .Adams_Model._17_1  &
   color = COLOR_R206G215B230
!
!----------------------------------- _34_1 ------------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .Adams_Model.ground
!
part create rigid_body name_and_position  &
   part_name = .Adams_Model._34_1  &
   adams_id = 2  &
   comments = "34_1"  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
defaults coordinate_system  &
   default_coordinate_system = .Adams_Model._34_1
!
! ****** Markers for current part ******
!
marker create  &
   marker_name = .Adams_Model._34_1.PSMAR  &
   adams_id = 10  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0d, 0.0d, 0.0d
!
marker attributes  &
   marker_name = .Adams_Model._34_1.PSMAR  &
   visibility = off
!
marker create  &
   marker_name = .Adams_Model._34_1.cm  &
   adams_id = 11  &
   location = -0.1231194309, 3.1843841984E-03, 2.9329142802E-02  &
   orientation = 359.9999999918d, 34.1708678606d, 7.7080704722E-09d
!
marker create  &
   marker_name = .Adams_Model._34_1.MARKER_Revolute__34_1_ground__34_1  &
   adams_id = 12  &
   location = -0.12312, 3.18E-03, 2.933E-02  &
   orientation = 90.0d, 80.0d, 0.0d
!
marker create  &
   marker_name = .Adams_Model._34_1.MARKER_1  &
   adams_id = 1  &
   location = -0.1231194309, 3.1843841984E-03, 2.9329142802E-02  &
   orientation = 270.0d, 90.0d, 90.0d
!
part create rigid_body mass_properties  &
   part_name = .Adams_Model._34_1  &
   material_type = .Adams_Model.materials__34_1_1
!
! ****** Graphics for current part ******
!
part attributes  &
   part_name = .Adams_Model._34_1  &
   color = COLOR_R206G215B230
!
! ****** Graphics from Parasolid file ******
!
file parasolid read  &
   file_name = "Controls_Plant_2.xmt_txt"  &
   model_name = .Adams_Model
!
geometry attributes  &
   geometry_name = .Adams_Model._17_1.______1_1_  &
   color = COLOR_R206G215B230
!
geometry attributes  &
   geometry_name = .Adams_Model._34_1.______1_2_  &
   color = COLOR_R206G215B230
!
!---------------------------------- Contacts ----------------------------------!
!
!
contact create  &
   contact_name = .Adams_Model.contact__17_1__34_1_1  &
   adams_id = 1  &
   type = solid_to_solid  &
   i_geometry_name = .Adams_Model._17_1.______1_1_  &
   j_geometry_name = .Adams_Model._34_1.______1_2_  &
   stiffness = 1.0E+08  &
   damping = 1.0E+04  &
   exponent = 2.2  &
   dmax = 1.0E-04  &
   coulomb_friction = off  &
   mu_static = 0.3  &
   mu_dynamic = 0.2
!
!----------------------------------- Joints -----------------------------------!
!
!
constraint create joint revolute  &
   joint_name = .Adams_Model.revolute__17_1_ground_1  &
   adams_id = 1  &
   i_marker_name = .Adams_Model._17_1.MARKER_Revolute__17_1_ground__17_1  &
   j_marker_name = .Adams_Model.ground.MARKER_Revolute__17_1_ground_ground
!
constraint create joint revolute  &
   joint_name = .Adams_Model.revolute__34_1_ground_1  &
   adams_id = 2  &
   i_marker_name = .Adams_Model._34_1.MARKER_Revolute__34_1_ground__34_1  &
   j_marker_name = .Adams_Model.ground.MARKER_Revolute__34_1_ground_ground
!
!----------------------------------- Forces -----------------------------------!
!
!
force create direct single_component_force  &
   single_component_force_name = .Adams_Model.SFORCE_1  &
   adams_id = 1  &
   type_of_freedom = rotational  &
   i_marker_name = .Adams_Model._34_1.MARKER_1  &
   j_marker_name = .Adams_Model.ground.MARKER_2  &
   action_only = on  &
   function = ""
!
!----------------------------- Simulation Scripts -----------------------------!
!
!
simulation script create  &
   sim_script_name = .Adams_Model.Last_Sim  &
   commands =   &
              "simulation single_run transient type=auto_select initial_static=no end_time=5.0 number_of_steps=50 model_name=.Adams_Model"
!
!-------------------------- Adams View UDE Instances --------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .Adams_Model.ground
!
undo begin_block suppress = yes
!
ude create instance  &
   instance_name = .Adams_Model.Controls_Plant_1  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
ude create instance  &
   instance_name = .Adams_Model.Controls_Plant_20  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
ude create instance  &
   instance_name = .Adams_Model.Controls_Plant_2  &
   definition_name = .controls.controls_plant  &
   location = 0.0, 0.0, 0.0  &
   orientation = 0.0, 0.0, 0.0
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.input_channels  &
   object_value = .Adams_Model.Maxwell_omega
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.output_channels  &
   object_value = .Adams_Model.Adams_fanliju
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.file_name  &
   string_value = "Controls_Plant_1"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.host  &
   string_value = "DESKTOP-KEIPL8S"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_1.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .Adams_Model.Controls_Plant_1
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.input_channels  &
   object_value = .Adams_Model.Maxwell_omega
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.output_channels  &
   object_value = .Adams_Model.Adams_fanliju
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.file_name  &
   string_value = "Controls_Plant_20"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.host  &
   string_value = "DESKTOP-KEIPL8S"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_20.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .Adams_Model.Controls_Plant_20
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.input_channels  &
   object_value = .Adams_Model.Maxwell_omega
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.output_channels  &
   object_value = .Adams_Model.Adams_fanliju
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.file_name  &
   string_value = "Controls_Plant_2"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.event_name  &
   string_value = ""
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.solver_type  &
   string_value = "cplusplus"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.target  &
   string_value = "MATLAB"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.FMI_Master  &
   string_value = "none"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.analysis_type  &
   string_value = "non_linear"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.analysis_init  &
   string_value = "no"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.analysis_init_str  &
   string_value = ""
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.user_lib  &
   string_value = ""
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.host  &
   string_value = "DESKTOP-KEIPL8S"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.dynamic_state  &
   string_value = "on"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.tcp_ip  &
   string_value = "off"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.output_rate  &
   integer_value = 1
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.realtime  &
   string_value = "off"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.include_mnf  &
   string_value = "no"
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.hp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.pv_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.gp_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.pf_group  &
   object_value = (NONE)
!
variable modify  &
   variable_name = .Adams_Model.Controls_Plant_2.ude_group  &
   object_value = (NONE)
!
ude modify instance  &
   instance_name = .Adams_Model.Controls_Plant_2
!
undo end_block
!
!------------------------------ Dynamic Graphics ------------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = .Adams_Model.ground
!
geometry create shape force  &
   force_name = .Adams_Model.SFORCE_1_force_graphic_1  &
   adams_id = 1  &
   force_element_name = .Adams_Model.SFORCE_1  &
   applied_at_marker_name = .Adams_Model._34_1.MARKER_1
!
!---------------------------------- Motions -----------------------------------!
!
!
constraint create motion_generator  &
   motion_name = .Adams_Model.revolute__17_1_ground_1_1  &
   adams_id = 1  &
   type_of_freedom = rotational  &
   joint_name = .Adams_Model.revolute__17_1_ground_1  &
   time_derivative = velocity  &
   function = ""
!
!----------------------------- Analysis settings ------------------------------!
!
!
!---------------------------- Function definitions ----------------------------!
!
!
constraint modify motion_generator  &
   motion_name = .Adams_Model.revolute__17_1_ground_1_1  &
   function = "VARVAL(.Adams_Model.Maxwell_omega)"
!
data_element modify variable  &
   variable_name = .Adams_Model.Maxwell_omega  &
   function = "0"
!
data_element modify variable  &
   variable_name = .Adams_Model.Adams_fanliju  &
   function = "TX(.Adams_Model._17_1.MARKER_Revolute__17_1_ground__17_1,.Adams_Model.ground.MARKER_Revolute__17_1_ground_ground,.Adams_Model._17_1.MARKER_Revolute__17_1_ground__17_1)"
!
force modify direct single_component_force  &
   single_component_force_name = .Adams_Model.SFORCE_1  &
   function = "STEP(time,0.4,0,0.4001,-70)"
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .Adams_Model.Controls_Plant_1
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .Adams_Model.Controls_Plant_20
!
!-------------------------- Adams View UDE Instance ---------------------------!
!
!
ude modify instance  &
   instance_name = .Adams_Model.Controls_Plant_2
!
!--------------------------- Expression definitions ---------------------------!
!
!
defaults coordinate_system  &
   default_coordinate_system = ground
!
geometry modify shape force  &
   force_name = .Adams_Model.SFORCE_1_force_graphic_1  &
   applied_at_marker_name = (.Adams_Model.SFORCE_1.i)
!
model display  &
   model_name = Adams_Model
