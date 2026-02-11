`timescale 1ns / 1ps
module button_debouncer(
        input       clk,
        input       reset_n,
        input       button_in,
        output reg  button_out
    );
    
    
    reg [15:0]cnt;
    reg button_in_sync,button_in_sync1;
    reg button_state;
    
    always@(posedge clk or negedge reset_n)begin
        if(!reset_n)begin
            button_in_sync  <= 1'b0;
            button_in_sync1 <= 1'b0;
        end
        else begin
            button_in_sync  <= button_in;
            button_in_sync1 <= button_in_sync;
        end
    end
    
    always@(posedge clk or negedge reset_n)begin
        if(!reset_n)begin
            button_state <= 1'b0;
            button_out   <= 1'b0;
            cnt          <= 16'b0;
        end
        else if(button_in_sync1 == button_state)begin
            cnt <= 16'b0;
        end
        else begin
            cnt <= cnt + 1;
            if(cnt == 16'hffff)begin
                button_state  <= button_in_sync1;
                button_out    <= button_in_sync1;
            end
        end
    end
    
endmodule
