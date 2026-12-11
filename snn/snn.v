module snn_lif_layer #(
    parameter N_INPUTS  = 3,          // Число входных каналов
    parameter N_NEURONS = 2,          // Число выходных LIF-нейронов
    parameter DATA_W    = 8,          // Разрядность весов и потенциала
    parameter SHIFT_TAU = 2,          // Коэффициент утечки: делитель 2^SHIFT_TAU (здесь 4)
    parameter signed [DATA_W-1:0] V_THRESH = 8'sd40 // Порог генерации спайка
)(
    input  wire                   clk,
    input  wire                   rst_n,        // Асинхронный сброс (активный 0)
    input  wire                   step_en,      // Разрешение шага симуляции (1 такт = 1 шаг t)
    input  wire [N_INPUTS-1:0]    input_spikes, // Вектор входных спайков (1 бит на канал)
    output reg  [N_NEURONS-1:0]   output_spikes // Вектор выходных спайков
);

    // Матрица синаптических весов (проводимостей) со знаком
    reg signed [DATA_W-1:0] weights [0:N_INPUTS-1][0:N_NEURONS-1];

    // Регистры мембранного потенциала для каждого нейрона
    reg signed [DATA_W-1:0] v_mem [0:N_NEURONS-1];

    // Инициализация весов (при синтезе превращается в константы / LUT или ROM)
    initial begin
        // Нейрон 0
        weights[0][0] = 8'sd15;
        weights[1][0] = 8'sd25;
        weights[2][0] = -8'sd10; // Тормозящий синапс

        // Нейрон 1
        weights[0][1] = 8'sd10;
        weights[1][1] = 8'sd20;
        weights[2][1] = 8'sd30;
    end

    integer i, n;
    reg signed [DATA_W+2:0] syn_current; // Аккумулятор входящего тока (с запасом по разрядности)
    reg signed [DATA_W+2:0] v_next;      // Следующее значение потенциала

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            output_spikes <= {N_NEURONS{1'b0}};
            for (n = 0; n < N_NEURONS; n = n + 1) begin
                v_mem[n] <= {DATA_W{1'b0}};
            end
        end else if (step_en) begin
            for (n = 0; n < N_NEURONS; n = n + 1) begin
                // 1. Интегрирование (суммируем веса только активных входных спайков)
                syn_current = 0;
                for (i = 0; i < N_INPUTS; i = i + 1) begin
                    if (input_spikes[i]) begin
                        syn_current = syn_current + weights[i][n];
                    end
                end

                // 2. Утечка + приток заряда: V_next = V - (V >> SHIFT_TAU) + I
                v_next = v_mem[n] - (v_mem[n] >>> SHIFT_TAU) + syn_current;

                // 3. Проверка порога и сброс (Fire & Reset)
                if (v_next >= V_THRESH) begin
                    output_spikes[n] <= 1'b1;
                    v_mem[n]         <= {DATA_W{1'b0}}; // Сброс потенциала в 0
                end else begin
                    output_spikes[n] <= 1'b0;
                    // Защита от ухода в сильный минус (опционально)
                    if (v_next < 0)
                        v_mem[n] <= {DATA_W{1'b0}};
                    else
                        v_mem[n] <= v_next[DATA_W-1:0];
                end
            end
        end
    end

endmodule
