// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: toplevel_test.sv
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
// Description: Test class for toplevel (included in package toplevel_test_pkg)
//=============================================================================

`ifndef TOPLEVEL_TEST_SV
`define TOPLEVEL_TEST_SV

// Start of inlined include file project/tb/include/test_inc_before_class.sv
// End of inlined include file

class toplevel_test extends uvm_test;

  `uvm_component_utils(toplevel_test)

  toplevel_env m_env;

  extern function new(string name, uvm_component parent);

  // You can remove build_phase method by setting test_generate_methods_inside_class = no in file common.tpl

  extern function void build_phase(uvm_phase phase);

  // Start of inlined include file project/tb/include/test_inc_inside_class.sv
  // End of inlined include file

endclass : toplevel_test


function toplevel_test::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


// You can remove build_phase method by setting test_generate_methods_after_class = no in file common.tpl

function void toplevel_test::build_phase(uvm_phase phase);

  // Start of inlined include file project/tb/include/test_prepend_to_build_phase.sv
  // End of inlined include file

  // You could modify any test-specific configuration object variables here

  // Include reg coverage from the register model
  uvm_reg::include_coverage("*", UVM_CVR_ALL);


  m_env = toplevel_env::type_id::create("m_env", this);

  // Start of inlined include file project/tb/include/test_append_to_build_phase.sv
  // End of inlined include file

endfunction : build_phase


// Start of inlined include file project/tb/include/test_inc_after_class.sv
// End of inlined include file

`endif // TOPLEVEL_TEST_SV

