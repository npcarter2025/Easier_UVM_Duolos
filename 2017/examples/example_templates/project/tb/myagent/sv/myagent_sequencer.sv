// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_sequencer.sv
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
// Description: Sequencer for myagent
//=============================================================================

`ifndef MYAGENT_SEQUENCER_SV
`define MYAGENT_SEQUENCER_SV

// Start of inlined include file project/tb/include/myagent_sequencer_inc_before_class.sv
// End of inlined include file

class myagent_sequencer extends uvm_sequencer #(mytrans);

  `uvm_component_utils(myagent_sequencer)

  extern function new(string name, uvm_component parent);

  // Start of inlined include file project/tb/include/myagent_sequencer_inc_inside_class.sv
  // End of inlined include file

endclass : myagent_sequencer 


function myagent_sequencer::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


// Start of inlined include file project/tb/include/myagent_sequencer_inc_after_class.sv
// End of inlined include file


typedef myagent_sequencer myagent_sequencer_t;


`endif // MYAGENT_SEQUENCER_SV

