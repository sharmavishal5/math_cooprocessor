module tb_coordic;
    reg clk;
    reg rst;
    reg signed [17:0] z0;
    wire signed [15:0] sin;
    wire signed [15:0] cos;

    basic_coordic dut (
        .clk(clk),
        .rst(rst),
        .z0(z0),
        .sin(sin),
        .cos(cos)
    );

    always #5 clk = ~clk;
    task run_cordic;
        input real angle_deg;
        real angle_rad;
        real sin_real, cos_real;
        begin
            angle_rad = angle_deg * 3.141592653589793 / 180.0;
            z0  = $rtoi(angle_rad * 16384.0);
            rst = 1;
            @(posedge clk); #1;
            rst = 0;
            #200;
            sin_real = $itor(sin) / 32768.0;
            cos_real = $itor(cos) / 32768.0;

            $display("------------------------------");
            $display("Angle     : %0.2f deg", angle_deg);
            $display("sin CORDIC: %f  |  expected: %f", sin_real, $sin(angle_rad));
            $display("cos CORDIC: %f  |  expected: %f", cos_real, $cos(angle_rad));
        end
    endtask
    initial begin
        clk = 0;
        rst = 1;
        z0  = 0;
        #20;

        run_cordic(45.0);
        run_cordic(90.0);
        run_cordic(23.0);
        run_cordic(30.0);
        run_cordic(60.0);

        $display("------------------------------");
        $finish;
    end

endmodule