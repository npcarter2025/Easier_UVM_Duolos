agent_name = port_agent
trans_item = port_trans

# This agent handles one data port (A or B)
# Will be instantiated twice: port_a and port_b
number_of_instances = 2

agent_is_active  = UVM_ACTIVE
agent_checks_enable = yes
agent_coverage_enable = yes

# Transaction variables for data port
trans_var       = rand bit [7:0] data;
trans_var       = rand bit [1:0] addr;       # Destination address (0-3)
trans_meta      = bit ready;                 # Handshake response
trans_meta      = time timestamp;

# Interface signals for data port
if_port  = logic       clk;
if_port  = logic [7:0] data;
if_port  = logic [1:0] addr;
if_port  = logic       valid;
if_port  = logic       ready;

if_clock = clk
