`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Rajith Senaratna
// Create Date: 09/27/2025 
// Module Name: top
// Project Name: 4 bit full adder
// Target Devices: Arty S7 - 50
//Description:  This project will use four , 1 bit full adders to create a 4 bit adder and will demonstrate using Arty S7- 50 board.
//////////////////////////////////////////////////////////////////////////////////
module top(
    input clk, reset_n,
    input  [3:0] A,    
    input  [3:0] B,    
    output [3:0] sum, 
    output cout,
    output tx
    );
    
    wire reset = ~reset_n;   // invert so reset = 1 when button pressed (In Arty S7 -50, reset button is active low )
    wire cin = 1'b0;  // There is not enough buttons or switches to map, so made carry- in fixed 
    wire uart_busy; // this will stay active high while uart is transmitting a bit
    reg start_tx = 0; // uart_tx transmition starting pulse
    reg [7:0] tx_data = 8'b00000000;// this sends a bit to the uart that needs to be transmitted
    reg [3:0] last_sum = 0;
    reg last_cout = 0;  
    
    
    // Instantiate the 4-bit adder
    fourBitFullAdder uut (
        .A(A),
        .B(B),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );
    
    // Instantiate UART transmitter
    uart_tx uart_trans(
        .clk(clk),
        .rst(reset),
        .data(tx_data),
        .start_bit(start_tx),
        .tx(tx),
        .busy(uart_busy)
    );
   
   // This function takes 4 bit binary number and convert it to
   // an ascii character. Putty only shows ascii values as outputs. 
   function [7:0] to_hex_ascii(input [3:0] fourbitBinaryNumber);
        case(fourbitBinaryNumber)
            4'h0: to_hex_ascii = "0";
            4'h1: to_hex_ascii = "1";
            4'h2: to_hex_ascii = "2";
            4'h3: to_hex_ascii = "3";
            4'h4: to_hex_ascii = "4";
            4'h5: to_hex_ascii = "5";
            4'h6: to_hex_ascii = "6";
            4'h7: to_hex_ascii = "7";
            4'h8: to_hex_ascii = "8";
            4'h9: to_hex_ascii = "9";
            4'hA: to_hex_ascii = "A";
            4'hB: to_hex_ascii = "B";
            4'hC: to_hex_ascii = "C";
            4'hD: to_hex_ascii = "D";
            4'hE: to_hex_ascii = "E";
            4'hF: to_hex_ascii = "F";
        endcase
    endfunction
   //-------FSM for output in Putty Terminal---------------------------------
   //Important: We need to use two clock cycles when sending a bit. At first cycles we update the tx_data. Then in the next clock cycle
   // we give the start pulse. Otherwise tx will have garbage values becuase there isn't enough time to update the correct tx bit.
   
   (* fsm_encoding = "user" *) //This will keep vivado out from auto-optimizing output FSM
    reg [5:0] state = 0;

    always @(posedge clk) begin
    if(uart_busy)begin
    start_tx <= 0; // when uart is busy we need to keep starting pulse low.
    end
    if (reset) begin
        state <= 0;
        last_sum <= 0;
        last_cout <= 0;
    end else if (!uart_busy) begin // this will keep FSM frozen until uart is ready accept a bit
        case(state)
            0: begin 
                if ((sum != last_sum) || (cout != last_cout)) begin 
                // we will output a new value only if we have a new sum or new cout.
                    last_sum  <= sum;
                    last_cout <= cout;
                    state <= 1; 
                end else state <= 0;
            end

            // --- Print A= ---
            1: begin tx_data <= "A"; start_tx <= 1; state <= 2; end
            2: begin tx_data <= "="; state <= 3; end
            3: begin start_tx <= 1; state <= 4; end
            4: begin tx_data <= to_hex_ascii(A[3:0]); state <= 5; end
            5: begin start_tx <= 1; state <= 6; end
            6: begin tx_data <= 8'h0D; state <= 7; end
            7: begin start_tx <= 1; state <= 8; end
            8: begin tx_data <= "\n"; state <= 9; end
            9: begin start_tx <= 1; state <= 10; end
            
            // --- Print B= ---
            10: begin tx_data <= "B"; state <=11; end
            11: begin start_tx <= 1; state <= 12; end
            12: begin tx_data <= "="; state <= 13; end
            13: begin start_tx <= 1; state <= 14; end
            14: begin tx_data <= to_hex_ascii(B[3:0]); state <= 15; end
            15: begin start_tx <= 1; state <= 16; end
            16: begin tx_data <= 8'h0D; state <= 17; end
            17: begin start_tx <= 1; state <= 18; end
            18: begin tx_data <= "\n"; state <= 19; end
            19: begin start_tx <= 1; state <= 20; end
            
            // --- Print SUM= ---
            20: begin tx_data <= "S"; state <= 21; end
            21: begin start_tx <= 1; state <= 22; end
            22: begin tx_data <= "U"; state <= 23; end
            23: begin start_tx <= 1; state <= 24; end
            24: begin tx_data <= "M"; state <= 25; end
            25: begin start_tx <= 1; state <= 26; end
            26: begin tx_data <= "="; state <= 27; end
            27: begin start_tx <= 1; state <= 28; end
            28: begin tx_data <= to_hex_ascii(sum[3:0]); state <= 29; end
            29: begin start_tx <= 1; state <= 30; end
            30: begin tx_data <= 8'h0D; state <= 31; end
            31: begin start_tx <= 1; state <= 32; end
            32: begin tx_data <= "\n"; state <= 33; end
            33: begin start_tx <= 1; state <= 34; end

            // --- Print CARRY= ---
            34: begin tx_data <= "C"; state <= 35; end
            35: begin start_tx <= 1; state <= 36; end
            36: begin tx_data <= "A"; state <= 37; end
            37: begin start_tx <= 1; state <= 38; end
            38: begin tx_data <= "R"; state <= 39; end
            39: begin start_tx <= 1; state <= 40; end
            40: begin tx_data <= "R"; state <= 41; end
            41: begin start_tx <= 1; state <= 42; end
            42: begin tx_data <= "Y"; state <= 43; end
            43: begin start_tx <= 1; state <= 44; end
            44: begin tx_data <= "="; state <= 45; end
            45: begin start_tx <= 1; state <= 46; end
            46: begin tx_data <= to_hex_ascii({3'b000,cout});state <= 47; end
            47: begin start_tx <= 1; state <= 48; end
            48: begin tx_data <= 8'h0D; state <= 49; end
            49: begin start_tx <= 1; state <= 50; end
            50: begin tx_data <= "\n"; state <= 51; end
            51: begin start_tx <= 1; state <= 52; end
            52: begin tx_data <= "\n"; state <= 53; end
            53: begin start_tx <= 1; state <= 0; end
        endcase
    end
end
endmodule
