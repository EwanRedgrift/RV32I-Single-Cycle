import risc_pkg::*;

module hazard_unit (
    input logic [4:0] ifid_rs1_addr, // = ifid_rs1_addr,
    input logic [4:0] ifid_rs2_addr, // = ifid_rs2_addr,

    input logic id_r_type,
    input logic id_i_type,
    input logic id_s_type,
    input logic id_b_type,

    input logic idex_valid,
    input wb_src_t idex_rf_wr_data_sel,
    input logic [4:0] idex_rd_addr,

    output logic load_use_hazard
);

// Preforms in ID
// 1. detects load use hazard
// assign id_uses_rs1 = id_r_type || id_i_type || id_s_type || id_b_type;
// assign id_uses_rs2 = id_r_type || id_s_type || id_b_type
// if (idex_valid && (idex_rf_wr_data_sel == WB_SRC_MEM) && (idex_rd_addr != 5'd0) && (id_uses_rs1 && (idex_rd_addr == ifid_rs1_addr)) || (id_uses_rs2 && (idex_rd_addr == ifid_rs2_addr)))
    // Stalls pipeline, prevent write to PC (stop clock from updating pc)
    // load_use_hazard = 1
    // Zero IF/ID (Clearing ID/EX, so a harmless NOP (bubble) enters EX)
    // Insert bubble

    logic id_uses_rs1, id_uses_rs2;

    assign id_uses_rs1 = id_r_type || id_i_type || id_s_type || id_b_type;
    assign id_uses_rs2 = id_r_type || id_s_type || id_b_type;

    assign load_use_hazard = (idex_valid && (idex_rf_wr_data_sel == WB_SRC_MEM) && (idex_rd_addr != 5'd0) && ((id_uses_rs1 && (idex_rd_addr == ifid_rs1_addr)) || (id_uses_rs2 && (idex_rd_addr == ifid_rs2_addr))));
endmodule