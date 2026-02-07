// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_if.sv
//
// Author   : Name   : My name
//            Email  : my.email
//            Tel    : My telephone
//            Dept   : My department
//            Company: My company
//            Year   : My year
//
// Version:   Version_string
//
// Code created by Easier UVM Code Generator version 2017-01-19 on Fri Feb  6 20:03:55 2026
//=============================================================================
// Description: Signal interface for agent myagent
//=============================================================================

`ifndef MYAGENT_IF_SV
`define MYAGENT_IF_SV

interface myagent_if(); 

  timeunit      1ns;
  timeprecision 1ns;

  import common_pkg::*;
  import common_env_pkg::*;
  import myagent_pkg::*;

  logic clk;
  byte data;

  // You can insert properties and assertions here

  // Start of inlined include file project/tb/include/if_inc_inside_interface.sv
  // End of inlined include file

endinterface : myagent_if

`endif // MYAGENT_IF_SV

