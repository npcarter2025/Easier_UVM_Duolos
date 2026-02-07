// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: reg_agent_pkg.sv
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
// Description: Package for agent reg_agent
//=============================================================================

package reg_agent_pkg;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  import router_common_pkg::*;
  import router_common_env_pkg::*;
  import regmodel_pkg::*;

  `include "reg_agent_reg_trans.sv"
  `include "reg_agent_config.sv"
  `include "reg_agent_driver.sv"
  `include "reg_agent_monitor.sv"
  `include "reg_agent_sequencer.sv"
  `include "reg_agent_coverage.sv"
  `include "reg_agent_agent.sv"
  `include "reg_agent_seq_lib.sv"
  `include "reg2reg_agent_adapter.sv"
  `include "reg_agent_env_coverage.sv"
  `include "reg_agent_env.sv"
  `include "reg_agent_env_seq_lib.sv"

endpackage : reg_agent_pkg
