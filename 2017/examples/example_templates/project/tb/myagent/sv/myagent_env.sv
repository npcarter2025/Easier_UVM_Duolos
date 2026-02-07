// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: myagent_env.sv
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
// Description: Environment for agent myagent
//=============================================================================

`ifndef MYAGENT_ENV_SV
`define MYAGENT_ENV_SV

// Start of inlined include file project/tb/include/myagent_env_inc_before_class.sv
// End of inlined include file

class myagent_env extends uvm_env;

  `uvm_component_utils(myagent_env)

  extern function new(string name, uvm_component parent);

  myagent_config               m_myagent_config;           
  myagent_agent                m_myagent_agent;            
  myagent_coverage             m_myagent_coverage;         
  myagent_env_coverage         m_myagent_env_coverage;     
  bus_reg_block                regmodel;  // Register model

  reg2myagent_adapter          m_reg2myagent;              
  uvm_reg_predictor #(mytrans) m_myagent2reg_predictor;    

  // You can remove build_phase and connect_phase by setting agent_env_generate_methods_inside_class = no in file myagent.tpl

  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);

  // Start of inlined include file project/tb/include/myagent_env_inc_inside_class.sv
  // End of inlined include file

endclass : myagent_env 


function myagent_env::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


// You can remove build_phase and connect_phase by setting agent_env_generate_methods_after_class = no in file myagent.tpl

function void myagent_env::build_phase(uvm_phase phase);

  // Start of inlined include file project/tb/include/myagent_env_prepend_to_build_phase.sv
  // End of inlined include file

  if (!uvm_config_db #(myagent_config)::get(this, "", "config", m_myagent_config))
    `uvm_error(get_type_name(), "Unable to get config from configuration database")
  regmodel = m_myagent_config.regmodel;

  uvm_config_db #(myagent_config)::set(this, "m_myagent_agent", "config", m_myagent_config);
  if (m_myagent_config.is_active == UVM_ACTIVE )
    uvm_config_db #(myagent_config)::set(this, "m_myagent_agent.m_sequencer", "config", m_myagent_config);
  uvm_config_db #(myagent_config)::set(this, "m_myagent_coverage", "config", m_myagent_config);
  uvm_config_db #(myagent_config)::set(this, "m_myagent_env_coverage", "config", m_myagent_config);

  m_myagent_agent    = myagent_agent   ::type_id::create("m_myagent_agent", this);

  m_myagent_coverage = myagent_coverage::type_id::create("m_myagent_coverage", this);
  m_myagent_env_coverage  = myagent_env_coverage::type_id::create("m_myagent_env_coverage", this);
  m_reg2myagent           = reg2myagent_adapter ::type_id::create("m_reg2myagent", this);

  m_myagent2reg_predictor = uvm_reg_predictor #(mytrans)::type_id::create("m_myagent2reg_predictor", this);

  // Start of inlined include file project/tb/include/myagent_env_append_to_build_phase.sv
  // End of inlined include file

endfunction : build_phase


function void myagent_env::connect_phase(uvm_phase phase);

  m_myagent_agent.analysis_port.connect(m_myagent_coverage.analysis_export);
    
  m_myagent_agent.analysis_port.connect(m_myagent2reg_predictor.bus_in);
        
  m_myagent_agent.analysis_port.connect(m_myagent_env_coverage.analysis_export);

  m_myagent_env_coverage.regmodel = regmodel;

  // Start of inlined include file project/tb/include/myagent_env_append_to_connect_phase.sv
  // End of inlined include file

endfunction : connect_phase


// Start of inlined include file project/tb/include/myagent_env_inc_after_class.sv
// End of inlined include file

`endif // MYAGENT_ENV_SV

