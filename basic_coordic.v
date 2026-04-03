module basic_coordic(
    input  wire        clk,
    input  wire        rst,
    input  wire signed [15:0] z0,   // angle
    output reg  signed [15:0] sin,
    output reg  signed [15:0] cos
);
    integer i;
    reg signed [15:0] x, y;
    reg signed [17:0] z;
    reg signed [17:0] atan_table [0:15];

    initial begin
        // radian * 2^14
        atan_table[0]  = 18'd12867;
        atan_table[1]  = 18'd7596;
        atan_table[2]  = 18'd4013;
        atan_table[3]  = 18'd2037;
        atan_table[4]  = 18'd1021;
        atan_table[5]  = 18'd511;
        atan_table[6]  = 18'd256;
        atan_table[7]  = 18'd128;
        atan_table[8]  = 18'd64;
        atan_table[9]  = 18'd32;
        atan_table[10] = 18'd16;
        atan_table[11] = 18'd8;
        atan_table[12] = 18'd4;
        atan_table[13] = 18'd2;
        atan_table[14] = 18'd1;
        atan_table[15] = 18'd0;
    end

    always @(posedge clk) begin
        if (rst) begin
            x <= 16'sd19998;
            y <= 16'sd0;
            z <= z0;
            i <= 0;
        end else if (i < 16) begin
            if (z >= 0) begin
                x <= x - (y >>> i);
                y <= y + (x >>> i);
                z <= z - atan_table[i];
            end else begin
                x <= x + (y >>> i);
                y <= y - (x >>> i);
                z <= z + atan_table[i];
            end
            i <= i + 1;
        end else begin
            cos <= x;
            sin <= y;
        end
    end
endmodule
