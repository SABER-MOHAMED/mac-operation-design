module adder(
    input wire clk, rst,
    input wire [7:0] a,              // 4 bit variable
    input wire [7:0] b,              // 4 bit variable
    output reg [8:0] sum
);
    always @ (posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 5'd0;
        end else begin
            sum <= {1'b0, a} + {1'b0, b};
        end
    end
endmodule
