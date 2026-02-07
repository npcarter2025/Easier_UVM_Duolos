// You can insert code here by setting file_header_inc in file common.tpl

//=============================================================================
// My copyright string
//=============================================================================
// Project  : project
//
// File Name: toplevel_test_pkg.sv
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
// Description: Test package for toplevel
//=============================================================================

`ifndef TOPLEVEL_TEST_PKG_SV
`define TOPLEVEL_TEST_PKG_SV

package toplevel_test_pkg;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  import regmodel_pkg::*;

  import common_pkg::*;
  import common_env_pkg::*;
  import myagent_pkg::*;
  import toplevel_pkg::*;

  `include "toplevel_test.sv"

endpackage : toplevel_test_pkg

`endif // TOPLEVEL_TEST_PKG_SV

