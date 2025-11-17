// ===============================================
// Project      : LED_CONTROLLER
// Description  : UVM CAPSTONE PROJECT
// Author       : Su Lin Poh
// Date         : Mon Sep 22 11:27:47 2025
// ===============================================
//__TB__ INCLUDE UVM FILES//`include "uvm_macros.svh"

`include "uvm_macros.svh"
`include "dp_sva.sv"
//`include "dut_if.sv"

module top_tb;
//__TB__ INCLUDE UVM FILES//
import uvm_pkg::*;
//import my_testbench_pkg::*;
import dp_agent_pkg::*;

//__TB__include test here
`include "dp_base_sequence.sv"
`include "dp_by_sequence.sv"
`include "virtual_sequencer.sv"
`include "env_scoreboard.sv"
`include "my_env.sv"
`include "test_lib.svh" //add +incdir+
//`include "base_test.sv"

// Signal declarations
logic dp_mux_clk;
logic rst_n;
logic [3:0] led;
logic [7:0] seg_out;
logic [5:0] sel_out;


initial begin
	//__TB__//Start the UVM phases
	run_test();
end 

//set your reset
initial begin
	rst_n = 0;
	#1000ns;
	rst_n = 1;

end 


//create a clock
  initial begin
      dp_mux_clk = 0;
    forever begin
      #10ns;
      dp_mux_clk =~dp_mux_clk;
    end
  end





 wire CLK_OUT;
 wire RESET;

 assign RESET  = ~rst_n;


//__TB__//instantiate the interface:
dp_if dp_if_inst(dp_mux_clk, RESET);
dp_if dp_psv_if_inst(dp_mux_clk, RESET);







initial begin
//__TB__//set the interface through uvm_config_db

uvm_config_db#(virtual dp_if)::set(null, "*agent1.*", "dut_vif", dp_if_inst);
uvm_config_db#(virtual dp_if)::set(null, "*psv_agent1.*", "dut_vif", dp_psv_if_inst);

end 


//INSTANTIATE THE DUT HERE
//__TB__//
   dut dut_inst (
        .clk(dp_mux_clk),//connect to dp_if
        .rst_n(rst_n),
	.error_sig(dp_if_inst.error_sig), //connect to dp_if this is the agent interface
        .seg_out(dp_psv_if_inst.seg_out),
        .sel_out(dp_psv_if_inst.sel_out)

    );




initial begin
   $fsdbDumpfile("waveform.fsdb");       // Set output file name
   $fsdbDumpvars(0, "top_tb");


end 

initial begin
	#1002000000ns;
	$finish;
end 

//bind SVA
bind dp_mux dp_sva dp_sva_inst(.clk(clk), .rst_n(rst_n), .error_q(error_q), .sel_out(sel_out), .seg_out(seg_out)); 
// 1. the file i want to put
// 2. the module that i want to put to 1
// 3. the module new name that i give for the file that i put 


endmodule





