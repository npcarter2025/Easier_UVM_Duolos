// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: port_agent_config.sv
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
// Description: Configuration for agent port_agent
//=============================================================================

`ifndef PORT_AGENT_CONFIG_SV
`define PORT_AGENT_CONFIG_SV

// You can insert code here by setting agent_config_inc_before_class in file port_agent.tpl

class port_agent_config extends uvm_object;

  // Do not register config class with the factory

  virtual port_agent_if    vif;
                  
  uvm_active_passive_enum  is_active = UVM_ACTIVE;
  bit                      coverage_enable;       
  bit                      checks_enable;         

  // You can insert variables here by setting config_var in file port_agent.tpl

  // You can remove new by setting agent_config_generate_methods_inside_class = no in file port_agent.tpl

  extern function new(string name = "");

  // You can insert code here by setting agent_config_inc_inside_class in file port_agent.tpl

endclass : port_agent_config 


// You can remove new by setting agent_config_generate_methods_after_class = no in file port_agent.tpl

function port_agent_config::new(string name = "");
  super.new(name);
endfunction : new


// You can insert code here by setting agent_config_inc_after_class in file port_agent.tpl

`endif // PORT_AGENT_CONFIG_SV

