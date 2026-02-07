// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_coverage.sv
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
// Description: Coverage for agent myagent
//=============================================================================

`ifndef MYAGENT_COVERAGE_SV
`define MYAGENT_COVERAGE_SV

// Start of inlined include file project/tb/include/myagent_cover_inc_before_class.sv
// End of inlined include file

class myagent_coverage extends uvm_subscriber #(mytrans);

  `uvm_component_utils(myagent_coverage)

  myagent_config m_config;    
  bit            m_is_covered;
  mytrans        m_item;
     
  // Start of inlined include file project/tb/include/myagent_cover_inc.sv
  covergroup m_cov;
    option.per_instance = 1;
    cp_data: coverpoint m_item.data;
  endgroup
  // End of inlined include file

  // You can remove new, write, and report_phase by setting agent_cover_generate_methods_inside_class = no in file myagent.tpl

  extern function new(string name, uvm_component parent);
  extern function void write(input mytrans t);
  extern function void build_phase(uvm_phase phase);
  extern function void report_phase(uvm_phase phase);

  // Start of inlined include file project/tb/include/myagent_cover_inc_inside_class.sv
  // End of inlined include file

endclass : myagent_coverage 


// You can remove new, write, and report_phase by setting agent_cover_generate_methods_after_class = no in file myagent.tpl

function myagent_coverage::new(string name, uvm_component parent);
  super.new(name, parent);
  m_is_covered = 0;
  m_cov = new();
endfunction : new


function void myagent_coverage::write(input mytrans t);
  if (m_config.coverage_enable)
  begin
    m_item = t;
    m_cov.sample();
    // Check coverage - could use m_cov.option.goal instead of 100 if your simulator supports it
    if (m_cov.get_inst_coverage() >= 100) m_is_covered = 1;
  end
endfunction : write


function void myagent_coverage::build_phase(uvm_phase phase);
  if (!uvm_config_db #(myagent_config)::get(this, "", "config", m_config))
    `uvm_error(get_type_name(), "myagent config not found")
endfunction : build_phase


function void myagent_coverage::report_phase(uvm_phase phase);
  if (m_config.coverage_enable)
    `uvm_info(get_type_name(), $sformatf("Coverage score = %3.1f%%", m_cov.get_inst_coverage()), UVM_MEDIUM)
  else
    `uvm_info(get_type_name(), "Coverage disabled for this agent", UVM_MEDIUM)
endfunction : report_phase


// Start of inlined include file project/tb/include/myagent_cover_inc_after_class.sv
// End of inlined include file

`endif // MYAGENT_COVERAGE_SV

