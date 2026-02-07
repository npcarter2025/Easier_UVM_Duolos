// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: port_agent_agent.sv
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
// Description: Agent for port_agent
//=============================================================================

`ifndef PORT_AGENT_AGENT_SV
`define PORT_AGENT_AGENT_SV

// You can insert code here by setting agent_inc_before_class in file port_agent.tpl

class port_agent_agent extends uvm_agent;

  `uvm_component_utils(port_agent_agent)

  uvm_analysis_port #(port_trans) analysis_port;

  port_agent_config       m_config;
  port_agent_sequencer_t  m_sequencer;
  port_agent_driver       m_driver;
  port_agent_monitor      m_monitor;

  local int m_is_active = -1;

  extern function new(string name, uvm_component parent);

  // You can remove build/connect_phase and get_is_active by setting agent_generate_methods_inside_class = no in file port_agent.tpl

  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern function uvm_active_passive_enum get_is_active();

  // You can insert code here by setting agent_inc_inside_class in file port_agent.tpl

endclass : port_agent_agent 


function  port_agent_agent::new(string name, uvm_component parent);
  super.new(name, parent);
  analysis_port = new("analysis_port", this);
endfunction : new


// You can remove build/connect_phase and get_is_active by setting agent_generate_methods_after_class = no in file port_agent.tpl

function void port_agent_agent::build_phase(uvm_phase phase);

  // You can insert code here by setting agent_prepend_to_build_phase in file port_agent.tpl

  if (!uvm_config_db #(port_agent_config)::get(this, "", "config", m_config))
    `uvm_error(get_type_name(), "port_agent config not found")

  m_monitor     = port_agent_monitor    ::type_id::create("m_monitor", this);

  if (get_is_active() == UVM_ACTIVE)
  begin
    m_driver    = port_agent_driver     ::type_id::create("m_driver", this);
    m_sequencer = port_agent_sequencer_t::type_id::create("m_sequencer", this);
  end

  // You can insert code here by setting agent_append_to_build_phase in file port_agent.tpl

endfunction : build_phase


function void port_agent_agent::connect_phase(uvm_phase phase);
  if (m_config.vif == null)
    `uvm_warning(get_type_name(), "port_agent virtual interface is not set!")

  m_monitor.vif      = m_config.vif;
  m_monitor.m_config = m_config;
  m_monitor.analysis_port.connect(analysis_port);

  if (get_is_active() == UVM_ACTIVE)
  begin
    m_driver.seq_item_port.connect(m_sequencer.seq_item_export);
    m_driver.vif      = m_config.vif;
    m_driver.m_config = m_config;
  end

  // You can insert code here by setting agent_append_to_connect_phase in file port_agent.tpl

endfunction : connect_phase


function uvm_active_passive_enum port_agent_agent::get_is_active();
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


// You can insert code here by setting agent_inc_after_class in file port_agent.tpl

`endif // PORT_AGENT_AGENT_SV

