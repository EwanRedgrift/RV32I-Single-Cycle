module fetch (
    input logic [31:0] pc, // Program counter input

    output logic imem_req, // Instruction memory request
    output logic [31:0] imem_addr, // Address to instruction memory

    input logic [31:0] imem_data, // Data read from memory
    output logic [31:0] instruction // Decoded instruction
);

    assign imem_req = 1'b1;
    assign imem_addr = pc;
    assign instruction = imem_data;

endmodule
