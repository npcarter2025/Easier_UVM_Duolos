// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_adapter.sv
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
// Description: Environment for reg2 myagent_adapter.sv

//=============================================================================

`ifndef REG2MYAGENT_ADAPTER_SV
`define REG2MYAGENT_ADAPTER_SV

// Start of inlined include file project/tb/include/myagent_adapter/inc_before_class.sv
// End of inlined include file

class reg2myagent_adapter extends uvm_reg_adapter;

  `uvm_object_utils(reg2myagent_adapter)

  extern function new(string name = "");

  // You can remove reg2bus and bus2reg by setting adapter_generate_methods_inside_class = no in file myagent.tpl

  extern function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
  extern function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);

  // Start of inlined include file project/tb/include/myagent_adapter/inc_inside_class.sv
  // End of inlined include file

endclass : reg2myagent_adapter 


function reg2myagent_adapter::new(string name = "");
   super.new(name);
endfunction : new


// You can remove reg2bus and bus2reg by setting adapter_generate_methods_after_class = no in file myagent.tpl

function uvm_sequence_item reg2myagent_adapter::reg2bus(const ref uvm_reg_bus_op rw);
  mytrans myagent = mytrans::type_id::create("myagent");
  myagent.data = (rw.kind == UVM_READ) ? 0 : 1;
  myagent.data = rw.addr;                      
  myagent.data = rw.data;                      
  `uvm_info(get_type_name(), $sformatf("reg2bus rw::kind: %s, addr: %d, data: %h, status: %s", rw.kind, rw.addr, rw.data, rw.status), UVM_HIGH)
  return myagent;
endfunction : reg2bus


function void reg2myagent_adapter::bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
  mytrans myagent;
  if (!$cast(myagent, bus_item))
    `uvm_fatal(get_type_name(),"Provided bus_item is not of the correct type")
  rw.kind   = myagent.data ? UVM_WRITE : UVM_READ;
  rw.addr   = myagent.data;
  rw.data   = myagent.data;
  rw.status = UVM_IS_OK;
  `uvm_info(get_type_name(), $sformatf("bus2reg rw::kind: %s, addr: %d, data: %h, status: %s", rw.kind, rw.addr, rw.data, rw.status), UVM_HIGH)
endfunction : bus2reg


// Start of inlined include file project/tb/include/myagent_adapter/inc_after_class.sv
// End of inlined include file


`endif // REG2MYAGENT_ADAPTER_SV

