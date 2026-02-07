// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: reg_agent_env.sv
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
// Description: Environment for agent reg_agent
//=============================================================================

`ifndef REG_AGENT_ENV_SV
`define REG_AGENT_ENV_SV

// You can insert code here by setting agent_env_inc_before_class in file reg_agent.tpl

class reg_agent_env extends uvm_env;

  `uvm_component_utils(reg_agent_env)

  extern function new(string name, uvm_component parent);

  reg_agent_config               m_reg_agent_config;         
  reg_agent_agent                m_reg_agent_agent;          
  reg_agent_coverage             m_reg_agent_coverage;       
  reg_agent_env_coverage         m_reg_agent_env_coverage;   
  router_reg_block               regmodel;  // Register model

  reg2reg_agent_adapter          m_reg2reg_agent;            
  uvm_reg_predictor #(reg_trans) m_reg_agent2reg_predictor;  

  // You can remove build_phase and connect_phase by setting agent_env_generate_methods_inside_class = no in file reg_agent.tpl

  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);

  // You can insert code here by setting agent_env_inc_inside_class in file reg_agent.tpl

endclass : reg_agent_env 


function reg_agent_env::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


// You can remove build_phase and connect_phase by setting agent_env_generate_methods_after_class = no in file reg_agent.tpl

function void reg_agent_env::build_phase(uvm_phase phase);

  // You can insert code here by setting agent_env_prepend_to_build_phase in file reg_agent.tpl

  if (!uvm_config_db #(reg_agent_config)::get(this, "", "config", m_reg_agent_config))
    `uvm_error(get_type_name(), "Unable to get config from configuration database")
  regmodel = m_reg_agent_config.regmodel;

  uvm_config_db #(reg_agent_config)::set(this, "m_reg_agent_agent", "config", m_reg_agent_config);
  if (m_reg_agent_config.is_active == UVM_ACTIVE )
    uvm_config_db #(reg_agent_config)::set(this, "m_reg_agent_agent.m_sequencer", "config", m_reg_agent_config);
  uvm_config_db #(reg_agent_config)::set(this, "m_reg_agent_coverage", "config", m_reg_agent_config);
  uvm_config_db #(reg_agent_config)::set(this, "m_reg_agent_env_coverage", "config", m_reg_agent_config);

  m_reg_agent_agent    = reg_agent_agent   ::type_id::create("m_reg_agent_agent", this);

  m_reg_agent_coverage = reg_agent_coverage::type_id::create("m_reg_agent_coverage", this);
  m_reg_agent_env_coverage  = reg_agent_env_coverage::type_id::create("m_reg_agent_env_coverage", this);
  m_reg2reg_agent           = reg2reg_agent_adapter ::type_id::create("m_reg2reg_agent", this);

  m_reg_agent2reg_predictor = uvm_reg_predictor #(reg_trans)::type_id::create("m_reg_agent2reg_predictor", this);

  // You can insert code here by setting agent_env_append_to_build_phase in file reg_agent.tpl

endfunction : build_phase


function void reg_agent_env::connect_phase(uvm_phase phase);

  m_reg_agent_agent.analysis_port.connect(m_reg_agent_coverage.analysis_export);
    
  m_reg_agent_agent.analysis_port.connect(m_reg_agent2reg_predictor.bus_in);
        
  m_reg_agent_agent.analysis_port.connect(m_reg_agent_env_coverage.analysis_export);

  m_reg_agent_env_coverage.regmodel = regmodel;

  // You can insert code here by setting agent_env_append_to_connect_phase in file reg_agent.tpl

endfunction : connect_phase


// You can insert code here by setting agent_env_inc_after_class in file reg_agent.tpl

`endif // REG_AGENT_ENV_SV

