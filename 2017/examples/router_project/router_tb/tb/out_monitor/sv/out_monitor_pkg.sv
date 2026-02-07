// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: out_monitor_pkg.sv
//
// Author   : Name   : UVM Generator
//            Email  : test@example.com
//            Dept   : Verification
//            Company: Test Company
//            Year   : 2026
//
// Version:   1.0
//
// Code created by Easier UVM Code Generator version 2017-01-19 on Fri Feb  6 20:16:42 2026
//=============================================================================
// Description: Package for agent out_monitor
//=============================================================================

package out_monitor_pkg;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  import router_common_pkg::*;
  import router_common_env_pkg::*;

  `include "out_monitor_out_trans.sv"
  `include "out_monitor_config.sv"
  `include "out_monitor_driver.sv"
  `include "out_monitor_monitor.sv"
  `include "out_monitor_sequencer.sv"
  `include "out_monitor_coverage.sv"
  `include "out_monitor_agent.sv"
  `include "out_monitor_seq_lib.sv"

endpackage : out_monitor_pkg
