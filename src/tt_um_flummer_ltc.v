/*
 * Copyright (c) 2025 Thomas Flummer
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_flummer_ltc (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
    );

    wire [1:0] framerate;
    wire dropframe;
    wire timecode;

    ltc ltc (
        .clk        (clk), 
        .reset_n    (rst_n),
        // inputs
        .framerate  (framerate),
        .dropframe  (dropframe),
        // outputs
        .timecode   (timecode)
    );

    // Setup in
    assign framerate = ui_in[3:2];
    assign dropframe = ui_in[4];

    // LTC Timecode out
    assign uio_oe[7]  = 1'b1;
    assign uio_out[7] = timecode;

    // debug out
    // show decimal point lit, if using dropframe
    assign uo_out[7] = dropframe;
    // try to indicate framerate: 4 = 24fps, 5 = 25fps, 9 = 29.97fps, 3 = 30fps
    assign uo_out[6:0] = (framerate == 2'b00) ? 'b1100110
                       : (framerate == 2'b01) ? 'b1101101
                       : (framerate == 2'b10) ? 'b1100111
                       : (framerate == 2'b11) ? 'b1001111
                       : 'b0000000;

    // List all unused inputs to prevent warnings
    wire _unused = &{ena, ui_in[1:0], ui_in[7:5], uio_in[7:0]};

    // set unused io pins to inputs
    assign uio_oe[6:0] = 7'b0;
    assign uio_out[6:0] = 7'b0;

endmodule
