// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: port_agent_driver.sv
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
// Description: Driver for port_agent
//=============================================================================

`ifndef PORT_AGENT_DRIVER_SV
`define PORT_AGENT_DRIVER_SV

// You can insert code here by setting driver_inc_before_class in file port_agent.tpl

class port_agent_driver extends uvm_driver #(port_trans);

  `uvm_component_utils(port_agent_driver)

  virtual port_agent_if vif;

  port_agent_config     m_config;

  extern function new(string name, uvm_component parent);

  // You can insert code here by setting driver_inc_inside_class in file port_agent.tpl

endclass : port_agent_driver 


function port_agent_driver::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


// You can insert code here by setting driver_inc_after_class in file port_agent.tpl

`endif // PORT_AGENT_DRIVER_SV

