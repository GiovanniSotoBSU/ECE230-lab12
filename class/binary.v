module binary (
    input W,
    input clk,
    input reset,
    output Z,
    output [2:0] state
);

    wire [2:0] next;
    
    dff bit0 (
        .Default(1'b0),
        .D(next[0]),
        .clk(clk),
        .reset(reset),
        .Q(state[0])
    );
    
    dff bit1 (
        .Default(1'b0),
        .D(next[1]),
        .clk(clk),
        .reset(reset),
        .Q(state[1])
    );
    
    dff bit2 (
        .Default(1'b0),
        .D(next[2]),
        .clk(clk),
        .reset(reset),
        .Q(state[2])
    );
    
    assign Z = (~state[2] & state[1] & ~state[0]) | (state[2] & ~state[1] & ~state[0]);
    
    assign next[2] = (state[2] & W) | (state[0] & state[1] & W);
    assign next[1] = (state[0] & ~state[1]) | (~state[0] & state[1]) | (W & ~state[0] & ~state[2]);
    assign next[0] = (state[0] & state[1] & ~W) | (~state[0] & ~state[2] & W) | (~state[1] & ~state[2] & W) | (~state[0] & ~state[1] & ~W);

endmodule