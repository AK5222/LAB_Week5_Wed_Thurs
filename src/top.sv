module top (
    /** Input Ports */
    input  CLK, //FPGA's clocck

    /** Output Ports */
    output LCD_CLK, //LCD clock. 
    output LCD_DEN,
    output [4:0] LCD_R,
    output [5:0] LCD_G,
    output [4:0] LCD_B
);

/** Logic */


// lcd clk has the same as fpga clk
assign LCD_CLK = CLK;


logic [9:0] x_count;
logic [8:0] y_count; 

// horizontal counter
always_ff @(posedge CLK) begin
    if (x_count == 10'd524) begin
        x_count <= 10'd0;
        if (y_count == 9'd284)
            y_count <= 9'd0;
        else
            y_count <= y_count + 1;
    end else begin
        x_count <= x_count + 1;
    end
end

assign LCD_DEN = (x_count < 10'd480) && (y_count < 9'd272);

// Red = x 0-159, Green = x 160-319, Blue = x 320-479

always_comb begin
    if (!LCD_DEN) begin
        // In buffer region, output black
        LCD_R = 5'd0;
        LCD_G = 6'd0;
        LCD_B = 5'd0;
    end else if (x_count < 10'd160) begin
        // Red section
        LCD_R = 5'd31;
        LCD_G = 6'd0;
        LCD_B = 5'd0;
    end else if (x_count < 10'd320) begin
        // Green section
        LCD_R = 5'd0;
        LCD_G = 6'd63;
        LCD_B = 5'd0;
    end else begin
        // Blue section
        LCD_R = 5'd0;
        LCD_G = 6'd0;
        LCD_B = 5'd31;
    end
end

endmodule


