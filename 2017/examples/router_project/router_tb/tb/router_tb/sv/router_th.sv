// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: router_th.sv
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
// Description: Test Harness
//=============================================================================

module router_th;

  timeunit      1ns;
  timeprecision 1ns;

  import router_common_pkg::*;
  import router_common_env_pkg::*;

  // You can remove clock and reset below by setting th_generate_clock_and_reset = no in file common.tpl

  // Example clock and reset declarations
  logic clock = 0;
  logic reset;

  // Example clock generator process
  always #10 clock = ~clock;

  // Example reset generator process
  initial
  begin
    reset = 0;         // Active low reset in this example
    #75 reset = 1;
  end

  assign reg_agent_if_0.clk   = clock;
  assign port_agent_if_0.clk  = clock;
  assign port_agent_if_1.clk  = clock;
  assign out_monitor_if_0.clk = clock;

  // You can insert code here by setting th_inc_inside_module in file common.tpl

  // Pin-level interfaces connected to DUT
  // You can remove interface instances by setting generate_interface_instance = no in the interface template file

  reg_agent_if    reg_agent_if_0 ();  
  port_agent_if   port_agent_if_0 (); 
  port_agent_if   port_agent_if_1 (); 
  out_monitor_if  out_monitor_if_0 ();

  dual_port_router dut_inst (
    .clk        (clock),
    .rst_n      (reset),
    
    // Register interface
    .reg_addr   (reg_agent_if_0.addr),
    .reg_wdata  (reg_agent_if_0.wdata),
    .reg_en     (reg_agent_if_0.en),
    .reg_we     (reg_agent_if_0.we),
    .reg_rdata  (reg_agent_if_0.rdata),
    
    // Port A
    .data_a     (port_agent_if_0.data),
    .addr_a     (port_agent_if_0.addr),
    .valid_a    (port_agent_if_0.valid),
    .ready_a    (port_agent_if_0.ready),
    
    // Port B
    .data_b     (port_agent_if_1.data),
    .addr_b     (port_agent_if_1.addr),
    .valid_b    (port_agent_if_1.valid),
    .ready_b    (port_agent_if_1.ready),
    
    // Outputs
    .data_out   (out_monitor_if_0.data_out),
    .valid_out  (out_monitor_if_0.valid_out)
  );

endmodule

