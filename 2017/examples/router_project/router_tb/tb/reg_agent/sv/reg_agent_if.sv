// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: reg_agent_if.sv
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
// Description: Signal interface for agent reg_agent
//=============================================================================

`ifndef REG_AGENT_IF_SV
`define REG_AGENT_IF_SV

interface reg_agent_if(); 

  timeunit      1ns;
  timeprecision 1ns;

  import router_common_pkg::*;
  import router_common_env_pkg::*;
  import reg_agent_pkg::*;

  logic        clk;
  logic [3:0]  addr;
  logic [31:0] wdata;
  logic        en;
  logic        we;
  logic [31:0] rdata;

  // You can insert properties and assertions here

  // You can insert code here by setting if_inc_inside_interface in file reg_agent.tpl

endinterface : reg_agent_if

`endif // REG_AGENT_IF_SV

