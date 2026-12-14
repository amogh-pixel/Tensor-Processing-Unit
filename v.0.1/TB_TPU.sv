module TB();
    logic signed [7:0] X[0:3][0:3];
    logic signed [7:0] W[0:3][0:3];
    wire signed [31:0] Y[0:3][0:3];
    logic signed [31:0] expected[0:3][0:3];
    integer i, j;
    integer passed, failed;

    TPU dut(
        .X(X),
        .W(W),
        .Y(Y)
    );

    initial begin
        X[0][0] = -1;  X[0][1] = 2;   X[0][2] = -3;  X[0][3] = 4;
        X[1][0] = 5;   X[1][1] = -6;  X[1][2] = 7;   X[1][3] = -8;
        X[2][0] = 9;   X[2][1] = 10;  X[2][2] = -11; X[2][3] = 12;
        X[3][0] = -13; X[3][1] = 14;  X[3][2] = 15;  X[3][3] = -16;

        W[0][0] = 1;   W[0][1] = 2;   W[0][2] = 3;   W[0][3] = 4;
        W[1][0] = -1;  W[1][1] = -2;  W[1][2] = -3;  W[1][3] = -4;
        W[2][0] = 2;   W[2][1] = 3;   W[2][2] = 4;   W[2][3] = 5;
        W[3][0] = -2;  W[3][1] = -3;  W[3][2] = -4;  W[3][3] = -5;

        expected[0][0] = -17; expected[0][1] = -27; expected[0][2] = -37; expected[0][3] = -47;
        expected[1][0] = 41;  expected[1][1] = 67;  expected[1][2] = 93;  expected[1][3] = 119;
        expected[2][0] = -47; expected[2][1] = -71; expected[2][2] = -95; expected[2][3] = -119;
        expected[3][0] = 35;  expected[3][1] = 39;  expected[3][2] = 43;  expected[3][3] = 47;

        #20;

        $display("Output Matrix:");
        for (i = 0; i < 4; i = i + 1) begin
            for (j = 0; j < 4; j = j + 1) begin
                $write("%0d\t", Y[i][j]);
            end
            $display("");
        end

        passed = 0;
        failed = 0;

        for (i = 0; i < 4; i = i + 1) begin
            for (j = 0; j < 4; j = j + 1) begin
                if (Y[i][j] === expected[i][j]) begin
                    passed = passed + 1;
                    $display("PASS: Y[%0d][%0d] = %0d", i, j, Y[i][j]);
                end else begin
                    failed = failed + 1;
                    $display("FAIL: Y[%0d][%0d] | Expected: %0d | Got: %0d", i, j, expected[i][j], Y[i][j]);
                end
            end
        end

        $display("\n========== TEST SUMMARY ==========");
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $finish;
    end
endmodule