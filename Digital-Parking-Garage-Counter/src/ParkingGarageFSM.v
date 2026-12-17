`timescale 1ns / 1ps

module ParkingGarageFSM(
    input  logic       clk,
    input  logic       rst,
    input  logic       enter_pulse,
    input  logic       exit_pulse,

    output logic [3:0] count,
    output logic       available,
    output logic       full
);

    typedef enum logic [3:0] {
        S0 = 4'd0,
        S1 = 4'd1,
        S2 = 4'd2,
        S3 = 4'd3,
        S4 = 4'd4,
        S5 = 4'd5,
        S6 = 4'd6,
        S7 = 4'd7,
        S8 = 4'd8,
        S9 = 4'd9
    } state_t;

    state_t state;
    state_t next_state;

    always_ff @(posedge clk) begin
        if (rst)
            state <= S0;
        else
            state <= next_state;
    end

    always_comb begin

        next_state = state;

        case (state)

            S0: begin
                if (enter_pulse && !exit_pulse)
                    next_state = S1;
            end

            S1: begin
                if (enter_pulse && !exit_pulse)
                    next_state = S2;
                else if (exit_pulse && !enter_pulse)
                    next_state = S0;
            end

            S2: begin
                if (enter_pulse && !exit_pulse)
                    next_state = S3;
                else if (exit_pulse && !enter_pulse)
                    next_state = S1;
            end

            S3: begin
                if (enter_pulse && !exit_pulse)
                    next_state = S4;
                else if (exit_pulse && !enter_pulse)
                    next_state = S2;
            end

            S4: begin
                if (enter_pulse && !exit_pulse)
                    next_state = S5;
                else if (exit_pulse && !enter_pulse)
                    next_state = S3;
            end

            S5: begin
                if (enter_pulse && !exit_pulse)
                    next_state = S6;
                else if (exit_pulse && !enter_pulse)
                    next_state = S4;
            end

            S6: begin
                if (enter_pulse && !exit_pulse)
                    next_state = S7;
                else if (exit_pulse && !enter_pulse)
                    next_state = S5;
            end

            S7: begin
                if (enter_pulse && !exit_pulse)
                    next_state = S8;
                else if (exit_pulse && !enter_pulse)
                    next_state = S6;
            end

            S8: begin
                if (enter_pulse && !exit_pulse)
                    next_state = S9;
                else if (exit_pulse && !enter_pulse)
                    next_state = S7;
            end

            S9: begin
                if (exit_pulse && !enter_pulse)
                    next_state = S8;
            end

            default:
                next_state = S0;

        endcase
    end

    assign count = state;

    assign full = (state == S9);

    assign available = !full;

endmodule