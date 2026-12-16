module vending_machine(
    input clk,
    input rst,
    input coin_5,
    input coin_10,
    input sel_10,
    input sel_15,
    input sel_20,
    input cancel,
    output reg [4:0] change,
    output reg dispense,
    output reg insufficient_fund

);

localparam s0 = 3'd0,
           s5 = 3'd1,
           s10 = 3'd2,
           s15 = 3'd3,
           s20 = 3'd4;

reg [2:0] state,nxt_state;

always @(posedge clk)
 begin
    if(rst)
       state<=s0;
    else
       state<= nxt_state;
 end

 always @(*)
 begin
    nxt_state = state;
    dispense = 1'b0;
    change = 5'd0;
    insufficient_fund = 1'b0;

    case(state)
        s0: begin
            if(coin_5)begin
                
              nxt_state = s5;
            end
            else if(coin_10)begin
                
              nxt_state = s10;
            end
            else if(sel_10||sel_15||sel_20)begin
                
              insufficient_fund = 1'b1;
            end
        end
        s5: begin
            if(cancel)begin
                
              change = 5'd5;
              nxt_state = s0;
            end
            else if(coin_5)begin
                
              nxt_state = s10;
            end
            else if(coin_10)begin
                
              nxt_state = s15;
            end
            else if(sel_10||sel_15||sel_20)begin
                
              insufficient_fund = 1'b1;
            end

            end
        s10: begin
            if(cancel)begin
                
               change = 5'd10;
               nxt_state = s0;
            end
            else if(coin_5)begin
                
               nxt_state = s15;
            end
            else if(coin_10)begin
                
               nxt_state = s20;
            end
            else if(sel_10)begin
                
               dispense = 1'b1;
               nxt_state = s0;
            end
            else if(sel_15||sel_20)begin
                
               insufficient_fund = 1'b1;
            end

             end
        s15: begin
            if(cancel)begin
                
              change = 5'd15;
              nxt_state = s0;
            end
            else if(coin_5)begin
                
              nxt_state = s20;
            end
            else if(coin_10)begin
                
              change = 5'd10;
            end
            else if(sel_10)begin
                
              change = 5'd5;
              dispense = 1'b1;
              nxt_state = s0;
            end
            else if(sel_15)begin
                
              dispense = 1'b1;
              nxt_state = s0;
            end
            else if(sel_20)begin
                
              insufficient_fund = 1'b1;
            end

             end
        s20: begin
            if(cancel)begin
                
              change = 5'd20;
              nxt_state = s0;
            end
            else if(coin_5)begin
                
              change = 5'd5;
            end
            else if(coin_10)begin
                
              change = 5'd10;
            end
            else if(sel_10)begin
                
              change = 5'd10;
              dispense = 1'b1;
              nxt_state = s0;
            end
            else if(sel_15)begin
                
              change = 5'd5;
              dispense = 1'b1;
              nxt_state = s0;
            end
            else if(sel_20)begin
                
              dispense =1'b1;
              nxt_state = s0;
            end
              
             end

    endcase
        
 end
endmodule

