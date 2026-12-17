`timescale 1ns / 1ps

module ParkingGarageTB;

    logic clk;
    logic rst;

    logic enter_pulse;
    logic exit_pulse;

    logic [3:0] count;
    logic available;
    logic full;


    ParkingGarageFSM uut (
        .clk(clk),
        .rst(rst),

        .enter_pulse(enter_pulse),
        .exit_pulse(exit_pulse),

        .count(count),
        .available(available),
        .full(full)
    );


    initial begin
        clk = 0;

        forever #5 clk = ~clk;
    end

    task automatic event_test(
        input logic enter_test,
        input logic exit_test,
        input logic [3:0] expected_count
    );

        begin

            @(negedge clk);

            enter_pulse = enter_test;
            exit_pulse  = exit_test;

            @(posedge clk);
            #1;

            assert (count == expected_count)
                else $error(
                    "COUNT ERROR: expected %0d, got %0d",
                    expected_count,
                    count
                );

            if (expected_count == 4'd9) begin

                assert (full == 1'b1)
                    else $error("FULL LED ERROR");

                assert (available == 1'b0)
                    else $error("AVAILABLE LED ERROR");

            end

            else begin

                assert (full == 1'b0)
                    else $error("FULL LED ERROR");

                assert (available == 1'b1)
                    else $error("AVAILABLE LED ERROR");

            end

            enter_pulse = 1'b0;
            exit_pulse  = 1'b0;

        end

    endtask


    initial begin

        rst         = 1'b1;
        enter_pulse = 1'b0;
        exit_pulse  = 1'b0;

        repeat (2) @(posedge clk);

        #1;
        rst = 1'b0;

        assert (count == 4'd0)
            else $error("RESET FAILED");


        event_test(1, 0, 4'd1);
        event_test(1, 0, 4'd2);
        event_test(1, 0, 4'd3);
        event_test(1, 0, 4'd4);
        event_test(1, 0, 4'd5);
        event_test(1, 0, 4'd6);
        event_test(1, 0, 4'd7);
        event_test(1, 0, 4'd8);
        event_test(1, 0, 4'd9);


        event_test(1, 0, 4'd9);


        event_test(0, 1, 4'd8);
        event_test(0, 1, 4'd7);
        event_test(0, 1, 4'd6);
        event_test(0, 1, 4'd5);
        event_test(0, 1, 4'd4);
        event_test(0, 1, 4'd3);
        event_test(0, 1, 4'd2);
        event_test(0, 1, 4'd1);
        event_test(0, 1, 4'd0);


        event_test(0, 1, 4'd0);


        event_test(1, 0, 4'd1);
        event_test(1, 0, 4'd2);
        event_test(1, 0, 4'd3);

        event_test(1, 1, 4'd3);


        @(negedge clk);

        rst = 1'b1;

        @(posedge clk);
        #1;

        assert (count == 4'd0)
            else $error("FINAL RESET FAILED");


        $display("=================================");
        $display("ALL PARKING GARAGE TESTS PASSED");
        $display("=================================");

        $finish;

    end

endmodule