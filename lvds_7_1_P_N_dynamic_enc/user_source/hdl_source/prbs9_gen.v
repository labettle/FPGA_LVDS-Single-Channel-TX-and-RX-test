module prbs9_gen #(
    parameter PRBS9_OUT_WIDTH = 8,
    parameter SEQ_OUT         = "Disable"
    )(
    input wire                        I_clk,
             
    input wire                        I_prbs9_en,	
    input wire[8:0]                   I_prbs9_init,	

    output reg                        O_prbs9_valid,
    output reg[PRBS9_OUT_WIDTH-1 : 0] O_prbs9_data	
);




    wire                      S_prbs9_init_load;                 
    reg                       S_prbs9_en_1d;
    wire[8:0]                 S_prbs9_cal[0:PRBS9_OUT_WIDTH-1];  
    reg[8:0]                  S_prbs9_lock;                      
    wire[PRBS9_OUT_WIDTH-1:0] S_prbs9_data;                      
    
    reg[PRBS9_OUT_WIDTH-1:0]  S_seq_cnt;

    always @(posedge I_clk) begin
        S_prbs9_en_1d <= I_prbs9_en;
    end

    assign S_prbs9_init_load = ~S_prbs9_en_1d & I_prbs9_en;


    genvar i;
    generate
        for(i = 0; i < PRBS9_OUT_WIDTH; i=i+1) 
            begin    
                if(i == 0)
                    begin
                        assign S_prbs9_cal[0] = S_prbs9_lock;
                    end
                else
                    begin
                        assign S_prbs9_cal[i] = {S_prbs9_cal[i-1][4]^S_prbs9_cal[i-1][0],S_prbs9_cal[i-1][8:1]};
                    end

                assign S_prbs9_data[PRBS9_OUT_WIDTH-1-i] = S_prbs9_cal[i][0];
            end
    endgenerate



    always @(posedge I_clk) begin
        if(S_prbs9_init_load)
            S_prbs9_lock <= I_prbs9_init;
        else
            S_prbs9_lock <= {S_prbs9_cal[PRBS9_OUT_WIDTH-1][4]^S_prbs9_cal[PRBS9_OUT_WIDTH-1][0],S_prbs9_cal[PRBS9_OUT_WIDTH-1][8:1]};
    end


	always @ (posedge I_clk) begin
    	if(S_prbs9_en_1d)
        	S_seq_cnt <= S_seq_cnt + 'd1;
      	else
          	S_seq_cnt <= 'd0;
    end


    always @(posedge I_clk) begin
        if(S_prbs9_en_1d)
            begin
                O_prbs9_valid <= 1'b1;
                O_prbs9_data  <= SEQ_OUT == "Disable" ? S_prbs9_data : S_seq_cnt;
            end
        else
            begin
                O_prbs9_valid <= 1'b0;
                O_prbs9_data  <= 'd0;
            end
    end

    
endmodule