// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: toplevel_seq_lib.sv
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
// Description: Sequence for toplevel
//=============================================================================

`ifndef TOPLEVEL_SEQ_LIB_SV
`define TOPLEVEL_SEQ_LIB_SV

class toplevel_default_seq extends uvm_sequence #(uvm_sequence_item);

  `uvm_object_utils(toplevel_default_seq)

  top_reg_block            regmodel;         
  toplevel_config          m_config;
        
  myagent_env              m_myagent_env;    
  myagent_env_default_seq  m_myagent_env_seq;

  // Number of times to repeat child sequences
  int m_seq_count = 1;


  // Example built-in register sequences
  //uvm_reg_hw_reset_seq  m_reset_seq;
  //uvm_reg_bit_bash_seq  m_bit_bash_seq;

  extern function new(string name = "");
  extern task body();
  extern task pre_start();
  extern task post_start();

`ifndef UVM_POST_VERSION_1_1
  // Functions to support UVM 1.2 objection API in UVM 1.1
  extern function uvm_phase get_starting_phase();
  extern function void set_starting_phase(uvm_phase phase);
`endif

endclass : toplevel_default_seq


function toplevel_default_seq::new(string name = "");
  super.new(name);
endfunction : new


task toplevel_default_seq::body();
  `uvm_info(get_type_name(), "Default sequence starting", UVM_HIGH)

  m_myagent_env_seq          = myagent_env_default_seq                ::type_id::create("m_myagent_env_seq");
  m_myagent_env_seq.set_item_context(this, m_myagent_env.m_myagent_agent.m_sequencer);
  m_myagent_env_seq.set_starting_phase( get_starting_phase() );
  m_myagent_env_seq.regmodel = regmodel.myagent;                      
  m_myagent_env_seq.m_config = m_myagent_env.m_myagent_agent.m_config;


  repeat (m_seq_count)
  begin
    if ( !m_myagent_env_seq.randomize() )
      `uvm_error(get_type_name(), "Failed to randomize sequence")
    fork
      m_myagent_env_seq.start(null, this);
    join
  end

  `uvm_info(get_type_name(), "Default sequence completed", UVM_HIGH)
endtask : body


task toplevel_default_seq::pre_start();
  uvm_phase phase = get_starting_phase();
  if (phase != null)
    phase.raise_objection(this);
endtask: pre_start


task toplevel_default_seq::post_start();
  uvm_phase phase = get_starting_phase();
  if (phase != null) 
    phase.drop_objection(this);
endtask: post_start


`ifndef UVM_POST_VERSION_1_1
function uvm_phase toplevel_default_seq::get_starting_phase();
  return starting_phase;
endfunction: get_starting_phase


function void toplevel_default_seq::set_starting_phase(uvm_phase phase);
  starting_phase = phase;
endfunction: set_starting_phase
`endif


// Start of inlined include file project/tb/include/top_seq_inc.sv
// End of inlined include file

`endif // TOPLEVEL_SEQ_LIB_SV

