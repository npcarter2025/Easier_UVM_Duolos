// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: toplevel_tb.sv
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
// Description: Testbench
//=============================================================================

module toplevel_tb;

  timeunit      1ns;
  timeprecision 1ns;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  import common_pkg::*;
  import common_env_pkg::*;
  import toplevel_test_pkg::*;
  import toplevel_pkg::toplevel_config;

  // Configuration object for top-level environment
  toplevel_config top_env_config;

  // Test harness
  toplevel_th th();

  // Start of inlined include file project/tb/include/tb_inc_inside_module.sv
  // End of inlined include file

  // You can remove the initial block below by setting tb_generate_run_test = no in file common.tpl

  initial
  begin
    // You can insert code here by setting tb_prepend_to_initial in file common.tpl

    // Create and populate top-level configuration object
    top_env_config = new("top_env_config");
    if ( !top_env_config.randomize() )
      `uvm_error("toplevel_tb", "Failed to randomize top-level configuration object" )

    top_env_config.m_myagent_config.vif = th.myagent_if_0;

    uvm_config_db #(toplevel_config)::set(null, "uvm_test_top", "config", top_env_config);
    uvm_config_db #(toplevel_config)::set(null, "uvm_test_top.m_env", "config", top_env_config);

    // You can insert code here by setting tb_inc_before_run_test in file common.tpl

    run_test();
  end

endmodule

