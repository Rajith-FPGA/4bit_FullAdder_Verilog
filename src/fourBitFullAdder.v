`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Rajith Senaratna
// Create Date: 09/16/2025 02:52:04 PM
// Design Name: 
// Module Name: fourBitFullAdder
//////////////////////////////////////////////////////////////////////////////////
module fourBitFullAdder(
    input [3:0] A, B,
    input cin,
    output [3:0] sum,
    output cout
    );
    
    wire c1, c2, c3;// These wires will take carryouts to next one bit adder
    
    oneBitAdder A1(
    .a(A[0]),
    .b(B[0]),
    .cin(cin),
    .sum(sum[0]),
    .cout(c1)
    );
    
     oneBitAdder A2(
    .a(A[1]),
    .b(B[1]),
    .cin(c1),
    .sum(sum[1]),
    .cout(c2)
    );
    
     oneBitAdder A3(
    .a(A[2]),
    .b(B[2]),
    .cin(c2),
    .sum(sum[2]),
    .cout(c3)
    );
    
     oneBitAdder A4(
    .a(A[3]),
    .b(B[3]),
    .cin(c3),
    .sum(sum[3]),
    .cout(cout)
    );
endmodule
