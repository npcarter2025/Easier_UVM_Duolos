// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_env_seq_lib.sv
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
// Description: Sequence for myagent env

//=============================================================================

`ifndef MYAGENT_ENV_SEQ_LIB_SV
`define MYAGENT_ENV_SEQ_LIB_SV

class myagent_env_default_seq extends uvm_sequence #(mytrans);

  `uvm_object_utils(myagent_env_default_seq)

  bus_reg_block       regmodel;
  myagent_config      m_config;

  uvm_status_e        status;  // Returning access status
  rand uvm_reg_data_t data;    // For passing data

  extern function new(string name = "");
  extern task body();

`ifndef UVM_POST_VERSION_1_1
  // Functions to support UVM 1.2 objection API in UVM 1.1
  extern function uvm_phase get_starting_phase();
  extern function void set_starting_phase(uvm_phase phase);
`endif

endclass : myagent_env_default_seq


function myagent_env_default_seq::new(string name = "");
  super.new(name);
endfunction : new


task myagent_env_default_seq::body();
  `uvm_info(get_type_name(), "Default sequence starting", UVM_HIGH)

  begin
    uvm_reg      data_regs[$];
    regmodel.get_registers(data_regs);
    data_regs.shuffle();
    foreach(data_regs[i])
    begin
      // Randomize register content and then update
      if ( !data_regs[i].randomize() )
        `uvm_error(get_type_name(), $sformatf("Failed to randomize data_regs[%0d]", i))
      data_regs[i].update(status, .path(UVM_FRONTDOOR), .parent(this));
    end
  end

  `uvm_info(get_type_name(), "Default sequence completed", UVM_HIGH)
endtask : body


`ifndef UVM_POST_VERSION_1_1
function uvm_phase myagent_env_default_seq::get_starting_phase();
  return starting_phase;
endfunction: get_starting_phase


function void myagent_env_default_seq::set_starting_phase(uvm_phase phase);
  starting_phase = phase;
endfunction: set_starting_phase
`endif


// Start of inlined include file project/tb/include/myagent_env_seq_inc.sv
// End of inlined include file

`endif // MYAGENT_ENV_SEQ_LIB_SV

