`timescale 1ns / 1ps

module tb_breathing_led;
    reg clk;
    wire [0:0] led;

    breathing_led uut (
        .clk(clk), 
        .led(led)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk; 
    end
endmodule