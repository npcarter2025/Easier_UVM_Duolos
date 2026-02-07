// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: router_tb.sv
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
// Description: Testbench
//=============================================================================

module router_tb;

  timeunit      1ns;
  timeprecision 1ns;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  import router_common_pkg::*;
  import router_common_env_pkg::*;
  import router_test_pkg::*;
  import router_pkg::router_config;

  // Configuration object for top-level environment
  router_config top_env_config;

  // Test harness
  router_th th();

  // You can insert code here by setting tb_inc_inside_module in file common.tpl

  // You can remove the initial block below by setting tb_generate_run_test = no in file common.tpl

  initial
  begin
    // You can insert code here by setting tb_prepend_to_initial in file common.tpl

    // Create and populate top-level configuration object
    top_env_config = new("top_env_config");
    if ( !top_env_config.randomize() )
      `uvm_error("router_tb", "Failed to randomize top-level configuration object" )

    top_env_config.m_reg_agent_config.vif    = th.reg_agent_if_0;  
    top_env_config.m_port_agent_0_config.vif = th.port_agent_if_0; 
    top_env_config.m_port_agent_1_config.vif = th.port_agent_if_1; 
    top_env_config.m_out_monitor_config.vif  = th.out_monitor_if_0;

    uvm_config_db #(router_config)::set(null, "uvm_test_top", "config", top_env_config);
    uvm_config_db #(router_config)::set(null, "uvm_test_top.m_env", "config", top_env_config);

    // You can insert code here by setting tb_inc_before_run_test in file common.tpl

    run_test();
  end

endmodule

