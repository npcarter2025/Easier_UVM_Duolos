// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: out_monitor_agent.sv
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
// Description: Agent for out_monitor
//=============================================================================

`ifndef OUT_MONITOR_AGENT_SV
`define OUT_MONITOR_AGENT_SV

// You can insert code here by setting agent_inc_before_class in file out_monitor.tpl

class out_monitor_agent extends uvm_agent;

  `uvm_component_utils(out_monitor_agent)

  uvm_analysis_port #(out_trans) analysis_port;

  out_monitor_config       m_config;
  out_monitor_sequencer_t  m_sequencer;
  out_monitor_driver       m_driver;
  out_monitor_monitor      m_monitor;

  local int m_is_active = -1;

  extern function new(string name, uvm_component parent);

  // You can remove build/connect_phase and get_is_active by setting agent_generate_methods_inside_class = no in file out_monitor.tpl

  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern function uvm_active_passive_enum get_is_active();

  // You can insert code here by setting agent_inc_inside_class in file out_monitor.tpl

endclass : out_monitor_agent 


function  out_monitor_agent::new(string name, uvm_component parent);
  super.new(name, parent);
  analysis_port = new("analysis_port", this);
endfunction : new


// You can remove build/connect_phase and get_is_active by setting agent_generate_methods_after_class = no in file out_monitor.tpl

function void out_monitor_agent::build_phase(uvm_phase phase);

  // You can insert code here by setting agent_prepend_to_build_phase in file out_monitor.tpl

  if (!uvm_config_db #(out_monitor_config)::get(this, "", "config", m_config))
    `uvm_error(get_type_name(), "out_monitor config not found")

  m_monitor     = out_monitor_monitor    ::type_id::create("m_monitor", this);

  if (get_is_active() == UVM_ACTIVE)
  begin
    m_driver    = out_monitor_driver     ::type_id::create("m_driver", this);
    m_sequencer = out_monitor_sequencer_t::type_id::create("m_sequencer", this);
  end

  // You can insert code here by setting agent_append_to_build_phase in file out_monitor.tpl

endfunction : build_phase


function void out_monitor_agent::connect_phase(uvm_phase phase);
  if (m_config.vif == null)
    `uvm_warning(get_type_name(), "out_monitor virtual interface is not set!")

  m_monitor.vif      = m_config.vif;
  m_monitor.m_config = m_config;
  m_monitor.analysis_port.connect(analysis_port);

  if (get_is_active() == UVM_ACTIVE)
  begin
    m_driver.seq_item_port.connect(m_sequencer.seq_item_export);
    m_driver.vif      = m_config.vif;
    m_driver.m_config = m_config;
  end

  // You can insert code here by setting agent_append_to_connect_phase in file out_monitor.tpl

endfunction : connect_phase


function uvm_active_passive_enum out_monitor_agent::get_is_active();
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


// You can insert code here by setting agent_inc_after_class in file out_monitor.tpl

`endif // OUT_MONITOR_AGENT_SV

