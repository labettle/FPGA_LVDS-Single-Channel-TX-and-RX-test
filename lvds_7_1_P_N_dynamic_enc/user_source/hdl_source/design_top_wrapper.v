module design_top_wrapper(
    
    input	wire		I_clk,
    
    output	wire		O_lvds_tx_clk,
    output	wire		O_lvds_tx_d0,
    output	wire		O_lvds_tx_d1,
    output	wire		O_lvds_tx_d2,
    output	wire		O_lvds_tx_d3,            
        
    
    input	wire		I_lvds_rx_clk,
    input	wire		I_lvds_rx_d0_p,
    input	wire		I_lvds_rx_d0_n,
    input	wire		I_lvds_rx_d1_p,
    input	wire		I_lvds_rx_d1_n,
    input	wire		I_lvds_rx_d2_p,
    input	wire		I_lvds_rx_d2_n,
    input	wire		I_lvds_rx_d3_p,
    input	wire		I_lvds_rx_d3_n,
    
    output	wire		O_true_flag_led		/*synthesis keep = 1*/
);
	
    

    wire		S_tx_rst;
    wire		S_rx_rst;	
    wire		S_tx_valid;
    wire[6:0]	S_tx_data;			
    
    wire		S_tx_clk_1x;	//synthesis keep = 1		
    wire		S_tx_clk_3p5x;	//synthesis keep = 1	
    
    wire		S_rx_clk_1x;	//synthesis keep = 1	
    wire		S_rx_clk_3p5x;		

    wire[7:0]	S_all_R_data;		
    wire[7:0]	S_all_G_data;		
    wire[7:0]	S_all_B_data;	
    
    wire		S_all_DE;	
    wire        S_all_VS;
    wire        S_all_HS;
    
    wire		S_tx_ready;
    
    wire[7:0]	S_user_R_data;
    wire[7:0]   S_user_G_data;
    wire[7:0]   S_user_B_data;
    
    wire		S_user_DE;
    wire        S_user_VS;
    wire        S_user_HS;
    
/*
	TX
*/
   

	tx_pll u_tx_pll(
		.I_clk		(	I_clk			),
		                            	
		.O_rst		(	S_tx_rst		),
		.O_clk_1x	(	S_tx_clk_1x		),
		.O_clk_3p5x	(	S_tx_clk_3p5x	)
	);

    
    
    user_data_test u_user_data_test(
    	.I_clk			(	S_tx_clk_1x		),
    	.I_rst			(	S_tx_rst		),
    	.I_tx_ready  	(	S_tx_ready		),  
    	
    	.O_user_R_data	(	S_user_R_data	),
    	.O_user_G_data	(	S_user_G_data	),
  		.O_user_B_data	(	S_user_B_data	),
    	
		.O_DE			(	S_user_DE		),
    	.O_VS			(	S_user_VS		),
    	.O_HS 			(	S_user_HS		)   
	);
    
    
    
    user_data_process u_user_data_process(
    	.I_clk			(	S_tx_clk_1x		),
    	.I_rst			(	S_tx_rst		),
    	
    	.O_tx_ready		(	S_tx_ready		),
    	
    	.I_user_R_data	(	S_user_R_data	),
    	.I_user_G_data	(	S_user_G_data	),
    	.I_user_B_data	(	S_user_B_data	),
    	
    	.I_DE			(	S_user_DE		),
    	.I_VS			(	S_user_VS		),
    	.I_HS			(	S_user_HS		),
    	
    	.O_all_R_data	(	S_all_R_data	),
    	.O_all_G_data	(	S_all_G_data	),
  		.O_all_B_data	(	S_all_B_data	),
    	
    	.O_all_DE		(	S_all_DE		),
    	.O_all_VS		(	S_all_VS		),
    	.O_all_HS		(	S_all_HS		)
    
	);
     
     
      
	lvds_tx_wrapper #(
    	.PROTOCOL		(	"VESA" 			)// 协议：JEIDA、VESA
	)u_lvds_tx_wrapper(   
		.I_clk_1x		(	S_tx_clk_1x		),
		.I_clk_3p5x		(	S_tx_clk_3p5x	),    
		.I_rst			(	S_tx_rst		),
		
		.I_R_data		(	S_all_R_data	),
		.I_G_data		(	S_all_G_data	),
		.I_B_data		(	S_all_B_data	),
		.I_DE			(	S_all_DE		),
		.I_VS			(	S_all_VS		),
		.I_HS			(	S_all_HS		),
		
		.O_lvds_tx_clk	(	O_lvds_tx_clk	),
		.O_lvds_tx_d0	(	O_lvds_tx_d0	),
		.O_lvds_tx_d1	(	O_lvds_tx_d1	),
		.O_lvds_tx_d2	(	O_lvds_tx_d2	),
		.O_lvds_tx_d3	(	O_lvds_tx_d3	) 
	); 
  
  
    
/*
RX
*/	
    
    
    rx_pll u_rx_pll(
    	.I_clk				(	I_lvds_rx_clk		),
        .I_tx_rst			(	S_tx_rst			),
    	.O_rx_rst			(	S_rx_rst			),
    	.O_clk_1x			(	S_rx_clk_1x			),
    	.O_clk_3p5x			(	S_rx_clk_3p5x		)
	);
    
    
    
   lvds_rx_wrapper #(
    	.PROTOCOL			(	"VESA" 				)// 协议：JEIDA、VESA
	)u_lvds_rx_wrapper(
    	.I_clk_1x			(	S_rx_clk_1x			),
    	.I_clk_3p5x			(	S_rx_clk_3p5x		),    
    	.I_rst				(	S_rx_rst			),      
    	                                        	
    	.I_lvds_rx_d0_p		(	I_lvds_rx_d0_p		),
    	.I_lvds_rx_d0_n		(	I_lvds_rx_d0_n		),
    	.I_lvds_rx_d1_p		(	I_lvds_rx_d1_p		),
    	.I_lvds_rx_d1_n		(	I_lvds_rx_d1_n		),
    	.I_lvds_rx_d2_p		(	I_lvds_rx_d2_p		),
    	.I_lvds_rx_d2_n		(	I_lvds_rx_d2_n		),
    	.I_lvds_rx_d3_p		(	I_lvds_rx_d3_p		),        
    	.I_lvds_rx_d3_n		(	I_lvds_rx_d3_n		),        
    	
		.O_DE				(	O_DE  				),
		.O_VS				(	O_VS  				),
		.O_HS				(	O_HS  				),
		.O_RGB				(	O_RGB				)
	);     
    
    
    
//    cwc u_cwc(
//  		 .probe0		(	S_lane_dpa_done	),
//  		 .probe1		(	S_diff_pdata	),
//  		 .probe2		(	S_diff_ndata	),
//  		 .probe3		(	S_error_flag	),
//  		 .clk			(	S_tx_clk_1x		)
//	);
    
    

endmodule
