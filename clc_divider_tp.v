`timescale 1ns/1ps

module clk_divider_tb;

    reg  clk;
    reg  rst_n;
    wire out_clk;

   
    clk_divider #(
        .division(2)
    ) uut (
        .clk(clk),
        .rst_n(rst_n),
        .out_clk(out_clk)
    );

    
    always #5 clk = ~clk;

    initial begin
        
        clk   = 0;
        rst_n = 1;

        #2;
        rst_n = 0;
        #10;
        rst_n = 1;

        #100;
        $stop;
    end

endmodule
