module register_W (
    input  logic Clk,
    input  logic Resetn,
    input  logic W_D,
    output logic W
);

    always_ff @(posedge Clk or negedge Resetn) begin
        if (!Resetn)
            W <= 1'b0;
        else
            W <= W_D;
    end

endmodule
