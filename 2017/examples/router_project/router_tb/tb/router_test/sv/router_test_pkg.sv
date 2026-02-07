// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: router_test_pkg.sv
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
// Description: Test package for router
//=============================================================================

`ifndef ROUTER_TEST_PKG_SV
`define ROUTER_TEST_PKG_SV

package router_test_pkg;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  import regmodel_pkg::*;

  import router_common_pkg::*;
  import router_common_env_pkg::*;
  import reg_agent_pkg::*;
  import port_agent_pkg::*;
  import out_monitor_pkg::*;
  import router_pkg::*;

  `include "router_test.sv"

endpackage : router_test_pkg

`endif // ROUTER_TEST_PKG_SV

