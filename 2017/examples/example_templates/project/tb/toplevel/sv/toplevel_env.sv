// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: toplevel_env.sv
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
// Description: Environment for toplevel
//=============================================================================

`ifndef TOPLEVEL_ENV_SV
`define TOPLEVEL_ENV_SV

// Start of inlined include file project/tb/include/top_env_inc_before_class.sv
// End of inlined include file

class toplevel_env extends uvm_env;

  `uvm_component_utils(toplevel_env)

  extern function new(string name, uvm_component parent);


  // Child environments
  myagent_env     m_myagent_env;   

  myagent_config  m_myagent_config;

  // Register model
  top_reg_block   regmodel;        
  toplevel_config m_config;
       
  // You can remove build/connect/run_phase by setting top_env_generate_methods_inside_class = no in file common.tpl

  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern function void end_of_elaboration_phase(uvm_phase phase);
  extern task          run_phase(uvm_phase phase);

  // Start of inlined include file project/tb/include/top_env_inc_inside_class.sv
  // End of inlined include file

endclass : toplevel_env 


function toplevel_env::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


// You can remove build/connect/run_phase by setting top_env_generate_methods_after_class = no in file common.tpl

function void toplevel_env::build_phase(uvm_phase phase);
  `uvm_info(get_type_name(), "In build_phase", UVM_HIGH)

  // Start of inlined include file project/tb/include/top_env_prepend_to_build_phase.sv
  // End of inlined include file

  if (!uvm_config_db #(toplevel_config)::get(this, "", "config", m_config)) 
    `uvm_error(get_type_name(), "Unable to get toplevel_config")

  regmodel = top_reg_block::type_id::create("regmodel");
  regmodel.build();

  m_myagent_config          = m_config.m_myagent_config;
  m_myagent_config.regmodel = regmodel.myagent;         

  // You can insert code here by setting agent_copy_config_vars in file myagent.tpl

  uvm_config_db #(myagent_config)::set(this, "m_myagent_env", "config", m_myagent_config);

  m_myagent_env = myagent_env::type_id::create("m_myagent_env", this);

  // Start of inlined include file project/tb/include/top_env_append_to_build_phase.sv
  // End of inlined include file

endfunction : build_phase


function void toplevel_env::connect_phase(uvm_phase phase);
  `uvm_info(get_type_name(), "In connect_phase", UVM_HIGH)
  `uvm_info(get_type_name(), $sformatf("m_myagent_env: %p\n",m_myagent_env), UVM_HIGH)

  // Connect the register model in each agent's env
  m_myagent_env.m_myagent2reg_predictor.map     = regmodel.myagent_map;
  m_myagent_env.m_myagent2reg_predictor.adapter = m_myagent_env.m_reg2myagent;
  regmodel.myagent_map.set_sequencer(m_myagent_env.m_myagent_agent.m_sequencer, m_myagent_env.m_reg2myagent);
  regmodel.myagent_map.set_auto_predict(0);


  // Start of inlined include file project/tb/include/top_env_append_to_connect_phase.sv
  // End of inlined include file

endfunction : connect_phase


// You can remove end_of_elaboration_phase by setting top_env_generate_end_of_elaboration = no in file common.tpl

function void toplevel_env::end_of_elaboration_phase(uvm_phase phase);
  uvm_factory factory = uvm_factory::get();
  `uvm_info(get_type_name(), "Information printed from toplevel_env::end_of_elaboration_phase method", UVM_MEDIUM)
  `uvm_info(get_type_name(), $sformatf("Verbosity threshold is %d", get_report_verbosity_level()), UVM_MEDIUM)
  uvm_top.print_topology();
  factory.print();
endfunction : end_of_elaboration_phase


// You can remove run_phase by setting top_env_generate_run_phase = no in file common.tpl

task toplevel_env::run_phase(uvm_phase phase);
  toplevel_default_seq vseq;
  vseq = toplevel_default_seq::type_id::create("vseq");
  vseq.set_item_context(null, null);
  if ( !vseq.randomize() )
    `uvm_fatal(get_type_name(), "Failed to randomize virtual sequence")
  vseq.m_myagent_env = m_myagent_env;
  vseq.regmodel      = regmodel;     
  vseq.m_config      = m_config;     
  vseq.set_starting_phase(phase);
  vseq.start(null);

  // Start of inlined include file project/tb/include/top_env_append_to_run_phase.sv
  // End of inlined include file

endtask : run_phase


// Start of inlined include file project/tb/include/top_env_inc_after_class.sv
// End of inlined include file

`endif // TOPLEVEL_ENV_SV

