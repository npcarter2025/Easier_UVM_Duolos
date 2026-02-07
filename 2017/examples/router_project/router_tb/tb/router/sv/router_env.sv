// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// Router UVM Testbench
//=============================================================================
// Project  : router_tb
//
// File Name: router_env.sv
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
// Description: Environment for router
//=============================================================================

`ifndef ROUTER_ENV_SV
`define ROUTER_ENV_SV

// You can insert code here by setting top_env_inc_before_class in file common.tpl

class router_env extends uvm_env;

  `uvm_component_utils(router_env)

  extern function new(string name, uvm_component parent);


  // Child environments
  reg_agent_env         m_reg_agent_env;        

  reg_agent_config      m_reg_agent_config;     

  // Child agents
  port_agent_config     m_port_agent_0_config;  
  port_agent_agent      m_port_agent_0_agent;   
  port_agent_coverage   m_port_agent_0_coverage;

  port_agent_config     m_port_agent_1_config;  
  port_agent_agent      m_port_agent_1_agent;   
  port_agent_coverage   m_port_agent_1_coverage;

  out_monitor_config    m_out_monitor_config;   
  out_monitor_agent     m_out_monitor_agent;    
  out_monitor_coverage  m_out_monitor_coverage; 

  // Register model
  router_reg_block      regmodel;               
  router_config         m_config;
              
  // You can remove build/connect/run_phase by setting top_env_generate_methods_inside_class = no in file common.tpl

  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern function void end_of_elaboration_phase(uvm_phase phase);
  extern task          run_phase(uvm_phase phase);

  // You can insert code here by setting top_env_inc_inside_class in file common.tpl

endclass : router_env 


function router_env::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


// You can remove build/connect/run_phase by setting top_env_generate_methods_after_class = no in file common.tpl

function void router_env::build_phase(uvm_phase phase);
  `uvm_info(get_type_name(), "In build_phase", UVM_HIGH)

  // You can insert code here by setting top_env_prepend_to_build_phase in file common.tpl

  if (!uvm_config_db #(router_config)::get(this, "", "config", m_config)) 
    `uvm_error(get_type_name(), "Unable to get router_config")

  regmodel = router_reg_block::type_id::create("regmodel");
  regmodel.build();

  m_reg_agent_config          = m_config.m_reg_agent_config;
  m_reg_agent_config.regmodel = regmodel;                   

  // You can insert code here by setting agent_copy_config_vars in file reg_agent.tpl

  uvm_config_db #(reg_agent_config)::set(this, "m_reg_agent_env", "config", m_reg_agent_config);

  m_port_agent_0_config = m_config.m_port_agent_0_config;

  m_port_agent_1_config = m_config.m_port_agent_1_config;

  // You can insert code here by setting agent_copy_config_vars in file port_agent.tpl

  uvm_config_db #(port_agent_config)::set(this, "m_port_agent_0_agent", "config", m_port_agent_0_config);
  if (m_port_agent_0_config.is_active == UVM_ACTIVE )
    uvm_config_db #(port_agent_config)::set(this, "m_port_agent_0_agent.m_sequencer", "config", m_port_agent_0_config);
  uvm_config_db #(port_agent_config)::set(this, "m_port_agent_0_coverage", "config", m_port_agent_0_config);
  uvm_config_db #(port_agent_config)::set(this, "m_port_agent_1_agent", "config", m_port_agent_1_config);
  if (m_port_agent_1_config.is_active == UVM_ACTIVE )
    uvm_config_db #(port_agent_config)::set(this, "m_port_agent_1_agent.m_sequencer", "config", m_port_agent_1_config);
  uvm_config_db #(port_agent_config)::set(this, "m_port_agent_1_coverage", "config", m_port_agent_1_config);

  m_out_monitor_config = m_config.m_out_monitor_config;

  // You can insert code here by setting agent_copy_config_vars in file out_monitor.tpl

  uvm_config_db #(out_monitor_config)::set(this, "m_out_monitor_agent", "config", m_out_monitor_config);
  if (m_out_monitor_config.is_active == UVM_ACTIVE )
    uvm_config_db #(out_monitor_config)::set(this, "m_out_monitor_agent.m_sequencer", "config", m_out_monitor_config);
  uvm_config_db #(out_monitor_config)::set(this, "m_out_monitor_coverage", "config", m_out_monitor_config);

  m_reg_agent_env         = reg_agent_env       ::type_id::create("m_reg_agent_env", this);

  m_port_agent_0_agent    = port_agent_agent    ::type_id::create("m_port_agent_0_agent", this);
  m_port_agent_0_coverage = port_agent_coverage ::type_id::create("m_port_agent_0_coverage", this);

  m_port_agent_1_agent    = port_agent_agent    ::type_id::create("m_port_agent_1_agent", this);
  m_port_agent_1_coverage = port_agent_coverage ::type_id::create("m_port_agent_1_coverage", this);

  m_out_monitor_agent     = out_monitor_agent   ::type_id::create("m_out_monitor_agent", this);
  m_out_monitor_coverage  = out_monitor_coverage::type_id::create("m_out_monitor_coverage", this);

  // You can insert code here by setting top_env_append_to_build_phase in file common.tpl

endfunction : build_phase


function void router_env::connect_phase(uvm_phase phase);
  `uvm_info(get_type_name(), "In connect_phase", UVM_HIGH)
  `uvm_info(get_type_name(), $sformatf("m_reg_agent_env: %p\n",m_reg_agent_env), UVM_HIGH)

  m_port_agent_0_agent.analysis_port.connect(m_port_agent_0_coverage.analysis_export);

  m_port_agent_1_agent.analysis_port.connect(m_port_agent_1_coverage.analysis_export);

  m_out_monitor_agent.analysis_port.connect(m_out_monitor_coverage.analysis_export);

  // Connect the register model in each agent's env
  m_reg_agent_env.m_reg_agent2reg_predictor.map     = regmodel.reg_agent_map;
  m_reg_agent_env.m_reg_agent2reg_predictor.adapter = m_reg_agent_env.m_reg2reg_agent;
  regmodel.reg_agent_map.set_sequencer(m_reg_agent_env.m_reg_agent_agent.m_sequencer, m_reg_agent_env.m_reg2reg_agent);
  regmodel.reg_agent_map.set_auto_predict(0);


  // You can insert code here by setting top_env_append_to_connect_phase in file common.tpl

endfunction : connect_phase


// You can remove end_of_elaboration_phase by setting top_env_generate_end_of_elaboration = no in file common.tpl

function void router_env::end_of_elaboration_phase(uvm_phase phase);
  uvm_factory factory = uvm_factory::get();
  `uvm_info(get_type_name(), "Information printed from router_env::end_of_elaboration_phase method", UVM_MEDIUM)
  `uvm_info(get_type_name(), $sformatf("Verbosity threshold is %d", get_report_verbosity_level()), UVM_MEDIUM)
  uvm_top.print_topology();
  factory.print();
endfunction : end_of_elaboration_phase


// You can remove run_phase by setting top_env_generate_run_phase = no in file common.tpl

task router_env::run_phase(uvm_phase phase);
  router_default_seq vseq;
  vseq = router_default_seq::type_id::create("vseq");
  vseq.set_item_context(null, null);
  if ( !vseq.randomize() )
    `uvm_fatal(get_type_name(), "Failed to randomize virtual sequence")
  vseq.m_reg_agent_env      = m_reg_agent_env;     
  vseq.m_port_agent_0_agent = m_port_agent_0_agent;
  vseq.m_port_agent_1_agent = m_port_agent_1_agent;
  vseq.m_out_monitor_agent  = m_out_monitor_agent; 
  vseq.regmodel             = regmodel;            
  vseq.m_config             = m_config;            
  vseq.set_starting_phase(phase);
  vseq.start(null);

  // You can insert code here by setting top_env_append_to_run_phase in file common.tpl

endtask : run_phase


// You can insert code here by setting top_env_inc_after_class in file common.tpl

`endif // ROUTER_ENV_SV

