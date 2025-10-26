`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Rajith Senaratna
// Create Date: 09/27/2025 
// Module Name: uart_tx
// Project Name: 4 bit full adder
// Target Devices: Arty S7 - 50
//////////////////////////////////////////////////////////////////////////////////

module uart_tx #(
    parameter CLK_FR = 100_000_000,      // 100 MHz
    parameter BAUD_RATE = 115200
)(
    input clk,
    input rst,
    input [7:0] data,
    input start_bit,
    output reg tx = 1'b1,  // UART idle high
    output reg busy = 0
);

    localparam integer BIT_PERIOD = CLK_FR / BAUD_RATE;

    
    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state = IDLE;

    reg [15:0] clk_cnt = 0;
    reg [2:0] bit_idx = 0;       // 0-7 for 8 data bits
    reg [7:0] shift_reg = 0;

    always @(posedge clk) begin
        if(rst)begin
            state <= IDLE;
            tx        <= 1'b1;
            busy      <= 0;
            clk_cnt   <= 0;
            bit_idx   <= 0;
            shift_reg <= 0;
        end else begin
        case (state)
            IDLE: begin
                tx <= 1'b1;
                busy <= 0;
                clk_cnt <= 0;
                bit_idx <= 0;

                if (start_bit) begin
                    shift_reg <= data;
                    state <= START;
                    busy <= 1;
                end else begin 
                    state <= IDLE;
                    busy <= 0;
                end    
            end

            START: begin
                tx <= 1'b0; // start bit
                if (clk_cnt < BIT_PERIOD-1) begin
                    clk_cnt <= clk_cnt + 1;
                    state <= START;
                end    
                else begin
                    clk_cnt <= 0;
                    state <= DATA;
                end
            end

            DATA: begin
                tx <= shift_reg[bit_idx];
                if (clk_cnt < BIT_PERIOD-1) begin
                    clk_cnt <= clk_cnt + 1;
                    state <= DATA;
                end    
                else begin
                    clk_cnt <= 0;
                    if (bit_idx < 7)begin
                        bit_idx <= bit_idx + 1;
                        state <= DATA;
                       
                    end else begin
                         bit_idx <= 0;
                         state <= STOP;
                    end    
                end
            end

            STOP: begin
                tx <= 1'b1; // stop bit
                if (clk_cnt < BIT_PERIOD-1) begin
                    clk_cnt <= clk_cnt + 1;
                    state <= STOP;
                end else begin
                    clk_cnt <= 0;
                    state <= IDLE;
                end
            end
        
        endcase
    end
   end
endmodule
