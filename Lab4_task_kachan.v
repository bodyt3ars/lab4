module lab4_v011 (
    input wire x3, x2, x1,
    output wire f_ddnf, f_dknf, f_mdnf, f_mknf
);

    // 1. ????
    // ~x3*x2*x1 | x3*~x2*x1 | x3*x2*x1
    assign f_ddnf = (~x3 & x2 & x1) | (x3 & ~x2 & x1) | (x3 & x2 & x1);

    // 2. ????
    // (x3|x2|x1)*(x3|x2|~x1)*(x3|~x2|x1)*(~x3|x2|x1)*(~x3|~x2|x1)
    assign f_dknf = (x3 | x2 | x1) & (x3 | x2 | ~x1) & (x3 | ~x2 | x1) & (~x3 | x2 | x1) & (~x3 | ~x2 | x1);

    // 3. ????: f4 = x1*x2 | x1*x3
    assign f_mdnf = (x1 & x2) | (x1 & x3);

    // 4. ????: f4 = (x1)*(x2 | x3)
    assign f_mknf = (x1) & (x2 | x3);

endmodule
