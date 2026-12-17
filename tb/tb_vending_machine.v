`timescale 10ps/1ps

// ============================================================
// Testbench for Vending Machine Controller (Mealy FSM)
// Verifies normal dispense, change return, insufficient funds,
// excess coin rejection, and transaction cancellation.
// ============================================================

module tb_vending_machine;

    // Testbench stimulus signals (driven inside initial/always blocks)
    reg        cancel, coin_5, coin_10, sel_10, sel_15, sel_20, clk, rst;

    // DUT output signals (observed via wires)
    wire [4:0] change;
    wire       dispense, insufficient_fund;

    // Instantiate the Unit Under Test (UUT) using named port mapping
    vending_machine uut (
        .cancel(cancel),
        .coin_5(coin_5),
        .coin_10(coin_10),
        .sel_10(sel_10),
        .sel_15(sel_15),
        .sel_20(sel_20),
        .clk(clk),
        .rst(rst),
        .change(change),
        .dispense(dispense),
        .insufficient_fund(insufficient_fund)
    );

    // Clock generation: toggles every 50ps (100ps full clock period)
    always #5 clk = ~clk;

    initial begin
        // Waveform dump setup for GTKWave
        $dumpfile("vending_machine.vcd");
        $dumpvars(0, tb_vending_machine);

        // Monitor and print signal changes to the console
        $monitor("Time=%0t | rst=%b | cancel=%b | coin_5=%b coin_10=%b | sel_10=%b sel_15=%b sel_20=%b | change=%0d | dispense=%b | insufficient_fund=%b",
                 $time, rst, cancel, coin_5, coin_10, sel_10, sel_15, sel_20, change, dispense, insufficient_fund);

         // Initialization & Synchronous Reset
        clk    = 0;
        rst    = 1;
        coin_5 = 0; coin_10 = 0;
        sel_10 = 0; sel_15  = 0; sel_20 = 0;
        cancel = 0;
        #10;            // Hold reset for one clock cycle
        rst = 0;

        // Test 1: Select Rs. 10 item with Rs. 0 balance (expect insufficient_fund)
        sel_10 = 1; #10;
        sel_10 = 0; #10;

       // Test 2: Exact change purchase — Rs. 5 + Rs. 10 = Rs. 15, select Rs. 15
        coin_5  = 1; #10;
        coin_5  = 0;
        coin_10 = 1; #10;
        coin_10 = 0;
        sel_15  = 1; #10;
        sel_15  = 0; #10;

        // Test 3: Purchase with change — Insert two Rs. 10 coins (Rs. 20), select Rs. 10
        // (expect dispense = 1, change = 10)
        coin_10 = 1; #20;
        coin_10 = 0;
        sel_10  = 1; #10;
        sel_10  = 0; #10;

        // Test 4: Insufficient fund then complete purchase
        // Insert Rs. 10 -> select Rs. 20 (insufficient) -> insert Rs. 10 -> select Rs. 20 (dispense)
        coin_10 = 1; #10;
        coin_10 = 0;
        sel_20  = 1; #10;
        sel_20  = 0;
        coin_10 = 1; #10;
        coin_10 = 0;
        sel_20  = 1; #10;
        sel_20  = 0; #10;
        
        // Test 5: Max balance (Rs. 20) & excess coin rejection
        // Rs. 10 + Rs. 5 = Rs. 15 -> Rs. 10 (returns 10) -> Rs. 5 (reaches s20) -> Rs. 5 (returns 5)
        coin_10 = 1; #10;
        coin_10 = 0;
        coin_5  = 1; #10;
        coin_5  = 0;
        coin_10 = 1; #10;
        coin_10 = 0;
        coin_5  = 1; #10;
        coin_5  = 0;
        coin_5  = 1; #10;
        coin_5  = 0; #10;
        
        // Test 6: Cancel transaction at Rs. 20 (expect change = 20, return to s0)
        cancel = 1; #10;
        cancel = 0; #10;
        
        // Test 7: Insert Rs. 5 -> select Rs. 15 (insufficient) -> cancel (expect change = 5)
        coin_5 = 1; #10;
        coin_5 = 0;
        sel_15 = 1; #10;
        sel_15 = 0;
        cancel = 1; #10;
        cancel = 0; #10;

        // End simulation
        $finish;
    end

endmodule
