module dut (
    input         clk,
    input         rst_n,


    // Display outputs
    output  [7:0] seg_out,
    output  [5:0] sel_out,


    // Error signal for dp_mux
    input  [19:0]       error_sig


);


dp_mux m3 (
.clk(clk),
.rst_n(rst_n), //fix the bug
.error_q(error_sig),
.seg_out(seg_out),
.sel_out(sel_out)
);


endmodule
