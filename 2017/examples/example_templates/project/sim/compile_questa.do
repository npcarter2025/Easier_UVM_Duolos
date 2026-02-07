
file delete -force work

vlib work

#compile the dut code
set cmd "vlog -F ../dut/files.f"
eval $cmd

set cmd "vlog -sv ../dut/common_pkg.sv"
eval $cmd

#compile the register model package
set cmd "vlog -sv  ../tb/regmodel/regmodel.sv"
eval $cmd

set tb_name toplevel
set cmd "vlog -sv +incdir+../tb/include  ../tb/include/common_env_pkg.sv"
eval $cmd

set agent_list {\ 
    myagent \
}
foreach  ele $agent_list {
  if {$ele != " "} {
    set cmd  "vlog -sv +incdir+../tb/include +incdir+../tb/"
    append cmd $ele "/sv ../tb/" $ele "/sv/" $ele "_pkg.sv ../tb/" $ele "/sv/" $ele "_if.sv"
    eval $cmd
  }
}

set cmd  "vlog -sv +incdir+../tb/include +incdir+../tb/"
append cmd $tb_name "/sv ../tb/" $tb_name "/sv/" $tb_name "_pkg.sv"
eval $cmd

set cmd  "vlog -sv +incdir+../tb/include +incdir+../tb/"
append cmd $tb_name "_test/sv ../tb/" $tb_name "_test/sv/" $tb_name "_test_pkg.sv"
eval $cmd

set cmd  "vlog -sv -timescale 1ns/1ns +incdir+../tb/include +incdir+../tb/"
append cmd $tb_name "_tb/sv ../tb/" $tb_name "_tb/sv/" $tb_name "_th.sv"
eval $cmd

set cmd  "vlog -sv -timescale 1ns/1ns +incdir+../tb/include +incdir+../tb/"
append cmd $tb_name "_tb/sv ../tb/" $tb_name "_tb/sv/" $tb_name "_tb.sv"
eval $cmd

vsim toplevel_tb +UVM_TESTNAME=toplevel_test +UVM_VERBOSITY=HIGH +UVM_OBJECTION_TRACE +UVM_PHASE_TRACE -voptargs=+acc -solvefaildebug -uvmcontrol=all -classdebug
run 0
#do wave.do
