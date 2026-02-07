// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: router_pkg.sv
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
// Description: Package for router
//=============================================================================

package router_pkg;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  import regmodel_pkg::*;
  import router_common_pkg::*;
  import router_common_env_pkg::*;
  import reg_agent_pkg::*;
  import port_agent_pkg::*;
  import out_monitor_pkg::*;

  `include "router_config.sv"
  `include "router_seq_lib.sv"
  `include "router_env.sv"

endpackage : router_pkg

