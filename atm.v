`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.06.2026 14:04:13
// Design Name: 
// Module Name: atm
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module atm_fsm(
    input clk,
    input reset,
    input card_insert,
    input amount_enter,
    input [3:0] pin,
    input [1:0] option,
    input [15:0] amount,
    output reg cash_out,
    output reg error,
    output reg [15:0] balance_display,
    output [3:0] state_out,
    input pin_enter
    );
    reg [3:0] state, next_state;
reg [3:0] stored_pin;
reg [15:0] balance;
reg [1:0] attempt;

assign state_out = state;

parameter S0 = 4'd0,   // IDLE
          S1 = 4'd1,   // ENTER_PIN
          S2 = 4'd2,   // VERIFY_PIN
          S3 = 4'd3,   // MENU
          S4 = 4'd4,   // BALANCE
          S5 = 4'd5,   // ENTER_AMOUNT
          S6 = 4'd6,   // CHECK_BALANCE
          S7 = 4'd7,   // DISPENSE
          S8 = 4'd8,   // ERROR
          S9 = 4'd9;   // EXIT

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        state <= S0;
        stored_pin <= 4'd5;
        balance <= 16'd5000;
        attempt <= 0;
        cash_out <= 0;
        error <= 0;
        balance_display <= 0;
    end
    else
    begin
        state <= next_state;

        cash_out <= 0;
        error <= 0;

        case(state)

            S2:
            begin
                if(pin == stored_pin)
                    attempt <= 0;
                else
                    attempt <= attempt + 1;
            end

            S4:
            begin
                balance_display <= balance;
            end

            S7:
            begin
                balance <= balance - amount;
                cash_out <= 1;
            end

            S8:
            begin
                error <= 1;
            end

        endcase
    end
end

always @(*)
begin
    case(state)

        S0:
        begin
            if(card_insert)
                next_state = S1;
            else
                next_state = S0;
        end

        S1:
        begin
            if(pin_enter)
                next_state = S2;
            else
                next_state = S1;
        end

        S2:
        begin
            if(pin == stored_pin)
                next_state = S3;
            else if(attempt >= 2)
                next_state = S9;
            else
                next_state = S8;
        end

        S3:
        begin
            if(option == 2'b01)
                next_state = S4;
            else if(option == 2'b10)
                next_state = S5;
            else if(option == 2'b11)
                next_state = S9;
            else
                next_state = S3;
        end

        S4:
            next_state = S9;

        S5:
        begin
            if(amount_enter)
                next_state = S6;
            else
                next_state = S5;
        end

        S6:
        begin
            if(balance >= amount)
                next_state = S7;
            else
                next_state = S8;
        end

        S7:
            next_state = S9;

        S8:
        begin
            if(attempt >= 3)
                next_state = S9;
            else
                next_state = S1;
        end

        S9:
            next_state = S0;

        default:
            next_state = S0;

    endcase
end


endmodule
