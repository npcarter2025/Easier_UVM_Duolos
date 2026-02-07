// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_agent.sv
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
// Description: Agent for myagent
//=============================================================================

`ifndef MYAGENT_AGENT_SV
`define MYAGENT_AGENT_SV

// Start of inlined include file project/tb/include/myagent_inc_before_class.sv
// End of inlined include file

class myagent_agent extends uvm_agent;

  `uvm_component_utils(myagent_agent)

  uvm_analysis_port #(mytrans) analysis_port;

  myagent_config       m_config;
  myagent_sequencer_t  m_sequencer;
  myagent_driver       m_driver;
  myagent_monitor      m_monitor;

  local int m_is_active = -1;

  extern function new(string name, uvm_component parent);

  // You can remove build/connect_phase and get_is_active by setting agent_generate_methods_inside_class = no in file myagent.tpl

  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern function uvm_active_passive_enum get_is_active();

  // Start of inlined include file project/tb/include/myagent_inc_inside_class.sv
  // End of inlined include file

endclass : myagent_agent 


function  myagent_agent::new(string name, uvm_component parent);
  super.new(name, parent);
  analysis_port = new("analysis_port", this);
endfunction : new


// You can remove build/connect_phase and get_is_active by setting agent_generate_methods_after_class = no in file myagent.tpl

function void myagent_agent::build_phase(uvm_phase phase);

  // Start of inlined include file project/tb/include/myagent_prepend_to_build_phase.sv
  // End of inlined include file

  if (!uvm_config_db #(myagent_config)::get(this, "", "config", m_config))
    `uvm_error(get_type_name(), "myagent config not found")

  m_monitor     = myagent_monitor    ::type_id::create("m_monitor", this);

  if (get_is_active() == UVM_ACTIVE)
  begin
    m_driver    = myagent_driver     ::type_id::create("m_driver", this);
    m_sequencer = myagent_sequencer_t::type_id::create("m_sequencer", this);
  end

  // Start of inlined include file project/tb/include/myagent_append_to_build_phase.sv
  // End of inlined include file

endfunction : build_phase


function void myagent_agent::connect_phase(uvm_phase phase);
  if (m_config.vif == null)
    `uvm_warning(get_type_name(), "myagent virtual interface is not set!")

  m_monitor.vif      = m_config.vif;
  m_monitor.m_config = m_config;
  m_monitor.analysis_port.connect(analysis_port);

  if (get_is_active() == UVM_ACTIVE)
  begin
    m_driver.seq_item_port.connect(m_sequencer.seq_item_export);
    m_driver.vif      = m_config.vif;
    m_driver.m_config = m_config;
  end

  // Start of inlined include file project/tb/include/myagent_append_to_connect_phase.sv
  // End of inlined include file

endfunction : connect_phase


function uvm_active_passive_enum myagent_agent::get_is_active();
  if (m_is_active == -1)
  begin
    if (uvm_config_db#(uvm_bitstream_t)::get(this, "", "is_active", m_is_active))
    begin
      if (m_is_active != m_config.is_active)
        `uvm_warning(get_type_name(), "is_active field in config_db conflicts with config object")
    end
    else 
      m_is_active = m_config.is_active;
  end
  return uvm_active_passive_enum'(m_is_active);
endfunction : get_is_active


// Start of inlined include file project/tb/include/myagent_inc_after_class.sv
// End of inlined include file

`endif // MYAGENT_AGENT_SV

