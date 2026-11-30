module register_file (
    input logic clk,
    input logic reset_n,

    // Read register addresses
    input logic [4:0] rs1_addr,
    input logic [4:0] rs2_addr,

    // Write port
    input logic [4:0] rd_addr,
    input logic rf_wr_en,
    input logic [31:0] wr_data,

    // Read data outputs
    output logic [31:0] rs1_data,
    output logic [31:0] rs2_data
);
    logic [31:0] regs [0:31]; // 32 x 32-bit registers

    // Reset and write logic
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin // Reset all registers
            integer i;

            for (i = 0; i < 32; i = i + 1)
                regs[i] <= 32'd0;
        end else if (rf_wr_en && (rd_addr != 5'd0)) begin
            regs[rd_addr] <= wr_data;
        end
    end

    // Read logic + write-through
    assign rs1_data = (rf_wr_en && rd_addr != 0 && rd_addr == rs1_addr) ? wr_data : regs[rs1_addr];
    assign rs2_data = (rf_wr_en && rd_addr != 0 && rd_addr == rs2_addr) ? wr_data : regs[rs2_addr];

endmodule
