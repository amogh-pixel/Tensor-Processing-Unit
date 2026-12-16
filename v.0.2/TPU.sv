module TPU(

    input logic clk,
    input logic rst_n,

    // Weight control
    input logic load_weight,
    input logic signed [7:0] weight_in,

    // Activation input
    input logic signed [7:0] activation_in,

    // Accumulator control
    input logic clear_acc,
    input logic accumulate_en,

    // Final output
    output logic signed [31:0] result

);

    logic signed [7:0] stored_weight;
    logic signed [15:0] product;


    // Weight storage
    weight_register W_REG(

        .clk(clk),
        .rst_n(rst_n),
        .load_en(load_weight),
        .weight_in(weight_in),
        .weight_out(stored_weight)

    );


    // Multiplication
    multiplier MULT(

        .a(activation_in),
        .b(stored_weight),
        .product(product)

    );


    // Accumulation
    accumulator ACC(

        .clk(clk),
        .rst_n(rst_n),
        .clear(clear_acc),
        .accumulate_en(accumulate_en),
        .product(product),
        .result(result)

    );

endmodule
