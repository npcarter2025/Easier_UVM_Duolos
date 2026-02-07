// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_seq_item.sv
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
// Description: Sequence item for myagent_sequencer
//=============================================================================

`ifndef MYAGENT_SEQ_ITEM_SV
`define MYAGENT_SEQ_ITEM_SV

// Start of inlined include file project/tb/include/mytrans_inc_before_class.sv
// End of inlined include file

class mytrans extends uvm_sequence_item; 

  `uvm_object_utils(mytrans)

  // To include variables in copy, compare, print, record, pack, unpack, and compare2string, define them using trans_var in file myagent.tpl
  // To exclude variables from compare, pack, and unpack methods, define them using trans_meta in file myagent.tpl

  // Transaction variables
  rand byte data;
  typedef enum {up, down} dir_t;
  rand dir_t dir;

  // Transaction metadata
  time timestamp;
  dir_t mode;

  extern function new(string name = "");

  // You can remove do_copy/compare/print/record and convert2string method by setting trans_generate_methods_inside_class = no in file myagent.tpl
  extern function void do_copy(uvm_object rhs);
  extern function bit  do_compare(uvm_object rhs, uvm_comparer comparer);
  extern function void do_print(uvm_printer printer);
  extern function void do_record(uvm_recorder recorder);
  extern function void do_pack(uvm_packer packer);
  extern function void do_unpack(uvm_packer packer);
  extern function string convert2string();

  // Start of inlined include file project/tb/include/mytrans_inc_inside_class.sv
  // End of inlined include file

endclass : mytrans 


function mytrans::new(string name = "");
  super.new(name);
endfunction : new


// You can remove do_copy/compare/print/record and convert2string method by setting trans_generate_methods_after_class = no in file myagent.tpl

function void mytrans::do_copy(uvm_object rhs);
  mytrans rhs_;
  if (!$cast(rhs_, rhs))
    `uvm_fatal(get_type_name(), "Cast of rhs object failed")
  super.do_copy(rhs);
  data      = rhs_.data;     
  dir       = rhs_.dir;      
  timestamp = rhs_.timestamp;
  mode      = rhs_.mode;     
endfunction : do_copy


function bit mytrans::do_compare(uvm_object rhs, uvm_comparer comparer);
  bit result;
  mytrans rhs_;
  if (!$cast(rhs_, rhs))
    `uvm_fatal(get_type_name(), "Cast of rhs object failed")
  result = super.do_compare(rhs, comparer);
  result &= comparer.compare_field("data", data, rhs_.data, $bits(data));
  result &= comparer.compare_field("dir", dir,   rhs_.dir,  $bits(dir));
  return result;
endfunction : do_compare


function void mytrans::do_print(uvm_printer printer);
  if (printer.knobs.sprint == 0)
    `uvm_info(get_type_name(), convert2string(), UVM_MEDIUM)
  else
    printer.m_string = convert2string();
endfunction : do_print


function void mytrans::do_record(uvm_recorder recorder);
  super.do_record(recorder);
  // Use the record macros to record the item fields:
  `uvm_record_field("data",      data)     
  `uvm_record_field("dir",       dir)      
  `uvm_record_field("timestamp", timestamp)
  `uvm_record_field("mode",      mode)     
endfunction : do_record


function void mytrans::do_pack(uvm_packer packer);
  super.do_pack(packer);
  `uvm_pack_int(data) 
  `uvm_pack_enum(dir) 
endfunction : do_pack


function void mytrans::do_unpack(uvm_packer packer);
  super.do_unpack(packer);
  `uvm_unpack_int(data)        
  `uvm_unpack_enum(dir,  dir_t)
endfunction : do_unpack


function string mytrans::convert2string();
  string s;
  $sformat(s, "%s\n", super.convert2string());
  $sformat(s, {"%s\n",
    "data      = 'h%0h  'd%0d\n",
    "dir       = %s\n",          
    "timestamp = 'h%0h  'd%0d\n",
    "mode      = %s\n"},         
    get_full_name(), data, data, dir.name, timestamp, timestamp, mode.name);
  return s;
endfunction : convert2string


// Start of inlined include file project/tb/include/mytrans_inc_after_class.sv
// End of inlined include file

`endif // MYAGENT_SEQ_ITEM_SV

