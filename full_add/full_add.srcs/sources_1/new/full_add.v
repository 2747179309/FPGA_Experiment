`timescale 1ns / 1ps
//So = Ai XOR Bi XOR Ci
//Co = Ai*Bi + Ci*(Ai+Bi)
module full_add(
    input wire Ai, Bi, Ci,
    output wire So, Co
    );
    assign So = Ai ^ Bi ^ Ci;
    assign Co = (Ai & Bi) | (Ci & (Ai | Bi));
endmodule
