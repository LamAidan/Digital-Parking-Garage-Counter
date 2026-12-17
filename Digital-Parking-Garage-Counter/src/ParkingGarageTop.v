`timescale 1ns / 1ps

module ParkingGarageTop(
    input  logic        clk,
    input  logic        btnC,
    input  logic        btnD,
    input  logic        btnU,

    output logic [15:0] led,
    output logic [6:0]  seg,
    output logic [3:0]  an,
    output logic        dp
);

    logic rst_sync1;
    logic rst_sync2;

    always_ff @(posedge clk) begin
        rst_sync1 <= btnU;
        rst_sync2 <= rst_sync1;
    end


    logic enter_pulse;
    logic exit_pulse;

    ButtonOnePulse enter_button (
        .clk(clk),
        .rst(rst_sync2),
        .btn_in(btnC),
        .pulse(enter_pulse)
    );

    ButtonOnePulse exit_button (
        .clk(clk),
        .rst(rst_sync2),
        .btn_in(btnD),
        .pulse(exit_pulse)
    );


    logic [3:0] count;
    logic [3:0] remaining;

    logic available;
    logic full;

    ParkingGarageFSM garage (
        .clk(clk),
        .rst(rst_sync2),

        .enter_pulse(enter_pulse),
        .exit_pulse(exit_pulse),

        .count(count),
        .available(available),
        .full(full)
    );


    assign remaining = 4'd9 - count;


    assign led[0] = (count >= 4'd1);
    assign led[1] = (count >= 4'd2);
    assign led[2] = (count >= 4'd3);
    assign led[3] = (count >= 4'd4);
    assign led[4] = (count >= 4'd5);
    assign led[5] = (count >= 4'd6);
    assign led[6] = (count >= 4'd7);
    assign led[7] = (count >= 4'd8);
    assign led[8] = (count >= 4'd9);


    assign led[9]  = available;
    assign led[10] = full;
    assign led[11] = (count == 4'd0);


    logic entry_confirmed;
    logic exit_confirmed;

    logic entry_denied;
    logic exit_denied;

    logic [27:0] flash_timer;

    localparam logic [27:0] FLASH_TIME =
        28'd50_000_000;

    localparam logic [27:0] DENIED_TIME =
        28'd200_000_000;


    always_ff @(posedge clk) begin


        if (rst_sync2) begin

            entry_confirmed <= 1'b0;
            exit_confirmed  <= 1'b0;

            entry_denied    <= 1'b0;
            exit_denied     <= 1'b0;

            flash_timer <= 28'd0;

        end


        else if (enter_pulse && !exit_pulse) begin

            entry_confirmed <= available;
            entry_denied    <= full;

            exit_confirmed  <= 1'b0;
            exit_denied     <= 1'b0;

            if (full)
                flash_timer <= DENIED_TIME;

            else
                flash_timer <= FLASH_TIME;

        end


        else if (exit_pulse && !enter_pulse) begin

            exit_confirmed <= (count != 4'd0);
            exit_denied    <= (count == 4'd0);

            entry_confirmed <= 1'b0;
            entry_denied    <= 1'b0;

            flash_timer <= FLASH_TIME;

        end


        else if (flash_timer > 28'd1) begin

            flash_timer <= flash_timer - 1'b1;

        end


        else begin

            flash_timer <= 28'd0;

            entry_confirmed <= 1'b0;
            exit_confirmed  <= 1'b0;

            entry_denied    <= 1'b0;
            exit_denied     <= 1'b0;

        end

    end


    assign led[12] = entry_confirmed;

    assign led[13] = exit_confirmed;

    assign led[14] = entry_denied & flash_timer[24];

    assign led[15] = exit_denied;


    SevenSegmentDisplay display (
        .clk(clk),
        .rst(rst_sync2),

        .occupied(count),
        .remaining(remaining),

        .denied(entry_denied),

        .seg(seg),
        .an(an),
        .dp(dp)
    );

endmodule


module ButtonOnePulse(
    input  logic clk,
    input  logic rst,
    input  logic btn_in,

    output logic pulse
);

    logic btn_sync1;
    logic btn_sync2;

    logic [19:0] debounce_count;

    logic btn_debounced;
    logic btn_previous;


    always_ff @(posedge clk) begin

        if (rst) begin

            btn_sync1      <= 1'b0;
            btn_sync2      <= 1'b0;

            debounce_count <= 20'd0;

            btn_debounced  <= 1'b0;
            btn_previous   <= 1'b0;

        end

        else begin


            btn_sync1 <= btn_in;
            btn_sync2 <= btn_sync1;


            if (btn_sync2 == btn_debounced) begin

                debounce_count <= 20'd0;

            end

            else begin

                if (&debounce_count) begin

                    btn_debounced <= btn_sync2;
                    debounce_count <= 20'd0;

                end

                else begin

                    debounce_count <=
                        debounce_count + 1'b1;

                end

            end

            btn_previous <= btn_debounced;

        end

    end


    assign pulse =
        btn_debounced & ~btn_previous;

endmodule


module SevenSegmentDisplay(
    input  logic       clk,
    input  logic       rst,

    input  logic [3:0] occupied,
    input  logic [3:0] remaining,

    input  logic       denied,

    output logic [6:0] seg,
    output logic [3:0] an,
    output logic       dp
);

    logic [17:0] refresh_counter;

    logic [1:0] digit_select;
    logic [3:0] digit_value;


    always_ff @(posedge clk) begin

        if (rst)
            refresh_counter <= 18'd0;

        else
            refresh_counter <=
                refresh_counter + 1'b1;

    end

    assign digit_select = refresh_counter[17:16];


    always_comb begin

        dp = 1'b1;

        case (digit_select)

            2'b00: begin
                an = 4'b1110;
                digit_value = remaining;
            end


            2'b01: begin
                an = 4'b1101;
                digit_value = 4'd0;
            end


            2'b10: begin
                an = 4'b1011;
                digit_value = occupied;

                dp = 1'b0;
            end


            2'b11: begin
                an = 4'b0111;
                digit_value = 4'd0;
            end


            default: begin
                an = 4'b1111;
                digit_value = 4'd0;
            end

        endcase


        if (denied)
            dp = 1'b1;

    end

    always_comb begin


        if (denied) begin

            case (digit_select)

                2'b00: seg = 7'b0010001;

                2'b01: seg = 7'b0101011;

                2'b10: seg = 7'b0000110;

                2'b11: seg = 7'b0100001;

                default:
                    seg = 7'b1111111;

            endcase

        end


        else begin

            case (digit_value)

                4'd0: seg = 7'b1000000;
                4'd1: seg = 7'b1111001;
                4'd2: seg = 7'b0100100;
                4'd3: seg = 7'b0110000;
                4'd4: seg = 7'b0011001;
                4'd5: seg = 7'b0010010;
                4'd6: seg = 7'b0000010;
                4'd7: seg = 7'b1111000;
                4'd8: seg = 7'b0000000;
                4'd9: seg = 7'b0010000;

                default:
                    seg = 7'b1111111;

            endcase

        end

    end

endmodule