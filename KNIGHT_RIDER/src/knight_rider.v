module knight_rider(
    input clk,
    output reg [15:0] led 
    );

    reg [22:0] delay_cnt = 0; // test için [3:0] delay_cnt yapınız !!!
    reg direction = 0;        // 0: Sola, 1: Sağa

    initial led = 16'b0000000000000111; 

    always @(posedge clk) begin
        delay_cnt <= delay_cnt + 1;

        if (delay_cnt == 0) begin
            if (direction == 0) begin // Sola Kaydır
                led <= led << 1;
                if (led[14] == 1) direction <= 1;                 
            end else begin            // Sağa Kaydır
                led <= led >> 1;
                if (led[1] == 1) direction <= 0;  
            end
        end
    end
endmodule