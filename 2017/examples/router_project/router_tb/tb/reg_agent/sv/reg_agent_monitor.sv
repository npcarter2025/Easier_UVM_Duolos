// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: reg_agent_monitor.sv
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
// Description: Monitor for reg_agent
//=============================================================================

`ifndef REG_AGENT_MONITOR_SV
`define REG_AGENT_MONITOR_SV

// You can insert code here by setting monitor_inc_before_class in file reg_agent.tpl

class reg_agent_monitor extends uvm_monitor;

  `uvm_component_utils(reg_agent_monitor)

  virtual reg_agent_if vif;

  reg_agent_config     m_config;

  uvm_analysis_port #(reg_trans) analysis_port;

  extern function new(string name, uvm_component parent);

  // You can insert code here by setting monitor_inc_inside_class in file reg_agent.tpl

endclass : reg_agent_monitor 


function reg_agent_monitor::new(string name, uvm_component parent);
  super.new(name, parent);
  analysis_port = new("analysis_port", this);
endfunction : new


// You can insert code here by setting monitor_inc_after_class in file reg_agent.tpl

`endif // REG_AGENT_MONITOR_SV

