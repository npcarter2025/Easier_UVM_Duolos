#!/bin/sh
vcs -sverilog +acc +vpi -timescale=1ns/1ns -ntb_opts uvm-1.2 \
+incdir+../tb/include \
+incdir+../tb/port_agent/sv \
+incdir+../tb/out_monitor/sv \
+incdir+../tb/reg_agent/sv \
+incdir+../tb/router/sv \
+incdir+../tb/router_test/sv \
+incdir+../tb/router_tb/sv \
-F ../dut/files.f \
../tb/include/router_common_env_pkg.sv \
../tb/regmodel/router_regmodel.sv \
../tb/port_agent/sv/port_agent_pkg.sv \
../tb/port_agent/sv/port_agent_if.sv \
../tb/out_monitor/sv/out_monitor_pkg.sv \
../tb/out_monitor/sv/out_monitor_if.sv \
../tb/reg_agent/sv/reg_agent_pkg.sv \
../tb/reg_agent/sv/reg_agent_if.sv \
../tb/router/sv/router_pkg.sv \
../tb/router_test/sv/router_test_pkg.sv \
../tb/router_tb/sv/router_th.sv \
../tb/router_tb/sv/router_tb.sv \
-R +UVM_TESTNAME=router_test +UVM_VERBOSITY=UVM_MEDIUM +UVM_PHASE_TRACE $* 
