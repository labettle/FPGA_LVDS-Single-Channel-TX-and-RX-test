module lvds_tx_wrapper#(
    parameter PROTOCOL = "VESA" // 协议：JEIDA、VESA
)(
    
    input	wire		I_clk_1x,
    input	wire		I_clk_3p5x,    
    input	wire		I_rst,
    
    input   wire[7:0]   I_R_data,
    input   wire[7:0]   I_G_data,
    input   wire[7:0]   I_B_data,
    input   wire        I_DE,
    input   wire        I_VS,
    input   wire        I_HS,
    
    output	wire		O_lvds_tx_clk,
    output  wire	    O_lvds_tx_d0,
    output  wire	    O_lvds_tx_d1,
    output  wire	    O_lvds_tx_d2,
    output  wire	    O_lvds_tx_d3
  
);
	
    
    wire	[6:0]   S_lvds_d0;		
    wire	[6:0]   S_lvds_d1;		
    wire	[6:0]   S_lvds_d2;		
    wire	[6:0]   S_lvds_d3;		
    
    
    
    lvds_tx_clk u_lvds_tx_clk(
    	.I_clk_1x		(	I_clk_1x		),
    	.I_rst			(	I_rst			),
    	
    	.O_lvds_tx_clk	(	O_lvds_tx_clk	)
	);  
    
    
    lcd_to_lvds#(
    	.PROTOCOL		(	"VESA" 			)// 协议：JEIDA、VESA
	)u_lcd_to_lvds(                     	
    	.I_rst			(	I_rst			),
    	.I_clk_1x		(	I_clk_1x		), 
    	                                	
    	.I_R_data		(	I_R_data		),
    	.I_G_data		(	I_G_data		),
    	.I_B_data		(	I_B_data		),
    	.I_DE			(	I_DE			),
    	.I_VS			(	I_VS			),
    	.I_HS			(	I_HS			),
    	
    	.O_lvds_d0		(	S_lvds_d0		),
    	.O_lvds_d1		(	S_lvds_d1		),
    	.O_lvds_d2		(	S_lvds_d2		),
    	.O_lvds_d3		(	S_lvds_d3		)
);
   
    
    
    lvds_tx_parrall_7_1 u0_lvds_tx_parrall_7_1(
		.I_clk_1x		(	I_clk_1x			),		
		.I_clk_3p5x		(	I_clk_3p5x			),	
		.I_rst			(	I_rst	  			),		
    		
		.I_data			(	S_lvds_d0			),				         		
    	
		.O_lvds_tx_p	(	O_lvds_tx_d0		)
	);
    
    
    lvds_tx_parrall_7_1 u1_lvds_tx_parrall_7_1(
		.I_clk_1x		(	I_clk_1x			),		
		.I_clk_3p5x		(	I_clk_3p5x			),	
		.I_rst			(	I_rst	  			),		
    		
		.I_data			(	S_lvds_d1			),				         		
    	
		.O_lvds_tx_p	(	O_lvds_tx_d1		)
	);
    
    
    
    lvds_tx_parrall_7_1 u2_lvds_tx_parrall_7_1(
		.I_clk_1x		(	I_clk_1x			),		
		.I_clk_3p5x		(	I_clk_3p5x			),	
		.I_rst			(	I_rst	  			),		
    		
		.I_data			(	S_lvds_d2			),				         		
    	
		.O_lvds_tx_p	(	O_lvds_tx_d2		)
	);
    
    
    
    lvds_tx_parrall_7_1 u3_lvds_tx_parrall_7_1(
		.I_clk_1x		(	I_clk_1x			),		
		.I_clk_3p5x		(	I_clk_3p5x			),	
		.I_rst			(	I_rst	  			),		
    		
		.I_data			(	S_lvds_d3			),				         		
    	
		.O_lvds_tx_p	(	O_lvds_tx_d3		)
	);
    


endmodule
