// Implement one-hot state machinemodule one_hot(
    module onehot (
    input w,
    input clk,
    output z,
    output Astate, Bstate, Cstate, Dstate, Estate
);
    wire Anext, Bnext, Cnext, Dnext, Enext;
//    wire Astate, Bstate, Cstate, Dstate, Estate;

    dff Adff(
        .Default(1'b1),
        .D(Anext),
        .clk(clk),
        .Q(Astate)
    );

    dff Bdff(
        .Default(1'b0),
        .D(Bnext),
        .clk(clk),
        .Q(Bstate)
    );

    dff Cdff(
        .Default(1'b0),
        .D(Cnext),
        .clk(clk),
        .Q(Cstate)
    );
    
    dff Ddff(
        .Default(1'b0),
        .D(Cnext),
        .clk(clk),
        .Q(Dstate)
    );
    
    dff Edff(
        .Default(1'b0),
        .D(Cnext),
        .clk(clk),
        .Q(Estate)
    );

    assign z = Cstate + Estate;

    assign Anext = 0;
    assign Bnext = ~w & ( Astate | Dstate | Estate );
    assign Cnext = ~w & (Bstate | Cstate);
    assign Dnext = w & (Astate | Bstate | Cstate);
    assign Enext =  w * (Dstate | Estate);
endmodule