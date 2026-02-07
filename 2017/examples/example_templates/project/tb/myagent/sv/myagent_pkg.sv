// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_pkg.sv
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
// Description: Package for agent myagent
//=============================================================================

package myagent_pkg;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  import common_pkg::*;
  import common_env_pkg::*;
  import regmodel_pkg::*;

  `include "myagent_mytrans.sv"
  `include "myagent_config.sv"
  `include "myagent_driver.sv"
  `include "myagent_monitor.sv"
  `include "myagent_sequencer.sv"
  `include "myagent_coverage.sv"
  `include "myagent_agent.sv"
  `include "myagent_seq_lib.sv"
  `include "reg2myagent_adapter.sv"
  `include "myagent_env_coverage.sv"
  `include "myagent_env.sv"
  `include "myagent_env_seq_lib.sv"

endpackage : myagent_pkg
