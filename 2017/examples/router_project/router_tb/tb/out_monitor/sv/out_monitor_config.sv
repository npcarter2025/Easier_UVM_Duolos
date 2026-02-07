// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: out_monitor_config.sv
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
// Description: Configuration for agent out_monitor
//=============================================================================

`ifndef OUT_MONITOR_CONFIG_SV
`define OUT_MONITOR_CONFIG_SV

// You can insert code here by setting agent_config_inc_before_class in file out_monitor.tpl

class out_monitor_config extends uvm_object;

  // Do not register config class with the factory

  virtual out_monitor_if   vif;
                  
  uvm_active_passive_enum  is_active = UVM_ACTIVE;
  bit                      coverage_enable;       
  bit                      checks_enable;         

  // You can insert variables here by setting config_var in file out_monitor.tpl

  // You can remove new by setting agent_config_generate_methods_inside_class = no in file out_monitor.tpl

  extern function new(string name = "");

  // You can insert code here by setting agent_config_inc_inside_class in file out_monitor.tpl

endclass : out_monitor_config 


// You can remove new by setting agent_config_generate_methods_after_class = no in file out_monitor.tpl

function out_monitor_config::new(string name = "");
  super.new(name);
endfunction : new


// You can insert code here by setting agent_config_inc_after_class in file out_monitor.tpl

`endif // OUT_MONITOR_CONFIG_SV

