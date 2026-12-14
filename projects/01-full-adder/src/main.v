
(* top *) module full_adder(

    (* iopad_external_pin *) input a,
    (* iopad_external_pin *) input b,
    (* iopad_external_pin *) input cin,

    (* iopad_external_pin *) output SUM,
    (* iopad_external_pin *) output SUM_en,

    (* iopad_external_pin *) output CARRY,
    (* iopad_external_pin *) output CARRY_en
);

    // Enable output pins
    assign SUM_en = 1'b1;
    assign CARRY_en = 1'b1;

    // Full adder logic
    assign SUM = a ^ b ^ cin;

    assign CARRY = (a & b) | (b & cin) | (a & cin);

endmodule
