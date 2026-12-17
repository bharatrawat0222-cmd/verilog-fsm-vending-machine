// ============================================================
// Vending Machine Controller (Mealy FSM)
// Accepts Rs. 5 and Rs. 10 coins; dispenses items priced at
// Rs. 10, Rs. 15, and Rs. 20 with change return and cancel.
// ============================================================

module vending_machine (
    input            clk,
    input            rst,
    input            coin_5,
    input            coin_10,
    input            sel_10,
    input            sel_15,
    input            sel_20,
    input            cancel,
    output reg [4:0] change,
    output reg       dispense,
    output reg       insufficient_fund
);

    // Local parameters representing accumulated balance states
    localparam s0  = 3'd0,
               s5  = 3'd1,
               s10 = 3'd2,
               s15 = 3'd3,
               s20 = 3'd4;

    reg [2:0] state, nxt_state;

    // Sequential block: state update on every positive clock edge
    always @(posedge clk) begin
        if (rst)
            state <= s0;          // Synchronous reset to idle state (s0)
        else
            state <= nxt_state;
    end

    // Combinational block: next-state and Mealy output logic
    always @(*) begin
        // Default assignments (prevents unintended latches)
        nxt_state         = state;
        dispense          = 1'b0;
        change            = 5'd0;
        insufficient_fund = 1'b0;

        case (state)
            // Balance: Rs. 0
            s0: begin
                if (coin_5) begin
                    nxt_state = s5;
                end else if (coin_10) begin
                    nxt_state = s10;
                end else if (sel_10 || sel_15 || sel_20) begin
                    insufficient_fund = 1'b1;
                end
            end

            // Balance: Rs. 5
            s5: begin
                if (cancel) begin
                    change    = 5'd5;
                    nxt_state = s0;
                end else if (coin_5) begin
                    nxt_state = s10;
                end else if (coin_10) begin
                    nxt_state = s15;
                end else if (sel_10 || sel_15 || sel_20) begin
                    insufficient_fund = 1'b1;
                end
            end

            // Balance: Rs. 10
            s10: begin
                if (cancel) begin
                    change    = 5'd10;
                    nxt_state = s0;
                end else if (coin_5) begin
                    nxt_state = s15;
                end else if (coin_10) begin
                    nxt_state = s20;
                end else if (sel_10) begin
                    dispense  = 1'b1;
                    nxt_state = s0;
                end else if (sel_15 || sel_20) begin
                    insufficient_fund = 1'b1;
                end
            end

            // Balance: Rs. 15
            s15: begin
                if (cancel) begin
                    change    = 5'd15;
                    nxt_state = s0;
                end else if (coin_5) begin
                    nxt_state = s20;
                end else if (coin_10) begin
                    change    = 5'd10; // Reject coin over Rs. 20 limit
                end else if (sel_10) begin
                    change    = 5'd5;
                    dispense  = 1'b1;
                    nxt_state = s0;
                end else if (sel_15) begin
                    dispense  = 1'b1;
                    nxt_state = s0;
                end else if (sel_20) begin
                    insufficient_fund = 1'b1;
                end
            end

            // Balance: Rs. 20
            s20: begin
                if (cancel) begin
                    change    = 5'd20;
                    nxt_state = s0;
                end else if (coin_5) begin
                    change    = 5'd5;  // Return excess coin
                end else if (coin_10) begin
                    change    = 5'd10; // Return excess coin
                end else if (sel_10) begin
                    change    = 5'd10;
                    dispense  = 1'b1;
                    nxt_state = s0;
                end else if (sel_15) begin
                    change    = 5'd5;
                    dispense  = 1'b1;
                    nxt_state = s0;
                end else if (sel_20) begin
                    dispense  = 1'b1;
                    nxt_state = s0;
                end
            end

            // Safe recovery for unused state encodings
            default: begin
                nxt_state = s0;
            end
        endcase
    end

endmodule
