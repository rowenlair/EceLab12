module top(
    input sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);

    // Hook up binary and one-hot state machines
    binary binaryinst(
    .w(sw),
    .clk(btnC),
    .z(led[1]),
    .State(led[9:7])
    );
    onehot onehotinst(
    .w(sw),
    .clk(btnC),
    .z(led[0]),
    .Astate(led[2]),
    .Bstate(led[3]),
    .Cstate(led[4]),
    .Dstate(led[5]),
    .Estate(led[6])
    );

endmodule