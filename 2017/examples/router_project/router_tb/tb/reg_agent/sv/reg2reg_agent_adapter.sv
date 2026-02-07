// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: reg_agent_adapter.sv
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
// Description: Environment for reg2 reg_agent_adapter.sv

//=============================================================================

`ifndef REG2REG_AGENT_ADAPTER_SV
`define REG2REG_AGENT_ADAPTER_SV

// You can insert code here by setting adapter_inc_before_class in file reg_agent.tpl

class reg2reg_agent_adapter extends uvm_reg_adapter;

  `uvm_object_utils(reg2reg_agent_adapter)

  extern function new(string name = "");

  // You can remove reg2bus and bus2reg by setting adapter_generate_methods_inside_class = no in file reg_agent.tpl

  extern function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
  extern function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);

  // You can insert code here by setting adapter_inc_inside_class in file reg_agent.tpl

endclass : reg2reg_agent_adapter 


function reg2reg_agent_adapter::new(string name = "");
   super.new(name);
endfunction : new


// You can remove reg2bus and bus2reg by setting adapter_generate_methods_after_class = no in file reg_agent.tpl

function uvm_sequence_item reg2reg_agent_adapter::reg2bus(const ref uvm_reg_bus_op rw);
  reg_trans reg_agent = reg_trans::type_id::create("reg_agent");
  reg_agent.we    = (rw.kind == UVM_READ) ? 0 : 1;
  reg_agent.addr  = rw.addr;                      
  reg_agent.wdata = rw.data;                      
  `uvm_info(get_type_name(), $sformatf("reg2bus rw::kind: %s, addr: %d, data: %h, status: %s", rw.kind, rw.addr, rw.data, rw.status), UVM_HIGH)
  return reg_agent;
endfunction : reg2bus


function void reg2reg_agent_adapter::bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
  reg_trans reg_agent;
  if (!$cast(reg_agent, bus_item))
    `uvm_fatal(get_type_name(),"Provided bus_item is not of the correct type")
  rw.kind   = reg_agent.we ? UVM_WRITE : UVM_READ;
  rw.addr   = reg_agent.addr;
  rw.data   = reg_agent.wdata;
  rw.status = UVM_IS_OK;
  `uvm_info(get_type_name(), $sformatf("bus2reg rw::kind: %s, addr: %d, data: %h, status: %s", rw.kind, rw.addr, rw.data, rw.status), UVM_HIGH)
endfunction : bus2reg


// You can insert code here by setting adapter_inc_after_class in file reg_agent.tpl


`endif // REG2REG_AGENT_ADAPTER_SV

