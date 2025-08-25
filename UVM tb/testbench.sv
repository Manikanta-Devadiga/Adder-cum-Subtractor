// Code your testbench here
// or browse Examples

import uvm_pkg::*;
`include "uvm_macros.svh"

`define WIDTH 8

`include "package.sv"

module tb_adder_subtractor;

    // Declare the virtual interface to connect with the DUT
    adder_subtractor_if #(`WIDTH) vif();


    // Instantiate the DUT
    adder_subtractor #(
        .WIDTH(8)
    ) dut (
        .in1(vif.in1),
        .in2(vif.in2),
        .operation(vif.operation),
        .out(vif.out),
        .cout(vif.cout),
        .overflow(vif.overflow)
    );

    initial 
      begin 
        uvm_config_db#(virtual adder_subtractor_if)::set(null, "*", "vif", vif);
        run_test("adder_subtractor_test");
    end
  

endmodule
