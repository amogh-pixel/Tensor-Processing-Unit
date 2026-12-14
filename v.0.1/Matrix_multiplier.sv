//Mental Model of how Matrix Multiplication is done:
// X = [2,-3]  
//     [1,-4]   
//  
// W = [1,2]
//     [5,6]
// Y = [(2x1)+(-3x5),(2x2)+(-3x6)]
//     [(1x1)+(-4x5),(1x2)+(-4x6)]

module TPU(
    input wire signed [7:0] X[0:3][0:3],
    input wire signed [7:0] W[0:3][0:3],
    output logic signed [31:0] Y[0:3][0:3]
);

    logic signed [15:0] product;
    integer i,j,k;
    always_comb begin
        for(i = 0; i < 4; i = i + 1)begin
            for(j = 0; j < 4; j = j+1)begin
                Y[i][j] = 0;
                for(k = 0; k < 4; k = k + 1)begin
                    product = X[i][k]*W[k][j];
                    Y[i][j] = Y[i][j] + {{16{product[15]}},product}; 
                end
            end
        end
    end
endmodule
