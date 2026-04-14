module onehot (
    input W,
    input clk,
    input reset,
    output Z,
    output [4:0] state
);

    wire aNext, bNext, cNext, dNext, eNext;
    wire aState, bState, cState, dState, eState;
    
    dff Adff (
        .Default(1'b1),
        .D(aNext),
        .clk(clk),
        .reset(reset),
        .Q(aState)
    );
    
    dff Bdff (
        .Default(1'b0),
        .D(bNext),
        .clk(clk),
        .reset(reset),
        .Q(bState)
    );
    
    dff Cdff (
        .Default(1'b0),
        .D(cNext),
        .clk(clk),
        .reset(reset),
        .Q(cState)
    );
    
    dff Ddff (
        .Default(1'b0),
        .D(dNext),
        .clk(clk),
        .reset(reset),
        .Q(dState)
    );
    
    dff Edff (
        .Default(1'b0),
        .D(eNext),
        .clk(clk),
        .reset(reset),
        .Q(eState)
    );
    
    assign aNext = 1'b0;
    assign bNext = ~W & (aState | dState | eState);
    assign cNext = ~W & (bState | cState);
    assign dNext = W & (aState | bState | cState);
    assign eNext = W & (dState | eState);
    
    assign Z = cState | eState;
    assign state = {eState, dState, cState, bState, aState};

endmodule