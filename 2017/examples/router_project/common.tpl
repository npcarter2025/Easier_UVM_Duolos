# Mandatory settings
dut_top   = dual_port_router

# The rest of the settings in this file are optional
dut_source_path = dut
inc_path  = inc
dut_pfile = dut_pfile
prefix    = router
project   = router_tb
dut_iname = dut_inst

# Text fields included in every generated file header
copyright = Router UVM Testbench
name      = UVM Generator
email     = test@example.com
dept      = Verification
company   = Test Company
year      = 2026
version   = 1.0

timeunit       = 1ns
timeprecision  = 1ns

backup         = no

# Common packages
common_pkg     = router_common_pkg.sv
common_env_pkg = router_common_env_pkg.sv

# Register model
regmodel_file      = router_regmodel.sv
top_reg_block_type = router_reg_block

nested_config_objects = yes

uvm_cmdline = +UVM_VERBOSITY=UVM_MEDIUM
uvm_cmdline = +UVM_PHASE_TRACE
