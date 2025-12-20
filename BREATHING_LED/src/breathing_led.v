module breathing_led(
    input clk,       
    output [15:0] led
    );

    reg [15:0] pwm_cnt = 0;      
    reg [15:0] duty_cycle = 0;   
    reg [17:0] slow_cnt = 0;     
    reg increasing = 1;          

    localparam [15:0] STEP = 250; 

    assign led = {16{(pwm_cnt < duty_cycle) ? 1'b1 : 1'b0}};

    always @(posedge clk) begin
        pwm_cnt <= pwm_cnt + 1; 
        slow_cnt <= slow_cnt + 1; 
        
        if (slow_cnt == 0) begin
            if (increasing) begin
               
                if (duty_cycle < (16'hFFFF - STEP)) begin
                    duty_cycle <= duty_cycle + STEP;
                end else begin
                    duty_cycle <= 16'hFFFF; 
                    increasing <= 0;
                end
            end else begin
                if (duty_cycle > STEP) begin
                    duty_cycle <= duty_cycle - STEP;
                end else begin
                    duty_cycle <= 0;
                    increasing <= 1;
                end
            end
        end
    end
endmodule