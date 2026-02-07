// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: port_agent_if.sv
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
// Description: Signal interface for agent port_agent
//=============================================================================

`ifndef PORT_AGENT_IF_SV
`define PORT_AGENT_IF_SV

interface port_agent_if(); 

  timeunit      1ns;
  timeprecision 1ns;

  import router_common_pkg::*;
  import router_common_env_pkg::*;
  import port_agent_pkg::*;

  logic       clk;
  logic [7:0] data;
  logic [1:0] addr;
  logic       valid;
  logic       ready;

  // You can insert properties and assertions here

  // You can insert code here by setting if_inc_inside_interface in file port_agent.tpl

endinterface : port_agent_if

`endif // PORT_AGENT_IF_SV

