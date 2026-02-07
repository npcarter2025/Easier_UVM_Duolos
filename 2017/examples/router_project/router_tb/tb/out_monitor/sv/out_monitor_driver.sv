// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: out_monitor_driver.sv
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
// Description: Driver for out_monitor
//=============================================================================

`ifndef OUT_MONITOR_DRIVER_SV
`define OUT_MONITOR_DRIVER_SV

// You can insert code here by setting driver_inc_before_class in file out_monitor.tpl

class out_monitor_driver extends uvm_driver #(out_trans);

  `uvm_component_utils(out_monitor_driver)

  virtual out_monitor_if vif;

  out_monitor_config     m_config;

  extern function new(string name, uvm_component parent);

  // You can insert code here by setting driver_inc_inside_class in file out_monitor.tpl

endclass : out_monitor_driver 


function out_monitor_driver::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


// You can insert code here by setting driver_inc_after_class in file out_monitor.tpl

`endif // OUT_MONITOR_DRIVER_SV

