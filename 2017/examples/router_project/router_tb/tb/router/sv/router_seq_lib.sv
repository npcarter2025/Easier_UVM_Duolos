// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: router_seq_lib.sv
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
// Description: Sequence for router
//=============================================================================

`ifndef ROUTER_SEQ_LIB_SV
`define ROUTER_SEQ_LIB_SV

class router_default_seq extends uvm_sequence #(uvm_sequence_item);

  `uvm_object_utils(router_default_seq)

  router_reg_block           regmodel;            
  router_config              m_config;
           
  reg_agent_env              m_reg_agent_env;     
  port_agent_agent           m_port_agent_0_agent;
  port_agent_agent           m_port_agent_1_agent;
  out_monitor_agent          m_out_monitor_agent; 
  reg_agent_env_default_seq  m_reg_agent_env_seq; 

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

endclass : router_default_seq


function router_default_seq::new(string name = "");
  super.new(name);
endfunction : new


task router_default_seq::body();
  `uvm_info(get_type_name(), "Default sequence starting", UVM_HIGH)

  m_reg_agent_env_seq          = reg_agent_env_default_seq                  ::type_id::create("m_reg_agent_env_seq");
  m_reg_agent_env_seq.set_item_context(this, m_reg_agent_env.m_reg_agent_agent.m_sequencer);
  m_reg_agent_env_seq.set_starting_phase( get_starting_phase() );
  m_reg_agent_env_seq.regmodel = regmodel;                                  
  m_reg_agent_env_seq.m_config = m_reg_agent_env.m_reg_agent_agent.m_config;


  repeat (m_seq_count)
  begin
    if ( !m_reg_agent_env_seq.randomize() )
      `uvm_error(get_type_name(), "Failed to randomize sequence")
    fork
      m_reg_agent_env_seq.start(null, this);
      if (m_port_agent_0_agent.m_config.is_active == UVM_ACTIVE)
      begin
        port_agent_default_seq seq;
        seq = port_agent_default_seq::type_id::create("seq");
        seq.set_item_context(this, m_port_agent_0_agent.m_sequencer);
        if ( !seq.randomize() )
          `uvm_error(get_type_name(), "Failed to randomize sequence")
        seq.m_config = m_port_agent_0_agent.m_config;
        seq.set_starting_phase( get_starting_phase() );
        seq.start(m_port_agent_0_agent.m_sequencer, this);
      end
      if (m_port_agent_1_agent.m_config.is_active == UVM_ACTIVE)
      begin
        port_agent_default_seq seq;
        seq = port_agent_default_seq::type_id::create("seq");
        seq.set_item_context(this, m_port_agent_1_agent.m_sequencer);
        if ( !seq.randomize() )
          `uvm_error(get_type_name(), "Failed to randomize sequence")
        seq.m_config = m_port_agent_1_agent.m_config;
        seq.set_starting_phase( get_starting_phase() );
        seq.start(m_port_agent_1_agent.m_sequencer, this);
      end
      if (m_out_monitor_agent.m_config.is_active == UVM_ACTIVE)
      begin
        out_monitor_default_seq seq;
        seq = out_monitor_default_seq::type_id::create("seq");
        seq.set_item_context(this, m_out_monitor_agent.m_sequencer);
        if ( !seq.randomize() )
          `uvm_error(get_type_name(), "Failed to randomize sequence")
        seq.m_config = m_out_monitor_agent.m_config;
        seq.set_starting_phase( get_starting_phase() );
        seq.start(m_out_monitor_agent.m_sequencer, this);
      end
    join
  end

  `uvm_info(get_type_name(), "Default sequence completed", UVM_HIGH)
endtask : body


task router_default_seq::pre_start();
  uvm_phase phase = get_starting_phase();
  if (phase != null)
    phase.raise_objection(this);
endtask: pre_start


task router_default_seq::post_start();
  uvm_phase phase = get_starting_phase();
  if (phase != null) 
    phase.drop_objection(this);
endtask: post_start


`ifndef UVM_POST_VERSION_1_1
function uvm_phase router_default_seq::get_starting_phase();
  return starting_phase;
endfunction: get_starting_phase


function void router_default_seq::set_starting_phase(uvm_phase phase);
  starting_phase = phase;
endfunction: set_starting_phase
`endif


// You can insert code here by setting top_seq_inc in file common.tpl

`endif // ROUTER_SEQ_LIB_SV

