`timescale 1ns / 1ps

module tb_snn_lif_layer;

    reg        clk;
    reg        rst_n;
    reg        step_en;
    reg  [2:0] input_spikes;
    wire [1:0] output_spikes;

    // Инстанцирование модуля SNN
    snn_lif_layer #(
        .N_INPUTS(3),
        .N_NEURONS(2),
        .DATA_W(8),
        .SHIFT_TAU(2),
        .V_THRESH(8'sd40)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .step_en(step_en),
        .input_spikes(input_spikes),
        .output_spikes(output_spikes)
    );

    // Генерация тактового сигнала (100 МГц, период 10 нс)
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 0;
        step_en = 0;
        input_spikes = 3'b000;

        // Снятие сброса
        #20 rst_n = 1;
        step_en = 1;

        // Подаем комбинации спайков на каждом такте
        #10 input_spikes = 3'b011; // Активны входы 0 и 1
        #10 input_spikes = 3'b110; // Активны входы 1 и 2
        #10 input_spikes = 3'b000; // Тишина (работает только утечка)
        #10 input_spikes = 3'b111; // Активны все входы
        #10 input_spikes = 3'b010; // Активен вход 1
        #30 $finish;
    end

endmodule
