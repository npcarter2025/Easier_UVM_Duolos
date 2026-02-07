#!/bin/sh
IUS_HOME=`ncroot`
irun -vtimescale 1ns/1ns -uvmhome ${IUS_HOME}/tools/methodology/UVM/CDNS-1.2 \
+incdir+../tb/include \
+incdir+../tb/myagent/sv \
+incdir+../tb/toplevel/sv \
+incdir+../tb/toplevel_test/sv \
+incdir+../tb/toplevel_tb/sv \
-F ../dut/files.f \
../dut/common_pkg.sv \
../tb/include/common_env_pkg.sv \
../tb/regmodel/regmodel.sv \
../tb/myagent/sv/myagent_pkg.sv \
../tb/myagent/sv/myagent_if.sv \
../tb/toplevel/sv/toplevel_pkg.sv \
../tb/toplevel_test/sv/toplevel_test_pkg.sv \
../tb/toplevel_tb/sv/toplevel_th.sv \
../tb/toplevel_tb/sv/toplevel_tb.sv \
+UVM_TESTNAME=toplevel_test +UVM_VERBOSITY=HIGH +UVM_OBJECTION_TRACE +UVM_PHASE_TRACE $* 
