module scrolling_text(
    input clk,             
    input rst,             
    output reg [3:0] an,   
    output reg [6:0] seg   
    );

    localparam MSG_LEN = 12; 

    reg [6:0] message_mem [0:MSG_LEN-1];


    initial begin
        message_mem[0]  = 7'b1111001; // I 
        message_mem[1]  = 7'b0010010; // S 
        message_mem[2]  = 7'b0000110; // E 
        message_mem[3]  = 7'b1001110; // r 
        message_mem[4]  = 7'b0001000; // A 
        message_mem[5]  = 7'b1110111; // _ 
        message_mem[6]  = 7'b0000111; // t 
        message_mem[7]  = 7'b0000110; // E
        message_mem[8]  = 7'b1000110; // C
        message_mem[9]  = 7'b0001001; // H
        message_mem[10] = 7'b1111111; // (Boşluk 1)
        message_mem[11] = 7'b1111111; // (Boşluk 2)
    end

    reg [26:0] scroll_timer = 0;  
    reg [18:0] refresh_timer = 0; 
    
    reg [3:0] start_index = 0;    
    reg [1:0] active_digit = 0;   

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            scroll_timer <= 0;
            start_index <= 0;
        end else begin
            if (scroll_timer >= 30000000) begin 
                scroll_timer <= 0;
                if (start_index == MSG_LEN - 1)
                    start_index <= 0;
                else
                    start_index <= start_index + 1;
            end else begin
                scroll_timer <= scroll_timer + 1;
            end
        end
    end

    always @(posedge clk or posedge rst) begin
        if(rst)
            refresh_timer <= 0;
        else
            refresh_timer <= refresh_timer + 1;
    end

    always @(*) begin
        active_digit = refresh_timer[18:17]; 
        
        case(active_digit)
            2'b00: an = 4'b1110; // Digit 0 (En sağ)
            2'b01: an = 4'b1101; 
            2'b10: an = 4'b1011; 
            2'b11: an = 4'b0111; // Digit 3 (En sol)
        endcase
    end

    reg [3:0] char_index;
    
    always @(*) begin
        case(active_digit)
            2'b11: char_index = (start_index + 0) % MSG_LEN;
            2'b10: char_index = (start_index + 1) % MSG_LEN;
            2'b01: char_index = (start_index + 2) % MSG_LEN;
            2'b00: char_index = (start_index + 3) % MSG_LEN;
        endcase
        
        seg = message_mem[char_index];
    end

endmodule