// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: port_agent_coverage.sv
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
// Description: Coverage for agent port_agent
//=============================================================================

`ifndef PORT_AGENT_COVERAGE_SV
`define PORT_AGENT_COVERAGE_SV

// You can insert code here by setting agent_cover_inc_before_class in file port_agent.tpl

class port_agent_coverage extends uvm_subscriber #(port_trans);

  `uvm_component_utils(port_agent_coverage)

  port_agent_config m_config;    
  bit               m_is_covered;
  port_trans        m_item;
     
  // You can replace covergroup m_cov by setting agent_cover_inc in file port_agent.tpl
  // or remove covergroup m_cov by setting agent_cover_generate_methods_inside_class = no in file port_agent.tpl

  covergroup m_cov;
    option.per_instance = 1;
    // You may insert additional coverpoints here ...

    cp_data: coverpoint m_item.data;
    //  Add bins here if required

    cp_addr: coverpoint m_item.addr;
    //  Add bins here if required

  endgroup

  // You can remove new, write, and report_phase by setting agent_cover_generate_methods_inside_class = no in file port_agent.tpl

  extern function new(string name, uvm_component parent);
  extern function void write(input port_trans t);
  extern function void build_phase(uvm_phase phase);
  extern function void report_phase(uvm_phase phase);

  // You can insert code here by setting agent_cover_inc_inside_class in file port_agent.tpl

endclass : port_agent_coverage 


// You can remove new, write, and report_phase by setting agent_cover_generate_methods_after_class = no in file port_agent.tpl

function port_agent_coverage::new(string name, uvm_component parent);
  super.new(name, parent);
  m_is_covered = 0;
  m_cov = new();
endfunction : new


function void port_agent_coverage::write(input port_trans t);
  if (m_config.coverage_enable)
  begin
    m_item = t;
    m_cov.sample();
    // Check coverage - could use m_cov.option.goal instead of 100 if your simulator supports it
    if (m_cov.get_inst_coverage() >= 100) m_is_covered = 1;
  end
endfunction : write


function void port_agent_coverage::build_phase(uvm_phase phase);
  if (!uvm_config_db #(port_agent_config)::get(this, "", "config", m_config))
    `uvm_error(get_type_name(), "port_agent config not found")
endfunction : build_phase


function void port_agent_coverage::report_phase(uvm_phase phase);
  if (m_config.coverage_enable)
    `uvm_info(get_type_name(), $sformatf("Coverage score = %3.1f%%", m_cov.get_inst_coverage()), UVM_MEDIUM)
  else
    `uvm_info(get_type_name(), "Coverage disabled for this agent", UVM_MEDIUM)
endfunction : report_phase


// You can insert code here by setting agent_cover_inc_after_class in file port_agent.tpl

`endif // PORT_AGENT_COVERAGE_SV

