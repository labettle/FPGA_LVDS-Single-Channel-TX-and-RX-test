module lvds_rx_wrapper#(
    parameter PROTOCOL = "VESA" // 协议：JEIDA、VESA
)(
    input	wire		I_clk_1x,
    input	wire		I_clk_3p5x,    
    input	wire		I_rst, 
    
    input	wire		I_lvds_rx_d0_p,
	input	wire		I_lvds_rx_d0_n,
	input	wire		I_lvds_rx_d1_p,
	input	wire		I_lvds_rx_d1_n,
	input	wire		I_lvds_rx_d2_p,
	input	wire		I_lvds_rx_d2_n,
	input	wire		I_lvds_rx_d3_p,
	input	wire		I_lvds_rx_d3_n,       
     
    output  wire		O_DE,
    output  wire		O_VS,
    output  wire		O_HS,
    output  wire[23:0]  O_RGB
);
	
    
	wire		S_align_valid0;		
    wire[6:0]	S_align_data0;		
	wire		S_align_valid1;
    wire[6:0]	S_align_data1;
    wire		S_align_valid2;
    wire[6:0]	S_align_data2;    	           
	wire		S_align_valid3;
    wire[6:0]	S_align_data3; 
    
    wire		S_RGB_true_flag;		//synthesis keep	
    reg	[21:0]	S_gen_num;
    reg			S_dpa_start;
    
    
    always@(posedge I_clk_1x or posedge I_rst)begin
    	if(I_rst)
        	S_gen_num <= 'd0;
        else if(S_gen_num == 30'd2000_000)
        	S_gen_num <= S_gen_num;
        else
        	S_gen_num <= S_gen_num + 1'b1;	
    end
    
    
    always@(posedge I_clk_1x or posedge I_rst)begin
    	if(I_rst)
        	S_dpa_start <= 'd0;
        else if(S_gen_num == 30'd2000_000)
        	S_dpa_start <= 1'b1;
        else
        	S_dpa_start <= S_dpa_start;	
    end
                       
  
                    
	lvds_lane u0_lvds_lane(
		.I_clk_1x				(	I_clk_1x				),
		.I_clk_3p5x				(	I_clk_3p5x				),    
		.I_rst					(	I_rst					),
		                		                			
		.I_dpa_start			(	S_dpa_start				),    
		                		                    		
		.I_lvds_rx_p			(	I_lvds_rx_d0_p			),
		.I_lvds_rx_n			(	I_lvds_rx_d0_n			),
		                	                    	
		.O_align_valid			(	S_align_valid0			),
		.O_align_data			(	S_align_data0			),
		
		.O_lane_dpa_done		(	O_lane0_dpa_done		)
	);
    
    
	lvds_lane u1_lvds_lane(
		.I_clk_1x				(	I_clk_1x				),
		.I_clk_3p5x				(	I_clk_3p5x				),    
		.I_rst					(	I_rst					),
		                		                			
		.I_dpa_start			(	S_dpa_start				),    
		                		                    		
		.I_lvds_rx_p			(	I_lvds_rx_d1_p			),
		.I_lvds_rx_n			(	I_lvds_rx_d1_n			),
		                	                    	
		.O_align_valid			(	S_align_valid1			),
		.O_align_data			(	S_align_data1			),
		
		.O_lane_dpa_done		(	O_lane1_dpa_done		)
	);
    
    
	lvds_lane u2_lvds_lane(
		.I_clk_1x				(	I_clk_1x				),
		.I_clk_3p5x				(	I_clk_3p5x				),    
		.I_rst					(	I_rst					),
		                		                			
		.I_dpa_start			(	S_dpa_start				),    
		                		                    		
		.I_lvds_rx_p			(	I_lvds_rx_d2_p			),
		.I_lvds_rx_n			(	I_lvds_rx_d2_n			),
		                	                    	
		.O_align_valid			(	S_align_valid2			),
		.O_align_data			(	S_align_data2			),
		
		.O_lane_dpa_done		(	O_lane2_dpa_done		)
	);
    
    
    
	lvds_lane u3_lvds_lane(
		.I_clk_1x				(	I_clk_1x				),
		.I_clk_3p5x				(	I_clk_3p5x				),    
		.I_rst					(	I_rst					),
		                		                			
		.I_dpa_start			(	S_dpa_start				),    
		                		                    		
		.I_lvds_rx_p			(	I_lvds_rx_d3_p			),
		.I_lvds_rx_n			(	I_lvds_rx_d3_n			),
		                	                    	
		.O_align_valid			(	S_align_valid3			),
		.O_align_data			(	S_align_data3			),
		
		.O_lane_dpa_done		(	O_lane3_dpa_done		)
	);
    
    
	video_data_process#(
	    .PROTOCOL 			(	"VESA"			)
	)u_video_data_process(                                      	
	    .I_rst				(	I_rst			),
	    .I_clk_1x			(	I_clk_1x		),
	    
	    .I_align_valid0		(	S_align_valid0	),
	    .I_align_data0		(	S_align_data0	),     
	    .I_align_valid1		(	S_align_valid1	),         
	    .I_align_data1		(	S_align_data1	),          
	    .I_align_valid2		(	S_align_valid2	),         
		.I_align_data2		(	S_align_data2	),  
	    .I_align_valid3		(	S_align_valid3	), 
	    .I_align_data3		(	S_align_data3	),        
	    
	    .O_DE				(	O_DE			),
	    .O_VS				(	O_VS			),
	    .O_HS				(	O_HS			),
	    .O_RGB              (	O_RGB			)
	);
    
    
    
    rgb_error_dect u_rgb_error_dect(
    	.I_clk					(	I_clk_1x			),
    	.I_rst					(	I_rst				),
    	                                        		
    	.I_RGB_data				(	O_RGB				),	
    	
    	.O_RGB_true_flag  		(	S_RGB_true_flag		) 
	);
    
    
    
    
endmodule    