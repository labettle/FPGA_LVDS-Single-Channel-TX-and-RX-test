// Verilog testbench created by TD v6.1.154205
// 2025-08-19 14:52:47

`timescale 1ns / 1ps

module design_top_wrapper_tb();

reg I_clk;
reg I_lvds_rx_clk;
reg I_lvds_rx_d0_n;
reg I_lvds_rx_d0_p;
reg I_lvds_rx_d1_n;
reg I_lvds_rx_d1_p;
reg I_lvds_rx_d2_n;
reg I_lvds_rx_d2_p;
reg I_lvds_rx_d3_n;
reg I_lvds_rx_d3_p;
wire O_lvds_tx_clk;
wire O_lvds_tx_d0;
wire O_lvds_tx_d1;
wire O_lvds_tx_d2;
wire O_lvds_tx_d3;
wire O_true_flag_led;

//Clock process
parameter PERIOD = 10;
always #(PERIOD/2) O_lvds_tx_clk = ~O_lvds_tx_clk;

PH1P_PHY_GSR PH1P_PHY_GSR();

glbl glbl();

//Unit Instantiate
design_top_wrapper u_dut(
	.I_clk(I_clk),
	.I_lvds_rx_clk(I_lvds_rx_clk),
	.I_lvds_rx_d0_n(I_lvds_rx_d0_n),
	.I_lvds_rx_d0_p(I_lvds_rx_d0_p),
	.I_lvds_rx_d1_n(I_lvds_rx_d1_n),
	.I_lvds_rx_d1_p(I_lvds_rx_d1_p),
	.I_lvds_rx_d2_n(I_lvds_rx_d2_n),
	.I_lvds_rx_d2_p(I_lvds_rx_d2_p),
	.I_lvds_rx_d3_n(I_lvds_rx_d3_n),
	.I_lvds_rx_d3_p(I_lvds_rx_d3_p),
	.O_lvds_tx_clk(O_lvds_tx_clk),
	.O_lvds_tx_d0(O_lvds_tx_d0),
	.O_lvds_tx_d1(O_lvds_tx_d1),
	.O_lvds_tx_d2(O_lvds_tx_d2),
	.O_lvds_tx_d3(O_lvds_tx_d3),
	.O_true_flag_led(O_true_flag_led)
);

//Stimulus process
initial begin
//To be inserted
end

endmodule