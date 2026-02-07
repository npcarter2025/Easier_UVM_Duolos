// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_config.sv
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
// Description: Configuration for agent myagent
//=============================================================================

`ifndef MYAGENT_CONFIG_SV
`define MYAGENT_CONFIG_SV

// Start of inlined include file project/tb/include/myagent_config_inc_before_class.sv
// End of inlined include file

class myagent_config extends uvm_object;

  // Do not register config class with the factory

  virtual myagent_if       vif;
                  
  bus_reg_block            regmodel;
             
  uvm_active_passive_enum  is_active = UVM_ACTIVE;
  bit                      coverage_enable;       
  bit                      checks_enable;         

  // Extra configuration variables from myagent.tpl
  int count = 0;

  // You can remove new by setting agent_config_generate_methods_inside_class = no in file myagent.tpl

  extern function new(string name = "");

  // Start of inlined include file project/tb/include/myagent_config_inc_inside_class.sv
  // End of inlined include file

endclass : myagent_config 


// You can remove new by setting agent_config_generate_methods_after_class = no in file myagent.tpl

function myagent_config::new(string name = "");
  super.new(name);
endfunction : new


// Start of inlined include file project/tb/include/myagent_config_inc_after_class.sv
// End of inlined include file

`endif // MYAGENT_CONFIG_SV

