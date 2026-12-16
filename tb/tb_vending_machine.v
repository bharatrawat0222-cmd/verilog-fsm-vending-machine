`timescale 10ps/1ps

module tb_vending_machine;

reg cancel,coin_5,coin_10,sel_10,sel_15,sel_20,clk,rst;
wire [4:0] change;
wire dispense,insufficient_fund;

vending_machine uut(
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

always #5 clk=~clk;

initial begin
    $dumpfile("vending_machine.vcd");
    $dumpvars(0,tb_vending_machine);

    $monitor("Time=%0t,cancel=%b,coin_5=%b,coin_10=%b,sel_10=%b,sel_15=%b,sel_20=%b,rst=%b,change=%b(%0d),dispense=%b,insufficient_fund=%b",$time,cancel,coin_5,coin_10,sel_10,sel_15,sel_20,rst,change,dispense,insufficient_fund);

    clk = 0;
        rst = 1;
        coin_5 = 0; coin_10 = 0;
        sel_10 = 0; sel_15 = 0; sel_20 = 0;
        cancel = 0;
        #10;
        rst = 0;

        sel_10 = 1; #10;
        sel_10 = 0; #10;

        coin_5 = 1; #10;
        coin_5 = 0;
        coin_10 = 1; #10;
        coin_10 = 0;
        sel_15 = 1; #10;
        sel_15 = 0; #10;

        coin_10 = 1; #20;
        coin_10 = 0;
        sel_10 = 1; #10;
        sel_10 = 0; #10;

        coin_10 = 1; #10;
        coin_10 = 0;
        sel_20 = 1; #10;
        sel_20 = 0;
        coin_10 = 1; #10;
        coin_10 = 0;
        sel_20 = 1; #10;
        sel_20 = 0; #10;

        coin_10 = 1; #10;
        coin_10 = 0;
        coin_5 = 1; #10;
        coin_5 = 0;
        coin_10 = 1; #10;
        coin_10 = 0;
        coin_5 = 1; #10;
        coin_5 = 0;
        coin_5 = 1; #10;
        coin_5 = 0; #10;

        cancel = 1; #10;
        cancel = 0; #10;

        coin_5 = 1; #10;
        coin_5 = 0;
        sel_15 = 1; #10;
        sel_15 = 0;
        cancel = 1; #10;
        cancel = 0; #10;

        $finish;
end
endmodule
