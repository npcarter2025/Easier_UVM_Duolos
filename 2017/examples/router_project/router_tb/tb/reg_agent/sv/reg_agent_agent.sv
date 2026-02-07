// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: reg_agent_agent.sv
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
// Description: Agent for reg_agent
//=============================================================================

`ifndef REG_AGENT_AGENT_SV
`define REG_AGENT_AGENT_SV

// You can insert code here by setting agent_inc_before_class in file reg_agent.tpl

class reg_agent_agent extends uvm_agent;

  `uvm_component_utils(reg_agent_agent)

  uvm_analysis_port #(reg_trans) analysis_port;

  reg_agent_config       m_config;
  reg_agent_sequencer_t  m_sequencer;
  reg_agent_driver       m_driver;
  reg_agent_monitor      m_monitor;

  local int m_is_active = -1;

  extern function new(string name, uvm_component parent);

  // You can remove build/connect_phase and get_is_active by setting agent_generate_methods_inside_class = no in file reg_agent.tpl

  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern function uvm_active_passive_enum get_is_active();

  // You can insert code here by setting agent_inc_inside_class in file reg_agent.tpl

endclass : reg_agent_agent 


function  reg_agent_agent::new(string name, uvm_component parent);
  super.new(name, parent);
  analysis_port = new("analysis_port", this);
endfunction : new


// You can remove build/connect_phase and get_is_active by setting agent_generate_methods_after_class = no in file reg_agent.tpl

function void reg_agent_agent::build_phase(uvm_phase phase);

  // You can insert code here by setting agent_prepend_to_build_phase in file reg_agent.tpl

  if (!uvm_config_db #(reg_agent_config)::get(this, "", "config", m_config))
    `uvm_error(get_type_name(), "reg_agent config not found")

  m_monitor     = reg_agent_monitor    ::type_id::create("m_monitor", this);

  if (get_is_active() == UVM_ACTIVE)
  begin
    m_driver    = reg_agent_driver     ::type_id::create("m_driver", this);
    m_sequencer = reg_agent_sequencer_t::type_id::create("m_sequencer", this);
  end

  // You can insert code here by setting agent_append_to_build_phase in file reg_agent.tpl

endfunction : build_phase


function void reg_agent_agent::connect_phase(uvm_phase phase);
  if (m_config.vif == null)
    `uvm_warning(get_type_name(), "reg_agent virtual interface is not set!")

  m_monitor.vif      = m_config.vif;
  m_monitor.m_config = m_config;
  m_monitor.analysis_port.connect(analysis_port);

  if (get_is_active() == UVM_ACTIVE)
  begin
    m_driver.seq_item_port.connect(m_sequencer.seq_item_export);
    m_driver.vif      = m_config.vif;
    m_driver.m_config = m_config;
  end

  // You can insert code here by setting agent_append_to_connect_phase in file reg_agent.tpl

endfunction : connect_phase


function uvm_active_passive_enum reg_agent_agent::get_is_active();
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


// You can insert code here by setting agent_inc_after_class in file reg_agent.tpl

`endif // REG_AGENT_AGENT_SV

