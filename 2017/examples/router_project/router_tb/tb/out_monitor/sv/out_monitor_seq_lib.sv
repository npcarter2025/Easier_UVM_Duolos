// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: out_monitor_seq_lib.sv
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
// Description: Sequence for agent out_monitor
//=============================================================================

`ifndef OUT_MONITOR_SEQ_LIB_SV
`define OUT_MONITOR_SEQ_LIB_SV

class out_monitor_default_seq extends uvm_sequence #(out_trans);

  `uvm_object_utils(out_monitor_default_seq)

  out_monitor_config  m_config;

  extern function new(string name = "");
  extern task body();

`ifndef UVM_POST_VERSION_1_1
  // Functions to support UVM 1.2 objection API in UVM 1.1
  extern function uvm_phase get_starting_phase();
  extern function void set_starting_phase(uvm_phase phase);
`endif

endclass : out_monitor_default_seq


function out_monitor_default_seq::new(string name = "");
  super.new(name);
endfunction : new


task out_monitor_default_seq::body();
  `uvm_info(get_type_name(), "Default sequence starting", UVM_HIGH)

  req = out_trans::type_id::create("req");
  start_item(req); 
  if ( !req.randomize() )
    `uvm_error(get_type_name(), "Failed to randomize transaction")
  finish_item(req); 

  `uvm_info(get_type_name(), "Default sequence completed", UVM_HIGH)
endtask : body


`ifndef UVM_POST_VERSION_1_1
function uvm_phase out_monitor_default_seq::get_starting_phase();
  return starting_phase;
endfunction: get_starting_phase


function void out_monitor_default_seq::set_starting_phase(uvm_phase phase);
  starting_phase = phase;
endfunction: set_starting_phase
`endif


// You can insert code here by setting agent_seq_inc in file out_monitor.tpl

`endif // OUT_MONITOR_SEQ_LIB_SV

