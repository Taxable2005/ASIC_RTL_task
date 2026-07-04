`timescale 1ns/1ps

module testbench;

logic clk;
logic reset;
logic [31:0] in_data;
logic in_valid;
logic out_ready;

logic [31:0] out_data;
logic in_ready;
logic out_valid;

Device dut(
    .in_data(in_data),
    .out_data(out_data),
    .in_ready(in_ready),
    .out_ready(out_ready),
    .in_valid(in_valid),
    .out_valid(out_valid),
    .reset(reset),
    .clk(clk)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    in_data = 0;
    in_valid = 0;
    out_ready = 0;

    #15;
    reset = 0;

    @(posedge clk);
    in_data = 32'hAAAA1111;
    in_valid = 1;
    out_ready = 1;

    @(posedge clk);
    in_valid = 0;

    repeat(2) @(posedge clk);

    @(posedge clk);
    in_data = 32'h11112222;
    in_valid = 1;

    @(posedge clk);
    in_data = 32'h33334444;

    @(posedge clk);
    in_valid = 0;

    repeat(2) @(posedge clk);

    @(posedge clk);
    out_ready = 0;
    in_data = 32'h55556666;
    in_valid = 1;

    repeat(4) @(posedge clk);

    out_ready = 1;

    @(posedge clk);
    in_valid = 0;

    repeat(3) @(posedge clk);

    @(posedge clk);
    in_valid = 0;
    out_ready = 1;

    repeat(2) @(posedge clk);

    @(posedge clk);
    in_data = 32'h77778888;
    in_valid = 1;
    out_ready = 1;

    @(posedge clk);
    in_data = 32'h9999AAAA;

    @(posedge clk);
    in_valid = 0;

    repeat(5) @(posedge clk);

    $finish;
end

initial
begin
    $monitor(
    "Time=%0t | reset=%b | in_valid=%b | in_ready=%b | out_valid=%b | out_ready=%b | in_data=%h | out_data=%h",
    $time,
    reset,
    in_valid,
    in_ready,
    out_valid,
    out_ready,
    in_data,
    out_data
    );
end

endmodule