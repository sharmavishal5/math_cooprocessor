module tb_coordic2;
    reg clk;
    reg rst;
    reg signed [15:0] x, y;
    wire signed [15:0] xr, yr;
    wire signed [17:0] theta;

    coordic2 dut (
        .clk(clk),
        .rst(rst),
        .x(x), .y(y),
        .xr(xr), .yr(yr),
        .theta(theta)
    );

    always #5 clk = ~clk;

task run_cordic2;
    input signed [15:0] xi, yi;
    integer angle_deg, mag;
    begin
        x   = xi;
        y   = yi;
        rst = 1;
        @(posedge clk); #1;
        rst = 0;
        #300;

        angle_deg = (theta * 180) / 51471;
        mag       = (xr * 10000) / 16468;

        $display("------------------------------");
        $display("Input     : x=%0d  y=%0d", xi, yi);
        $display("Angle     : %0d deg", angle_deg);
        $display("Magnitude : %0d", mag);
        $display("yr        : %0d (should be ~0)", yr);
    end
endtask
    initial begin
        clk = 0;
        rst = 1;
        #20;

        run_cordic2(100, 100);
        run_cordic2(100, 0);
        run_cordic2(50,  100);
        run_cordic2(1, 1);
        run_cordic2(10, 5);
        run_cordic2(10000, 10000);  // expect angle=45, magnitude=14142
        run_cordic2(10000, 0);      // expect angle=0,  magnitude=10000
        run_cordic2(5000,  10000);  // expect angle=63, magnitude=11180
        $display("------------------------------");
        $finish;
    end

endmodule