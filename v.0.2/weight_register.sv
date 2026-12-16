module weight_register(
    input logic clk,
    input logic rst_n,
    input logic load_en,
    input logic signed [7:0] weight_in,
    output logic signed [7:0] weight_out
);
    always_ff @( posedge clk or negedge rst_n ) begin :
        if(!rst_n)begin
            weight_out<=8'sb0;
        end
        else if(load_en)begin
            weight_out<=weight_in;
        end        
    end
endmodule