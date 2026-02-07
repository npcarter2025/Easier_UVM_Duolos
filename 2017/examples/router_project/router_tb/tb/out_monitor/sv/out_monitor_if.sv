// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: out_monitor_if.sv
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
// Description: Signal interface for agent out_monitor
//=============================================================================

`ifndef OUT_MONITOR_IF_SV
`define OUT_MONITOR_IF_SV

interface out_monitor_if(); 

  timeunit      1ns;
  timeprecision 1ns;

  import router_common_pkg::*;
  import router_common_env_pkg::*;
  import out_monitor_pkg::*;

  logic       clk;
  logic [7:0] data_out [4];
  logic       valid_out [4];

  // You can insert properties and assertions here

  // You can insert code here by setting if_inc_inside_interface in file out_monitor.tpl

endinterface : out_monitor_if

`endif // OUT_MONITOR_IF_SV

