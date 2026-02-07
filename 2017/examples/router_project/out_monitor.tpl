agent_name = out_monitor
trans_item = out_trans

# This agent monitors the 4 output channels
agent_is_active  = UVM_PASSIVE
agent_checks_enable = yes
agent_coverage_enable = yes

# Transaction variables for output monitoring
trans_var       = bit [1:0] channel;         # Which output channel (0-3)
trans_var       = bit [7:0] data;
trans_meta      = time timestamp;

# Interface signals for output monitoring
if_port  = logic       clk;
if_port  = logic [7:0] data_out [4];
if_port  = logic       valid_out [4];

if_clock = clk
