// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: router_config.sv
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
// Description: Configuration for router
//=============================================================================

`ifndef ROUTER_CONFIG_SV
`define ROUTER_CONFIG_SV

// You can insert code here by setting top_env_config_inc_before_class in file common.tpl

class router_config extends uvm_object;

  // Do not register config class with the factory

  rand reg_agent_config    m_reg_agent_config;   
  rand port_agent_config   m_port_agent_0_config;
  rand port_agent_config   m_port_agent_1_config;
  rand out_monitor_config  m_out_monitor_config; 

  // You can insert variables here by setting config_var in file common.tpl

  // You can remove new by setting top_env_config_generate_methods_inside_class = no in file common.tpl

  extern function new(string name = "");

  // You can insert code here by setting top_env_config_inc_inside_class in file common.tpl

endclass : router_config 


// You can remove new by setting top_env_config_generate_methods_after_class = no in file common.tpl

function router_config::new(string name = "");
  super.new(name);

  m_reg_agent_config                    = new("m_reg_agent_config");   
  m_reg_agent_config.is_active          = UVM_ACTIVE;                  
  m_reg_agent_config.checks_enable      = 1;                           
  m_reg_agent_config.coverage_enable    = 1;                           

  m_port_agent_0_config                 = new("m_port_agent_0_config");
  m_port_agent_0_config.is_active       = UVM_ACTIVE;                  
  m_port_agent_0_config.checks_enable   = 1;                           
  m_port_agent_0_config.coverage_enable = 1;                           

  m_port_agent_1_config                 = new("m_port_agent_1_config");
  m_port_agent_1_config.is_active       = UVM_ACTIVE;                  
  m_port_agent_1_config.checks_enable   = 1;                           
  m_port_agent_1_config.coverage_enable = 1;                           

  m_out_monitor_config                  = new("m_out_monitor_config"); 
  m_out_monitor_config.is_active        = UVM_PASSIVE;                 
  m_out_monitor_config.checks_enable    = 1;                           
  m_out_monitor_config.coverage_enable  = 1;                           

  // You can insert code here by setting top_env_config_append_to_new in file common.tpl

endfunction : new


// You can insert code here by setting top_env_config_inc_after_class in file common.tpl

`endif // ROUTER_CONFIG_SV

