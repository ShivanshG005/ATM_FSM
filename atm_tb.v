`timescale 1ns / 1ps

module atm_tb;

reg clk, reset;
reg card_insert, pin_enter, amount_enter;
reg [3:0] pin;
reg [1:0] option;
reg [15:0] amount;

wire cash_out;
wire error;
wire [15:0] balance_display;
wire [3:0] state_out;

atm_fsm dut(
    .clk(clk),
    .reset(reset),
    .card_insert(card_insert),
    .pin_enter(pin_enter),
    .amount_enter(amount_enter),
    .pin(pin),
    .option(option),
    .amount(amount),
    .cash_out(cash_out),
    .error(error),
    .balance_display(balance_display),
    .state_out(state_out)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;
    card_insert = 0;
    pin_enter = 0;
    amount_enter = 0;
    pin = 0;
    option = 0;
    amount = 0;

    #10 reset = 0;

    // Case 1 : Correct PIN + Balance Check
    #10 card_insert = 1;
    #10 pin = 5; pin_enter = 1;
    #10 pin_enter = 0;
    #20 option = 2'b01;

    // Case 2 : Correct PIN + Withdraw
    #50 card_insert = 1;
    #10 pin = 5; pin_enter = 1;
    #10 pin_enter = 0;
    #20 option = 2'b10;
    #10 amount = 1000; amount_enter = 1;
    #10 amount_enter = 0;

    // Case 3 : Wrong PIN
    #50 card_insert = 1;
    #10 pin = 3; pin_enter = 1;
    #10 pin_enter = 0;

    // Case 4 : Insufficient Balance
    #50 card_insert = 1;
    #10 pin = 5; pin_enter = 1;
    #10 pin_enter = 0;
    #20 option = 2'b10;
    #10 amount = 7000; amount_enter = 1;
    #10 amount_enter = 0;

    #100 $stop;

end

endmodule