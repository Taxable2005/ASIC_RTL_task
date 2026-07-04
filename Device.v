`timescale 1ns / 1ps

module Device(
    input  logic [31:0] in_data,
    output logic [31:0] out_data,
    output logic in_ready,
    input  logic out_ready,
    input  logic in_valid,
    output logic out_valid,
    input  logic reset,
    input  logic clk
    );

    logic [31:0] data;

    always_comb
    begin
        if (!out_valid || out_ready ) //if the register is empty (out_valid = 0) or the data has been read (out_ready = 1) then allow new data to come in
            in_ready = 1'b1;
        else
            in_ready = 1'b0;
    end

    always_ff @(posedge clk or posedge reset)
    begin
        if (reset) // if reset clear all the data and set out_valid= 0 (as it represnts data in the device)
        begin
            data <= 32'b0;
            out_data  <= 32'b0;
            out_valid <= 1'b0;
        end
        else
        begin
            out_data <= data; // the data thats there in the device is always being given to the output line and weather to take it or not depend on next system

            if (in_valid && in_ready) // if both previous system and current sytem ready to send and recieve data respectively then let the data in
            begin
                data <= in_data;
                out_valid <= 1'b1;
            end
            else if (out_valid && out_ready)
            begin
                out_valid <= 1'b0;
            end
        end
    end

endmodule