// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: port_agent_pkg.sv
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
// Description: Package for agent port_agent
//=============================================================================

package port_agent_pkg;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  import router_common_pkg::*;
  import router_common_env_pkg::*;

  `include "port_agent_port_trans.sv"
  `include "port_agent_config.sv"
  `include "port_agent_driver.sv"
  `include "port_agent_monitor.sv"
  `include "port_agent_sequencer.sv"
  `include "port_agent_coverage.sv"
  `include "port_agent_agent.sv"
  `include "port_agent_seq_lib.sv"

endpackage : port_agent_pkg
