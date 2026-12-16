module accumulator(
    input logic clk,
    input logic rst_n,
    input logic clear,
    input logic accumulate_en,

    input logic signed [15:0] product,

    output logic signed [31:0] result
);

    always_ff @(posedge clk or negedge rst_n) begin

        if (!rst_n)
            result <= 32'sd0;

        else if (clear)
            result <= 32'sd0;

        else if (accumulate_en)
            result <= result + product;

    end

endmodule