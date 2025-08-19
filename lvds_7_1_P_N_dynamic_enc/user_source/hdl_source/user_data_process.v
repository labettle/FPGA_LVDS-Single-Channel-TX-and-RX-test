module user_data_process(
    input	wire		I_clk,
    input	wire		I_rst,
    
    output	wire		O_tx_ready  	/*synthesis keep = 1*/,
    
    input	wire[7:0]	I_user_R_data,
    input	wire[7:0]	I_user_G_data,
    input	wire[7:0]	I_user_B_data,
    
    input	wire		I_DE,
    input	wire		I_VS,
    input	wire        I_HS,
    
    output	wire[7:0]	O_all_R_data,
    output	wire[7:0]	O_all_G_data,
  	output	wire[7:0]	O_all_B_data,
   
    output	wire		O_all_DE,
    output	wire		O_all_VS,
    output	wire        O_all_HS
    
);
	
    reg	[29:0]	S_gen_num;	//synthesis keep = 1
    reg			S_prbs_en;	//synthesis keep = 1
    
   	wire[7:0]	S_pre_R_data;
    wire[7:0]	S_pre_G_data;
    wire[7:0]	S_pre_B_data;  
    
    wire		S_user_valid;
    wire[7:0]	S_user_data;  
    

    
    reg	[7:0]	S_R_data_1d;
    reg	[7:0]	S_R_data_2d;
    reg	[7:0]	S_R_data_3d;

    reg	[7:0]	S_G_data_1d;
    reg	[7:0]	S_G_data_2d;
    reg	[7:0]	S_G_data_3d;

    reg	[7:0]	S_B_data_1d;
    reg	[7:0]	S_B_data_2d;
    reg	[7:0]	S_B_data_3d;
    
    wire		S_pre_DE;
    wire        S_pre_VS;
    wire        S_pre_HS;
                
                
    assign	O_tx_ready = S_prbs_en;
    
    always@(posedge I_clk or posedge I_rst)begin
    	if(I_rst)
        	S_gen_num <= 'd0;
        else if(S_gen_num == 30'd4000_000)/* d400_000_000*/
        	S_gen_num <= S_gen_num;
        else
        	S_gen_num <= S_gen_num + 1'b1;	
    end
    
    
    always@(posedge I_clk or posedge I_rst)begin
    	if(I_rst)
        	S_prbs_en <= 'd0;
        else if(S_gen_num == 30'd4000_000)
        	S_prbs_en <= 1'b1;
        else
        	S_prbs_en <= S_prbs_en;	
    end
    
    
    always@(posedge I_clk)begin             
        S_R_data_1d <= S_pre_R_data;
        S_R_data_2d <= S_R_data_1d;
        S_R_data_3d <= S_R_data_2d;
        
        S_G_data_1d <= S_pre_G_data;  
		S_G_data_2d <= S_G_data_1d;
        S_G_data_3d <= S_G_data_2d;
        
        S_B_data_1d <= S_pre_B_data;   
        S_B_data_2d <= S_B_data_1d;
        S_B_data_3d <= S_B_data_2d;
    end 
     
    
    assign S_pre_R_data = (S_gen_num >= 30'd2000_000 && S_gen_num <= 30'd3999_999) ? 8'b1010_1010 : 8'd0;   //AA
    assign S_pre_G_data = (S_gen_num >= 30'd2000_000 && S_gen_num <= 30'd3999_999) ? 8'b0000_1111 : 8'd0;   //0F
    assign S_pre_B_data = (S_gen_num >= 30'd2000_000 && S_gen_num <= 30'd3999_999) ? 8'b1111_0000 : 8'd0;   //F0
	
    

    assign	O_all_R_data  = S_R_data_3d | I_user_R_data;
    assign	O_all_G_data  = S_G_data_3d | I_user_G_data;
    assign	O_all_B_data  = S_B_data_3d | I_user_B_data;
    
/*
	DE/VS/HS
*/    
    assign	S_pre_DE = (S_gen_num >= 30'd2000_000 && S_gen_num <= 30'd3999_999)  ? 1'b1:1'b0;
    assign	S_pre_VS = (S_gen_num >= 30'd2000_000 && S_gen_num <= 30'd3999_999)  ? 1'b1:1'b0;
    assign	S_pre_HS = (S_gen_num >= 30'd2000_000 && S_gen_num <= 30'd3999_999)  ? 1'b1:1'b0;

	
	assign	O_all_DE = S_pre_DE | I_DE;
    assign	O_all_VS = S_pre_VS | I_VS;
    assign	O_all_HS = S_pre_HS | I_HS;
    

endmodule
