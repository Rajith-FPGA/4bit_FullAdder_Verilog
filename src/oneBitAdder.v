`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Rajith Senaratna
// Create Date: 09/16/2025 02:36:37 PM
// Design Name: 4 bit full adder
// Module Name: oneBitAdder
// Target Devices: Arty S7 -50
//////////////////////////////////////////////////////////////////////////////////
module oneBitAdder(
    input a, b, cin,
    output sum, cout
    );
    
    //assigning values
    //using concatenation here to create a 2 bit bus
    //LSB will take sum, MSB will take the carry out
    assign {cout, sum} = a+b+cin;
    
endmodule
