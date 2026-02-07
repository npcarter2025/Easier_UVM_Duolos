# Dual Port Router UVM Testbench

This UVM testbench was automatically generated using the Easier UVM Code Generator for the `dual_port_router` design.

## Generated Structure

The testbench includes:

### Agents (3 types, 4 instances total):

1. **reg_agent** - Register interface agent
   - Handles APB-like register access (addr, wdata, we, en, rdata)
   - Connected to register model for RAL (Register Abstraction Layer)
   - Active agent with driver, monitor, sequencer

2. **port_agent** - Data port agent (2 instances)
   - **port_agent_0** - Port A interface
   - **port_agent_1** - Port B interface
   - Handles data transactions (data, addr, valid, ready)
   - Active agents with drivers, monitors, sequencers

3. **out_monitor** - Output monitor agent
   - Monitors 4 output channels (data_out[4], valid_out[4])
   - Passive agent (monitor only)

### Register Model:

- **router_reg_block** - Top-level register block
  - **ctrl_reg** @ 0x0 - Control register (global_enable, priority)
  - **collision_cnt** @ 0x8 - Collision counter (read-only)

### Generated Hierarchy:

```
router_env (top environment)
├── reg_agent_env
│   └── reg_agent_agent
├── port_agent_0_agent (Port A)
├── port_agent_1_agent (Port B)
└── out_monitor_agent
```

### DUT Connection:

The test harness (`router_tb/tb/router_tb/sv/router_th.sv`) connects:
- Clock and reset generation
- All interface signals properly mapped to DUT ports
- Register interface → DUT register ports
- Port A/B interfaces → DUT data ports
- Output monitor → DUT output ports

## Directory Structure:

```
router_project/
├── common.tpl              # Common testbench settings
├── reg_agent.tpl           # Register agent template
├── port_agent.tpl          # Data port agent template
├── out_monitor.tpl         # Output monitor template
├── router_regmodel.sv      # Register model definition
├── dut_pfile               # Pin mapping file
├── dut/                    # DUT source files
│   ├── dual_port_router.sv
│   └── router_common_pkg.sv
├── inc/                    # Include files
│   └── router_common_env_pkg.sv
└── router_tb/              # Generated testbench
    ├── dut/                # Copied DUT files
    ├── sim/                # Simulator scripts
    │   ├── compile_vcs.sh
    │   ├── compile_questa.do
    │   ├── compile_ius.sh
    │   └── compile_riviera.do
    └── tb/                 # Testbench files
        ├── reg_agent/      # Register agent
        ├── port_agent/     # Data port agent
        ├── out_monitor/    # Output monitor
        ├── regmodel/       # Register model
        ├── router/         # Top environment
        ├── router_tb/      # Test harness & testbench
        └── router_test/    # Test cases
```

## How to Compile and Run:

### Using VCS:
```bash
cd router_tb/sim
./compile_vcs.sh
```

### Using Questa:
```bash
cd router_tb/sim
vsim -do compile_questa.do
```

### Using IUS (Cadence):
```bash
cd router_tb/sim
./compile_ius.sh
```

## Next Steps:

1. **Add Sequences**: Create meaningful test sequences in `router_tb/tb/*/sv/*_seq_lib.sv`
2. **Add Tests**: Create specific test scenarios in `router_tb/tb/router_test/sv/`
3. **Add Driver Logic**: Implement protocol-specific driver behavior
4. **Add Monitor Logic**: Implement protocol checking in monitors
5. **Add Coverage**: Enhance functional coverage in coverage classes
6. **Add Scoreboard**: Add a scoreboard to check data routing correctness

## Key Files to Modify:

- `router_tb/tb/reg_agent/sv/reg_agent_driver.sv` - Register access driver
- `router_tb/tb/port_agent/sv/port_agent_driver.sv` - Data port driver
- `router_tb/tb/*/sv/*_seq_lib.sv` - Add test sequences
- `router_tb/tb/router_test/sv/router_test.sv` - Modify test scenarios

## Register Model Usage:

The testbench includes a UVM Register Abstraction Layer (RAL) model. You can:
- Use `regmodel.ctrl_reg.write()` to write control register
- Use `regmodel.collision_cnt.read()` to read collision counter
- Access via the reg_agent which is connected to the register model

Enjoy testing your dual_port_router! 🚀
