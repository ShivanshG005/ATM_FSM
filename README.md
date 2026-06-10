# ATM_FSM

## Overview

ATM_FSM is a Verilog HDL implementation of an Automated Teller Machine (ATM) controller using a Finite State Machine (FSM). The design simulates the basic workflow of an ATM, including card insertion, PIN verification, balance inquiry, cash withdrawal, error handling, and session termination.

The project was designed and simulated using Xilinx Vivado.

## Features

* Finite State Machine (FSM) based ATM controller
* Card insertion detection
* PIN verification with limited attempts
* Balance inquiry
* Cash withdrawal
* Insufficient balance detection
* Error handling for invalid PIN entries
* Cash dispensing control
* Simulation and waveform verification

## Inputs

* `clk` : System clock
* `reset` : System reset
* `card_insert` : Indicates card insertion
* `pin_enter` : Trigger for PIN entry
* `pin[3:0]` : User-entered PIN
* `option[1:0]` : Transaction selection
* `amount_enter` : Trigger for amount entry
* `amount[15:0]` : Withdrawal amount

## Outputs

* `cash_out` : Cash dispensing signal
* `error` : Error indication signal
* `balance_display[15:0]` : Current account balance
* `state_out[3:0]` : Current FSM state

## FSM States

* 0 : IDLE
* 1 : ENTER_PIN
* 2 : VERIFY_PIN
* 3 : MENU
* 4 : BALANCE
* 5 : ENTER_AMOUNT
* 6 : CHECK_BALANCE
* 7 : DISPENSE
* 8 : ERROR
* 9 : EXIT

## Working

1. User inserts the card.
2. User enters the PIN.
3. The PIN is verified against the stored PIN.
4. If the PIN is correct, the ATM menu is displayed.
5. The user can:

   * Check account balance
   * Withdraw cash
   * Exit the session
6. For withdrawal, the entered amount is checked against the available balance.
7. If sufficient balance exists, cash is dispensed and the balance is updated.
8. Invalid PIN entries and insufficient balance conditions are handled through the ERROR state.
9. The session ends in the EXIT state and returns to IDLE.

## Simulation

The design was verified using a Verilog testbench covering:

* Correct PIN verification
* Incorrect PIN verification
* Balance inquiry
* Cash withdrawal
* Insufficient balance condition
* Error handling
* Session exit

## Tools Used

* Verilog HDL
* Xilinx Vivado
* XSim Simulator

## Simulation Waveform

![ATM FSM Waveform](atm_fsm_waveform.png)

## Project Files

* `atm_fsm.v` - ATM FSM design
* `atm_tb.v` - Testbench
* `atm_fsm_waveform.png` - Simulation waveform
* `README.md` - Project documentation

## Author

Shivansh Gautam
