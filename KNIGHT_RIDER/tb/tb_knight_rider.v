`timescale 1ns / 1ps

module tb_knight_rider;
    reg clk;
    wire [15:0] led;

    knight_rider uut (
        .clk(clk), 
        .led(led)
    );

    // Simülasyonda hareketi hızlı görmek için 
    // "delay_cnt" genişliğini geçici olarak [3:0] yapmanız önerilir.
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
endmodule