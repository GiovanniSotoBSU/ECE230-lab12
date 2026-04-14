module top(
    input sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);

    wire zOneHot, zBinary;
    wire [4:0] oneHotState;
    wire [2:0] binaryState;
    
    onehot OH (
        .W(sw),
        .clk(btnC),
        .reset(btnU),
        .Z(zOneHot),
        .state(oneHotState)
    );
    
    binary BN (
        .W(sw),
        .clk(btnC),
        .reset(btnU),
        .Z(zBinary),
        .state(binaryState)
    );
    
    assign led[0] = zOneHot;
    assign led[1] = zBinary;
    assign led[6:2] = oneHotState;
    assign led[9:7] = binaryState;
    
endmodule