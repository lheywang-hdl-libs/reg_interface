/**
 * @file    reg_interface.sv
 * @brief   Define the reg_interface used for the most basic usages. 
 *
 * @details As always with me, the file implement the "complete" spec as referenced on the website.
 *          Not all signals are required and are driven, therefore depending on the synthesis tool, not
 *          all signals may be present.
 *
 * @author  l.heywang <leonard.heywang@proton.me>
 * @date    26/06/2026
 *
 * @copyright l.heywang, MIT License.
 */

interface reg_interface #(
    parameter int ADDR_WIDTH = 8,
    parameter int DATA_WIDTH = 32
);

    // Signals
    logic [DATA_WIDTH - 1 : 0]  data;
    logic                       valid;
    logic                       ready;
    logic [ADDR_WIDTH - 1 : 0]  addr;

    // ===================================
    // INPUT REG
    // ===================================
    modport input_reg (
        input data,
        input valid,
        output ready // Considered as always ready.
    );

    // ===================================
    // OUTPUT REG
    // ===================================
    modport output_reg (
        output data,
        output valid,
        input ready
    );

    // ===================================
    // INPUT SRAM
    // ===================================
    modport input_sram (
        input addr,
        input data,
        input valid,
        output ready
    );

    // ===================================
    // OUTPUT SRAM
    // ===================================
    modport output_sram (
        input addr,
        output data,
        output valid,
        input ready
    );

    // ===================================
    // INPUT FIFO
    // ===================================
    modport input_fifo (
        input data,
        input valid,
        output ready
    );

    // ===================================
    // OUTPUT FIFO
    // ===================================
    modport output_fifo (
        output data,
        output valid,
        input ready
    );

endinterface: reg_interface
