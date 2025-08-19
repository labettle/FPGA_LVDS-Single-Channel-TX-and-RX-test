module rgb_error_dect(
    input	wire		I_clk,
    input	wire		I_rst,
    
    input	wire[23:0]	I_RGB_data	/*synthesis keep = 1*/,	
    
    output	wire		O_RGB_true_flag  	/*synthesis keep = 1*/ 
);
	
    reg	[7:0]	S_r_data;		//synthesis keep
    reg	[7:0]	S_g_data;		//synthesis keep
    reg	[7:0]	S_b_data;		//synthesis keep
    
    
    always@(posedge I_clk or posedge I_rst)begin
    	if(I_rst)
        	S_r_data <= 'd0;
        else
        	S_r_data <= I_RGB_data[23:16];
    end
    
    
    always@(posedge I_clk or posedge I_rst)begin
    	if(I_rst)
        	S_g_data <= 'd0;
        else
        	S_g_data <= I_RGB_data[15:8];
    end
    
    
    always@(posedge I_clk or posedge I_rst)begin
    	if(I_rst)
        	S_b_data <= 'd0;
        else
        	S_b_data <= I_RGB_data[7:0];
    end
    
    
    assign	O_RGB_true_flag = ((S_r_data == S_g_data) &&(S_r_data == S_b_data)) ? 1'b1 : 1'b0;


endmodule
