// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: toplevel_config.sv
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
// Description: Configuration for toplevel
//=============================================================================

`ifndef TOPLEVEL_CONFIG_SV
`define TOPLEVEL_CONFIG_SV

// Start of inlined include file project/tb/include/top_env_config_inc_before_class.sv
// End of inlined include file

class toplevel_config extends uvm_object;

  // Do not register config class with the factory

  rand myagent_config  m_myagent_config;

  // Extra configuration variables from common.tpl
  int count = 0;

  // You can remove new by setting top_env_config_generate_methods_inside_class = no in file common.tpl

  extern function new(string name = "");

  // Start of inlined include file project/tb/include/top_env_config_inc_inside_class.sv
  // End of inlined include file

endclass : toplevel_config 


// You can remove new by setting top_env_config_generate_methods_after_class = no in file common.tpl

function toplevel_config::new(string name = "");
  super.new(name);

  m_myagent_config                 = new("m_myagent_config");
  m_myagent_config.is_active       = UVM_ACTIVE;             
  m_myagent_config.checks_enable   = 0;                      
  m_myagent_config.coverage_enable = 0;                      

  // You can insert code here by setting top_env_config_append_to_new in file common.tpl

endfunction : new


// Start of inlined include file project/tb/include/top_env_config_inc_after_class.sv
// End of inlined include file

`endif // TOPLEVEL_CONFIG_SV

