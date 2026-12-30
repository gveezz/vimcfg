`timescale 1ns/1ps
// Headers include

module $COMPONENT_NAME ();

// External functions and tasks

// Localparams
localparam RST_CLK_CYCLES = 10;
// Specparams

// Variables
real clk_prd;

// Sequerntial logic
logic tb_sclk;
logic tb_srst;
// Combinational logic

// Wires

// Wires assignments

// Modules instantiations

// Testbench functionality

initial begin
    clk_prd = 0.5;
    
    $dumpfile ("$COMPONENT_NAME.vcd");
    $dumpvars (0, $COMPONENT_NAME);
    #0 tb_sclk = 0; tb_srst <= 0;
    repeat(RST_CLK_CYCLES) @(posedge tb_sclk);

    @(posedge tb_sclk) tb_srst <= 1;

    #1000 $finish();
end

always begin
    #(clk_prd/2) tb_sclk = !tb_sclk; 
end

endmodule

