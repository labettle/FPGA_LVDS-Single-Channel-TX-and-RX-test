module user_data_test(
    input	wire		I_clk,
    input	wire		I_rst,
    input	wire		I_tx_ready  	/*synthesis keep = 1*/,  
      
    output	wire[7:0]	O_user_R_data,
    output	wire[7:0]	O_user_G_data,
  	output	wire[7:0]	O_user_B_data,

	output	wire		O_DE,
    output	wire		O_VS,
    output	wire        O_HS    
);
	
    wire	[7:0]	S_user_data;
    
    reg		S_user_en;
    reg		S_user_en_1d;
    reg		S_user_en_2d;
    
    
    always@(posedge I_clk)begin
    	S_user_en    <= I_tx_ready;
        S_user_en_1d <= S_user_en;
        S_user_en_2d <= S_user_en_1d;
    end
    
    
    
    prbs9_gen#(
        .PRBS9_OUT_WIDTH ( 8                		),
        .SEQ_OUT         ( "Disable"        		)
    )u_prbs9_gen0(
        .I_clk           ( I_clk         			),
        .I_prbs9_en      ( S_user_en_2d  			),
        .I_prbs9_init    ( 9'b101010100     		),

        .O_prbs9_valid   ( S_user_valid    			),
        .O_prbs9_data    ( S_user_data     			)
    );
    
    
    assign	O_user_R_data = S_user_data;
    assign	O_user_G_data = S_user_data;
    assign	O_user_B_data = S_user_data;
    
    
    assign	O_DE = S_user_en_2d;
    assign	O_VS = S_user_en_2d;
    assign	O_HS = S_user_en_2d;


endmodule
