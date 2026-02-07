
file delete -force work

alib work

# Compile the dut code
#set cmd "alog -uvm -F ../dut/files.f"  # Previous version using UVM 1.1d
set cmd "alog +incdir+$aldec/vlib/uvm-1.2/src -l uvm_1_2 -err VCP5417 W9 -err VCP3003 W9 -err VCP2129 W9 -F ../dut/files.f"
eval $cmd

#set cmd "alog -uvm "  # Previous version using UVM 1.1d
set cmd "alog +incdir+$aldec/vlib/uvm-1.2/src -l uvm_1_2 -err VCP5417 W9 -err VCP3003 W9 -err VCP2129 W9 "

# Compile the common package
append cmd " ../dut/common_pkg.sv"

# Compile the register model package
append cmd "  ../tb/regmodel/regmodel.sv"

set tb_name toplevel
append cmd " +incdir+../tb/include "

# Compile the common env package
append cmd " ../tb/include/common_env_pkg.sv"

# Compile the agents
set agent_list {\ 
    myagent \
}
foreach  ele $agent_list {
  if {$ele != " "} {
    append cmd " +incdir+../tb/" $ele "/sv ../tb/" $ele "/sv/" $ele "_pkg.sv ../tb/" $ele "/sv/" $ele "_if.sv"
  }
}

# Compile the test and the modules
append cmd " +incdir+../tb/" $tb_name "/sv"
append cmd " ../tb/" $tb_name "/sv/" $tb_name "_pkg.sv"
append cmd " ../tb/" $tb_name "_test/sv/" $tb_name "_test_pkg.sv"
append cmd " ../tb/" $tb_name "_tb/sv/" $tb_name "_th.sv"
append cmd " ../tb/" $tb_name "_tb/sv/" $tb_name "_tb.sv"
eval $cmd

asim toplevel_tb +UVM_TESTNAME=toplevel_test +UVM_VERBOSITY=HIGH +UVM_OBJECTION_TRACE +UVM_PHASE_TRACE -voptargs=+acc -solvefaildebug -uvmcontrol=all -classdebug
run -all
quit
