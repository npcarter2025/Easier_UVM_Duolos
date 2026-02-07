agent_name = reg_agent
trans_item = reg_trans

# This agent handles the register interface (APB-like)
agent_is_active  = UVM_ACTIVE
agent_checks_enable = yes
agent_coverage_enable = yes

# Transaction variables for register access
trans_var       = rand bit [3:0]  addr;
trans_var       = rand bit [31:0] wdata;
trans_var       = rand bit        we;        # 1=write, 0=read
trans_meta      = bit [31:0] rdata;          # Read data (response)
trans_meta      = time timestamp;

# Interface signals for register access
if_port  = logic        clk;
if_port  = logic [3:0]  addr;
if_port  = logic [31:0] wdata;
if_port  = logic        en;
if_port  = logic        we;
if_port  = logic [31:0] rdata;

if_clock = clk

# Register model access
reg_access_mode           = WR
reg_access_block_type     = router_reg_block
reg_access_block_instance = 

uvm_reg_kind = we
uvm_reg_addr = addr
uvm_reg_data = wdata
