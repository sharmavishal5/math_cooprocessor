module coordic2(
    input clk,
    input rst,
    input  signed [15:0] x, y,
    output reg signed [15:0] xr, yr,
    output reg signed [17:0] theta
);
    integer i;
    reg signed [15:0] xp, yp;
    reg signed [17:0] thetap;
    reg signed [17:0] atan_table [0:15];

    initial begin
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
            xp     <= x;
            yp     <= y;
            thetap <= 0;
            i      <= 0;
        end else if (i < 16) begin
            if (yp >= 0) begin
                xp     <= xp + (yp >>> i);
                yp     <= yp - (xp >>> i);
                thetap <= thetap + atan_table[i];
            end else begin
                xp     <= xp - (yp >>> i);
                yp     <= yp + (xp >>> i);
                thetap <= thetap - atan_table[i];
            end
            i <= i + 1;
        end else begin
            xr    <= xp;
            yr    <= yp;
            theta <= thetap;
        end
    end

endmodule


