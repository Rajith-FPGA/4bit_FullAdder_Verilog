`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////// 
// Engineer: Rajith Senaratna 
// Create Date: 09/27/2025 07:09:05 PM
// Module Name: tb_top
// Project Name: 4 bit full Adder
// Target Devices: Arty S7 50
//////////////////////////////////////////////////////////////////////////////////


module tb_top;
    reg rst = 0;
    reg clk = 1;
    reg [3:0] A = 0;
    reg [3:0] B = 0;
    wire [3:0] sum;
    wire cout;
    wire tx;

    top uut(
        .clk(clk),
        .reset_n(rst),
        .A(A),
        .B(B),
        .sum(sum),
        .cout(cout),
        .tx(tx)
    );

    // 100 MHz clock
    always #5 clk = ~clk;

    initial begin
        rst = 0;
        #100
        rst = 1;
        #20
        A = 4; B = 3;
        #2270000;
        A = 3; B = 5; 
        #2270000;
        A = 7; B = 7; 
        #2270000;
        A = 15; B = 15; 
        #2270000;
        A = 15; B = 0; 
        #2270000;
        A = 0; B = 0; 
        #2270000;
        $finish;
    end
endmodule
