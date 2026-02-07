// Register model for dual_port_router

package regmodel_pkg;

import uvm_pkg::*;
`include "uvm_macros.svh"

class router_ctrl_reg extends uvm_reg;
  `uvm_object_utils(router_ctrl_reg)

  rand uvm_reg_field global_enable;  // Bit 0
  rand uvm_reg_field priority;       // Bit 1: 0=PortA priority, 1=PortB priority
  rand uvm_reg_field reserved;       // Bits 31:2

  function new(string name = "router_ctrl_reg");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

  virtual function void build();
    global_enable = uvm_reg_field::type_id::create("global_enable");
    priority = uvm_reg_field::type_id::create("priority");
    reserved = uvm_reg_field::type_id::create("reserved");

    global_enable.configure(this, 1, 0, "RW", 0, 1'b1, 1, 1, 0);  // Reset to 1
    priority.configure(this, 1, 1, "RW", 0, 1'b0, 1, 1, 0);       // Reset to 0
    reserved.configure(this, 30, 2, "RO", 0, 30'h0, 0, 0, 0);
  endfunction
endclass

class router_collision_cnt_reg extends uvm_reg;
  `uvm_object_utils(router_collision_cnt_reg)

  rand uvm_reg_field count;

  function new(string name = "router_collision_cnt_reg");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

  virtual function void build();
    count = uvm_reg_field::type_id::create("count");
    count.configure(this, 32, 0, "RO", 0, 32'h0, 1, 1, 0);
  endfunction
endclass

class router_reg_block extends uvm_reg_block;
  `uvm_object_utils(router_reg_block)

  rand router_ctrl_reg ctrl_reg;
  rand router_collision_cnt_reg collision_cnt;

  uvm_reg_map reg_map;

  function new(string name = "router_reg_block");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

  virtual function void build();
    // Create registers
    ctrl_reg = router_ctrl_reg::type_id::create("ctrl_reg");
    ctrl_reg.configure(this);
    ctrl_reg.build();

    collision_cnt = router_collision_cnt_reg::type_id::create("collision_cnt");
    collision_cnt.configure(this);
    collision_cnt.build();

    // Create address map
    reg_map = create_map("reg_map", 'h0, 4, UVM_LITTLE_ENDIAN);
    
    // Add registers to map
    reg_map.add_reg(ctrl_reg, 32'h0, "RW");
    reg_map.add_reg(collision_cnt, 32'h8, "RO");

    lock_model();
  endfunction
endclass

endpackage: regmodel_pkg

