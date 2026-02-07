// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: port_agent_seq_item.sv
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
// Description: Sequence item for port_agent_sequencer
//=============================================================================

`ifndef PORT_AGENT_SEQ_ITEM_SV
`define PORT_AGENT_SEQ_ITEM_SV

// You can insert code here by setting trans_inc_before_class in file port_agent.tpl

class port_trans extends uvm_sequence_item; 

  `uvm_object_utils(port_trans)

  // To include variables in copy, compare, print, record, pack, unpack, and compare2string, define them using trans_var in file port_agent.tpl
  // To exclude variables from compare, pack, and unpack methods, define them using trans_meta in file port_agent.tpl

  // Transaction variables
  rand bit [7:0] data;
  rand bit [1:0] addr;

  // Transaction metadata
  bit ready;
  time timestamp;

  extern function new(string name = "");

  // You can remove do_copy/compare/print/record and convert2string method by setting trans_generate_methods_inside_class = no in file port_agent.tpl
  extern function void do_copy(uvm_object rhs);
  extern function bit  do_compare(uvm_object rhs, uvm_comparer comparer);
  extern function void do_print(uvm_printer printer);
  extern function void do_record(uvm_recorder recorder);
  extern function void do_pack(uvm_packer packer);
  extern function void do_unpack(uvm_packer packer);
  extern function string convert2string();

  // You can insert code here by setting trans_inc_inside_class in file port_agent.tpl

endclass : port_trans 


function port_trans::new(string name = "");
  super.new(name);
endfunction : new


// You can remove do_copy/compare/print/record and convert2string method by setting trans_generate_methods_after_class = no in file port_agent.tpl

function void port_trans::do_copy(uvm_object rhs);
  port_trans rhs_;
  if (!$cast(rhs_, rhs))
    `uvm_fatal(get_type_name(), "Cast of rhs object failed")
  super.do_copy(rhs);
  data      = rhs_.data;     
  addr      = rhs_.addr;     
  ready     = rhs_.ready;    
  timestamp = rhs_.timestamp;
endfunction : do_copy


function bit port_trans::do_compare(uvm_object rhs, uvm_comparer comparer);
  bit result;
  port_trans rhs_;
  if (!$cast(rhs_, rhs))
    `uvm_fatal(get_type_name(), "Cast of rhs object failed")
  result = super.do_compare(rhs, comparer);
  result &= comparer.compare_field("data", data, rhs_.data, $bits(data));
  result &= comparer.compare_field("addr", addr, rhs_.addr, $bits(addr));
  return result;
endfunction : do_compare


function void port_trans::do_print(uvm_printer printer);
  if (printer.knobs.sprint == 0)
    `uvm_info(get_type_name(), convert2string(), UVM_MEDIUM)
  else
    printer.m_string = convert2string();
endfunction : do_print


function void port_trans::do_record(uvm_recorder recorder);
  super.do_record(recorder);
  // Use the record macros to record the item fields:
  `uvm_record_field("data",      data)     
  `uvm_record_field("addr",      addr)     
  `uvm_record_field("ready",     ready)    
  `uvm_record_field("timestamp", timestamp)
endfunction : do_record


function void port_trans::do_pack(uvm_packer packer);
  super.do_pack(packer);
  `uvm_pack_int(data) 
  `uvm_pack_int(addr) 
endfunction : do_pack


function void port_trans::do_unpack(uvm_packer packer);
  super.do_unpack(packer);
  `uvm_unpack_int(data) 
  `uvm_unpack_int(addr) 
endfunction : do_unpack


function string port_trans::convert2string();
  string s;
  $sformat(s, "%s\n", super.convert2string());
  $sformat(s, {"%s\n",
    "data      = 'h%0h  'd%0d\n", 
    "addr      = 'h%0h  'd%0d\n", 
    "ready     = 'h%0h  'd%0d\n", 
    "timestamp = 'h%0h  'd%0d\n"},
    get_full_name(), data, data, addr, addr, ready, ready, timestamp, timestamp);
  return s;
endfunction : convert2string


// You can insert code here by setting trans_inc_after_class in file port_agent.tpl

`endif // PORT_AGENT_SEQ_ITEM_SV

