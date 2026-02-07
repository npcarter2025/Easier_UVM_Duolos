// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: port_agent_monitor.sv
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
// Description: Monitor for port_agent
//=============================================================================

`ifndef PORT_AGENT_MONITOR_SV
`define PORT_AGENT_MONITOR_SV

// You can insert code here by setting monitor_inc_before_class in file port_agent.tpl

class port_agent_monitor extends uvm_monitor;

  `uvm_component_utils(port_agent_monitor)

  virtual port_agent_if vif;

  port_agent_config     m_config;

  uvm_analysis_port #(port_trans) analysis_port;

  extern function new(string name, uvm_component parent);

  // You can insert code here by setting monitor_inc_inside_class in file port_agent.tpl

endclass : port_agent_monitor 


function port_agent_monitor::new(string name, uvm_component parent);
  super.new(name, parent);
  analysis_port = new("analysis_port", this);
endfunction : new


// You can insert code here by setting monitor_inc_after_class in file port_agent.tpl

`endif // PORT_AGENT_MONITOR_SV

