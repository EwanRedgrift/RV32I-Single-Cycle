module forwarding (
    input logic exmem_rf_wr_en, // if the register is being written
    input logic memwb_rf_wr_en,

    input logic [4:0] exmem_rd_addr, // take rd_addr from ex/mem
    input logic [4:0] memwb_rd_addr, // take rd_addr from mem/wb

    input logic [4:0]  idex_rs1_addr, // rs1 address
    input logic [4:0]  idex_rs2_addr, // rs2 address

    output logic [1:0] fwd_rs1_sel, // 00: reg, 10: mem/wb, 11: ex/mem
    output logic [1:0] fwd_rs2_sel

);
    always_comb begin

        // Rs1
        fwd_rs1_sel = 2'b00;

        if (exmem_rf_wr_en && (exmem_rd_addr != 5'd0) && (exmem_rd_addr == idex_rs1_addr)) begin
            fwd_rs1_sel = 2'b11;
        end 
        
        else if (memwb_rf_wr_en && (memwb_rd_addr != 5'd0) && (memwb_rd_addr == idex_rs1_addr)) begin
            fwd_rs1_sel = 2'b10;
        end

        // Rs2
        fwd_rs2_sel = 2'b00;

        if (exmem_rf_wr_en && (exmem_rd_addr != 5'd0) && (exmem_rd_addr == idex_rs2_addr)) begin
            fwd_rs2_sel = 2'b11;
        end
        
        else if (memwb_rf_wr_en && (memwb_rd_addr != 5'd0) && (memwb_rd_addr == idex_rs2_addr)) begin
             fwd_rs2_sel = 2'b10;
        end
    end

endmodule