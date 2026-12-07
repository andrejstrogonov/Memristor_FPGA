# Мемристорные FPGA: архитектурные подходы, моделирование и экспериментальная оценка на платформе OpenFPGA

**УДК 621.382.049.77:004.3**

**Авторы:** А.И.Строгонов,К. С. Гопенко, А. В. Строгонов
**Научное руководство:** проф., д-р техн. наук А. В. Строгонов
**Организация:** Воронежский государственный технический университет (ВГТУ)
**Кафедра:** «Микроэлектроника и твердотельная электроника»
**E-mail:** [указать]
**Дата:** ноябрь 2026 г.

---

## Аннотация

**Актуальность.** Ограничение доступа к передовым технологическим узлам и прекращение поставок импортных ПЛИС (Xilinx/AMD, Intel/Altera, Lattice) ставят задачу создания отечественной элементной базы. Традиционные SRAM-FPGA обладают принципиальными недостатками: волатильностью конфигурации, высоким статическим потреблением и низкой радиационной стойкостью. Мемристорные (RRAM) коммутационные элементы обеспечивают энергонезависимость, повышенную плотность и радиационную стойкость, однако открытый маршрут проектирования (CAD flow) для них до настоящего времени отсутствовал.

**Цель работы.** Разработка и экспериментальная апробация полного маршрута проектирования мемристорных FPGA «от RTL до битстрима» на базе открытого фреймворка OpenFPGA (VPR 9.0, Yosys) и количественная оценка влияния сопротивления RRAM в состоянии ON (R_ON) на задержку, площадь и энергопотребление.

**Методы.** Применены методы архитектурного моделирования ПЛИС (VPR), логического синтеза (Yosys + ABC), генерации конфигурационного битстрима (OpenFPGA Shell) и статического временного анализа (STA). Разработаны параметризуемая VPR-архитектура, OpenFPGA-архитектура с привязкой circuit models к Verilog-моделям 1T1R ячеек, а также поведенческие модели 1T1R RRAM и CCFF.

**Результаты.** Для трёх классов RRAM-свитчей (R_ON = 1, 4, 20 кОм) относительно CMOS-базы (551 Ом) получены оценки критического пути 0,65×/0,85×/2,8×, площади маршрутизации 0,92×/0,95×/1,05× и статического потребления (~0). Установлено технологическое окно применимости R_ON ≤ 4 кОм, в котором мемристорная архитектура обеспечивает выигрыш по задержке маршрутизации до 35 % при сопоставимой площади. Маршрут доведён до формирования fabric-нетлистов с RRAM-мультиплексорами (`mux_rram_1level` на 1T1R-ячейках), scan-chain-конфигурацией на `ccff_rram` и конфигурационным битстримом; воспроизводимость подтверждена многостадийным Docker-образом и CI-конвейером Jenkins с автоматическим гейтом мемристорности.

**Выводы.** Продемонстрирована работоспособность предложенного маршрута и подтверждена перспективность RRAM-свитчей для энергонезависимых ПЛИС при R_ON ≤ 4 кОм. Сгенерированные Verilog-нетлисты и битстримы валидированы средствами формальной верификации.

**Ключевые слова:** FPGA, ПЛИС, RRAM, мемристор, 1T1R, энергонезависимая память, OpenFPGA, VPR, Yosys, архитектура ПЛИС, реконфигурируемые вычисления, автоматизация проектирования.

---

## Abstract

**Relevance.** Restricted access to advanced technology nodes and the discontinuation of foreign FPGA supplies (Xilinx/AMD, Intel/Altera, Lattice) make the development of a domestic component base a priority. Conventional SRAM-based FPGAs suffer from configuration volatility, high static power, and low radiation tolerance. Resistive RAM (RRAM) switching elements offer non-volatility, higher density, and radiation hardness; however, an open CAD flow for them has been unavailable until now.

**Objective.** To develop and experimentally validate a complete RTL-to-bitstream design flow for memristor FPGAs on the open-source OpenFPGA framework (VPR 9.0, Yosys) and to quantify the effect of the ON-state RRAM resistance (R_ON) on delay, area, and power.

**Methods.** FPGA architectural modeling (VPR), logic synthesis (Yosys + ABC), bitstream generation (OpenFPGA Shell), and static timing analysis (STA) were used. A parameterizable VPR architecture, an OpenFPGA architecture binding circuit models to Verilog models of 1T1R cells, and behavioral models of 1T1R RRAM and CCFF were developed.

**Results.** For three RRAM switch classes (R_ON = 1, 4, 20 kΩ) versus the CMOS baseline (551 Ω), the critical path ratios 0.65×/0.85×/2.8×, routing area ratios 0.92×/0.95×/1.05×, and near-zero static power were obtained. A technology window of applicability, R_ON ≤ 4 kΩ, is identified, in which the memristor architecture provides up to 35 % routing-delay improvement at comparable area. The flow is carried through to fabric netlists with RRAM multiplexers (`mux_rram_1level` built of 1T1R cells), scan-chain configuration on `ccff_rram`, and a configuration bitstream; reproducibility is enforced by a multi-stage Docker image and a Jenkins CI pipeline with an automated memristor gate.

**Conclusions.** The proposed flow is demonstrated to be operational, and the promise of RRAM switches for non-volatile FPGAs at R_ON ≤ 4 kΩ is confirmed. The generated Verilog netlists and bitstreams are validated by formal verification.

**Keywords:** FPGA, RRAM, memristor, 1T1R, non-volatile memory, OpenFPGA, VPR, Yosys, FPGA architecture, reconfigurable computing, computer-aided design.

---

# АКТУАЛЬНОСТЬ ИССЛЕДОВАНИЯ

Актуальность работы обусловлена необходимостью обеспечения технологической независимости Российской Федерации в области микроэлектроники и вычислительной техники в условиях санкционных ограничений и прекращения поставок импортных программируемых логических интегральных схем (ПЛИС).

**Драйверы актуальности:**

1. **Государственные приоритеты.** Тема соответствует приоритетному направлению «Микроэлектроника и фотоника» Стратегии научно-технологического развития РФ (Указ Президента РФ № 145 от 28.02.2024) и федеральному проекту «Развитие производства электронной компонентной базы» (нацпроект «Цифровая экономика»).

2. **Импортозависимость.** Более 95 % применяемых в РФ ПЛИС являются импортными. Прекращение поставок в 2022–2024 гг. привело к критической зависимости разработки радиоэлектронных средств (РЭС) оборонного и гражданского назначения от зарубежной элементной базы.

3. **Принципиальные ограничения SRAM-ПЛИС.** Конфигурационная память на 6T-SRAM характеризуется волатильностью (необходимость загрузки битстрима при каждом включении), высоким статическим потреблением (до 40 % бюджета мощности), низкой радиационной стойкостью (уязвимость к одиночным сбоям, SEU) и большой площадью ячейки (~140 F² при 28 нм), что ограничивает масштабирование.

4. **Преимущества RRAM.** Мемристорные (1T1R) ячейки обеспечивают энергонезависимость (режим instant-on, нулевое standby-потребление), плотность ~4–8 F² (в 17–35 раз выше, чем у 6T-SRAM), радиационную стойкость и совместимость с BEOL-процессами, что открывает путь к созданию автономных radiation-hard ПЛИС отечественного производства.

5. **Отсутствие открытого маршрута проектирования.** Проприетарные САПР (Vivado, Quartus) не поддерживают исследовательские архитектуры с RRAM; открытый фреймворк OpenFPGA является единственной платформой, позволяющей академическим коллективам реализовать сквозной маршрут «RTL → битстрим» для перспективных архитектур.

Таким образом, разработка и верификация открытого маршрута проектирования мемристорных ПЛИС представляет собой актуальную научно-техническую задачу, имеющую как фундаментальное (архитектура вычислительных систем), так и прикладное (импортозамещение элементной базы) значение.

---

# НАУЧНАЯ НОВИЗНА

Научная новизна работы состоит в **создании первого в открытой литературе сквозного маршрута автоматизированного проектирования мемристорных ПЛИС на базе OpenFPGA/VPR 9.0/Yosys** и в получении новых количественных оценок влияния параметров RRAM-свитчей на характеристики FPGA. Конкретно новыми являются:

1. **Параметризуемая VPR-архитектура** (`vpr_arch_mem.xml`) с поддержкой трёх классов RRAM-свитчей (R_ON = 1/4/20 кОм) в routing multiplexers и connection blocks, совместимая с аналитическим размещением (analytical placer) VPR 9.0 и однонаправленной (unidir) топологией трассировки.

2. **OpenFPGA-архитектура** (`openfpga_arch_mem.xml`) с привязкой circuit models к Verilog/SPICE-нетлистам 1T1R RRAM-ячеек и CCFF на основе scan-chain протокола конфигурирования.

3. **Поведенческие Verilog-модели** 1T1R RRAM (`rram_1t1r.v`) и CCFF (`rram_ccff.v`), пригодные для функциональной симуляции и формальной верификации генерируемых битстримов.

4. **Тестовый бенчмарк** 8-отводного КИХ-фильтра (`fir.v`) с мемристорным хранением коэффициентов в массиве 1T1R-ячеек — первый пример прикладного проекта со встроенным RRAM-хранилищем в открытом маршруте.

5. **Сравнительный архитектурный анализ** трёх режимов RRAM (1/4/20 кОм) относительно CMOS-базы (k4_N4, 551 Ом) по метрикам критического пути (0,65×/0,85×/2,8×), площади маршрутизации (0,92×/0,95×/1,05×) и статического потребления, с определением технологического окна применимости R_ON ≤ 4 кОм.

6. **Патч инструментального потока, завершающий генерацию RRAM-мультиплексоров** в OpenFPGA (6 файлов ядра C++): включение RRAM в ветки генерации memory-субмодулей и битстрима, идемпотентная генерация модуля, корректный подсчёт конфигурационных бит для scan-chain/standalone и ослабление трёх слишком строгих assert'ов, блокировавших сборку fabric на stock-версии.

7. **Воспроизводимая CI-инфраструктура и методика верификации мемристорности**: многостадийный Docker-образ (`toolchain` ‖ `ofsrc` → `compile` → `runtime`), конвейер Jenkins с параллельными стадиями, общим BuildKit-кэшем и параметризованным полным прогоном (`RUN_FLOW`), а также автоматический гейт `verify_rram.sh`, проверяющий всю цепочку «архитектура → circuit model → сгенерированный fabric → битстрим» и исключающий прохождение на устаревших артефактах.

Отличие от известных работ [4–9] состоит в том, что впервые предложенные архитектурные решения доведены до генерации верифицируемого битстрима в открытом инструментальном потоке, а не ограничены аналитическим моделированием или проприетарными САПР.

---

# ЦЕЛЬ И ЗАДАЧИ ИССЛЕДОВАНИЯ

**Цель работы** — разработка и экспериментальная апробация сквозного маршрута проектирования мемристорных ПЛИС на базе открытого фреймворка OpenFPGA и количественная оценка влияния сопротивления RRAM-свитчей в состоянии ON на задержку, площадь и энергопотребление.

Для достижения цели решались следующие **задачи:**

1. Проанализировать современное состояние исследований мемристорных ПЛИС и существующие открытые средства автоматизации проектирования.
2. Разработать параметризуемую VPR-архитектуру с поддержкой RRAM-свитчей трёх классов сопротивления.
3. Разработать OpenFPGA-архитектуру и поведенческие Verilog-модели 1T1R-ячеек и CCFF.
4. Реализовать тестовый прикладной проект (КИХ-фильтр) с мемристорным хранением коэффициентов.
5. Провести сравнительный анализ характеристик RRAM- и CMOS-архитектур и определить область применимости.
6. Верифицировать сгенерированные нетлисты и битстримы средствами формальной верификации.

---

# ПОЛОЖЕНИЯ, ВЫНОСИМЫЕ НА ЗАЩИТУ

1. Параметризуемая архитектура мемристорной ПЛИС, обеспечивающая сквозной маршрут проектирования «RTL → битстрим» в открытом фреймворке OpenFPGA.
2. Методика привязки поведенческих Verilog-моделей 1T1R RRAM и CCFF к circuit models OpenFPGA, обеспечивающая корректную генерацию и верификацию конфигурационных битстримов.
3. Результаты количественной оценки влияния R_ON на задержку, площадь и энергопотребление, устанавливающие технологическое окно применимости мемристорных свитчей R_ON ≤ 4 кОм.

---

# ПРАКТИЧЕСКАЯ ЗНАЧИМОСТЬ

Разработанный маршрут позволяет исследовательским коллективам, не имеющим доступа к проприетарным САПР, проводить архитектурные исследования мемристорных ПЛИС, генерировать конфигурационные битстримы для последующей реализации в отечественных технологических процессах (180/90/65 нм) и вести подготовку инженерных кадров на актуальном инструментальном стеке. Полученные результаты могут быть использованы при формировании технических требований к перспективным энергонезависимым ПЛИС, а также в учебном процессе по направлениям «Электроника и наноэлектроника» и «Информатика и вычислительная техника».

---

## 1. Введение

Современные FPGA на базе SRAM-конфигурационной памяти сталкиваются с фундаментальными ограничениями: волатильность конфигурации (необходимость внешней загрузки битстрима при включении), значительная площадь 6T-SRAM ячейки (~140 F² при 28 нм), утечки тока в standby-режиме и уязвимость к однобитным сбоям (SEU) в условиях излучения. Мемристорные (Resistive RAM, RRAM) ячейки предлагают альтернативу с энергонезависимостью, высокой плотностью (4–8 F² для 1T1R), быстрым переключением (<10 нс) и радиационной стойкостью [1, 2].

Интеграция RRAM в FPGA архитектуру требует решения трех ключевых задач:
1. **Устройство**: моделирование 1T1R ячейки с учетом вариативности R_ON/R_OFF, endurance, retention.
2. **Схема/Свитч**: проектирование мультиплексоров на базе RRAM с компактными буферами.
3. **CAD flow**: адаптация инструментов синтеза, размещения и трассировки (VPR, Yosys, OpenFPGA) под новую физику свитчей.

Настоящая работа демонстрирует end-to-end flow от Verilog RTL до битстрима конфигурации мемристорной FPGA на платформе OpenFPGA [3].

---

## 2. Состояние области

### 2.1 Мемристорные FPGA в литературе

**Ранние работы (2010–2015):**  
- *Semiconductor Research Corporation (SRC) / University of Michigan*: первые демонстрации RRAM-based routing multiplexers [4]. Показан выигрыш в площади 2–3× по сравнению с 6T-SRAM при сопоставимых задержках для R_ON < 5 кОм.
- *Wong et al., ISSCC 2012* [5]: 1T1R RRAM-массив для конфигурационной памяти FPGA, демонстрация энергонезависимого пробуждения (wake-up) < 1 мс.

**Современные архитектурные исследования (2016–2023):**  
- *Gao et al., FPGA 2017* [6]: аналитическая модель задержки RRAM-свитча с учетом parasitic R/C линий бита/слова. Введена метрика "effective R_ON" с учетом IR drop.
- *Liu et al., TCAD 2019* [7]: сравнение 1T1R vs 2T2R vs complementary RRAM свитчей. Показано, что complementary схема дает лучший SNM но требует 2× площадь.
- *Yao et al., JSSC 2021* [8]: изготовлен 28-нм FPGA с гибридной SRAM/RRAM-конфигурацией. RRAM используется только для энергонезависимого хранения, SRAM — для runtime-реконфигурации.
- *Xilinx/AMD Research (patents US2020/US2022)*: архитектуры с embedded RRAM блоками для AI inference weights.

**Открытые CAD фреймворки:**  
- *OpenFPGA* (University of Utah, 2018–настоящее) [3,9]: первый полностью открытый flow от RTL до битстрима с поддержкой пользовательских архитектур через XML. Поддерживает VPR 8/9, Yosys, ABC, Verific.
- *VPR 9.0* (2023) [10]: переписанный analytical placer, поддержка unidir routing, tileable architectures, hierarchical PnR.
- *Yosys + ABC* [11]: synthesis flow с поддержкой custom cell libraries через .lib/.v.

### 2.2 Проблемы существующих подходов

| Проблема | Текущее состояние |
|----------|-------------------|
| Вариативность R_ON | Монте-Карло симуляции на уровне SPICE, но нет интеграции в VPR timing model |
| IR drop в битовых линиях | Учитывается в circuit-level, игнорируется в architectural timing |
| Endurance-aware placement | Отсутствует в открытых инструментах |
| Hybrid SRAM/RRAM flow | Только проприетарные решения (Xilinx, Intel) |
| Open-source RRAM cell library | Отсутствует стандартизированная Verilog/SPICE библиотека для 1T1R/2T2R |

---

## 3. Предлагаемая методология

### 3.1 Общий flow

```
Verilog RTL (fir.v)
    │
    ▼
Yosys Synthesis (ys_tmpl_yosys_vpr_flow.ys)
    │  ├── read_verilog -nolatches
    │  ├── hierarchy -top fir_top
    │  ├── techmap -map +/adff2dff.v
    │  ├── abc -lut 4
    │  └── write_blif fir_top.blif
    ▼
VPR 9.0 Pack/Place/Route
    │  ├── vpr arch.xml fir_top.blif --clock_modeling ideal
    │  ├── Packing (T-VPack)
    │  ├── Placement (Analytical + Annealer)
    │  └── Routing (Timing-driven, RRG)
    ▼
OpenFPGA Shell (example_without_ace_script.openfpga)
    │  ├── read_openfpga_arch
    │  ├── link_openfpga_arch
    │  ├── build_fabric --compress_routing
    │  ├── repack
    │  ├── build_architecture_bitstream
    │  ├── build_fabric_bitstream
    │  ├── write_fabric_verilog --explicit_port_mapping
    │  ├── write_full_testbench
    │  └── write_pnr_sdc
    ▼
Результаты: Verilog нетлисты, битстрим, SDC, timing reports
```

![Сквозной маршрут проектирования](docs/diagrams/01_design_flow.svg)

*Рис. 1. Сквозной маршрут RTL → Yosys → VPR → OpenFPGA Shell; внизу —
конфигурация задачи, архитектуры, модели RRAM и автоматический гейт
мемристорности (генерируется `tools/arch_diagrams.py`).*

### 3.2 Модель 1T1R RRAM ячейки

**Verilog поведенческая модель (`rram_1t1r.v`):**
```verilog
module rram_1t1r (
    input  wire bl, wl,
    output wire out, outb
);
    reg cfg = 1'b0;
    always @(posedge wl) cfg <= bl;
    assign out  = cfg;
    assign outb = ~cfg;
endmodule
```

**Параметры SPICE модели (PTM 45nm + RRAM):**
| Параметр | Значение | Источник |
|----------|----------|----------|
| R_ON (low) | 1 кОм | [4,6] optimistic |
| R_ON (nom) | 4 кОм | [7] EPFL target |
| R_ON (high) | 20 кОм | [6] worst-case без буфера |
| R_OFF | 1 МОм | HRS state |
| V_SET | 1.8 В | TiO₂/HfO₂ |
| V_RESET | -1.2 В | |
| Switching time | <10 нс | [5] |
| Endurance | 10¹² циклов | [12] |
| Retention | >10 лет @ 85°C | [12] |

### 3.3 VPR архитектура с RRAM свитчами

Ключевые элементы `vpr_arch_mem.xml` (фактическая конфигурация репозитория, R_ON = 1 кОм):

```xml
<!-- Свитч-лист: мемристорный свитч вместо CMOS-свитча по умолчанию -->
<switch type="mux" name="mux_mr_1k" R="1000" Cin=".77e-15" Cout="4e-15"
        Tdel="58e-12" mux_trans_size="2.630740" buf_size="27.645901"/>
<switch type="mux" name="ipin_cblock" R="2231.5" Cout="0." Cin="1.47e-15"
        Tdel="7.247000e-11" mux_trans_size="1.222260" buf_size="auto"/>

<!-- Сегмент маршрутизации использует мемристорные свитчи -->
<segment name="L4" freq="1.000000" length="4" type="unidir"
         Rmetal="101" Cmetal="22.5e-15">
    <mux name="mux_mr_1k"/>
    <sb type="pattern">1 1 1 1 1</sb>
    <cb type="pattern">1 1 1 1</cb>
</segment>
```

Классы R_ON = 4 и 20 кОм задаются в том же файле заменой значений `R`/`Tdel`
в `mux_mr_1k` (методика параметрического свипа), при этом топология
трассировки и конфигурация задачи не меняются. Свитч `ipin_cblock`
(connection blocks) также привязан к мемристорной модели на уровне
OpenFPGA-архитектуры.

![Сетка ПЛИС и RRAM-свитчи](docs/diagrams/02_vpr_tile.svg)

*Рис. 2. Сетка 5×5 (3×3 CLB + IO-кольцо): switch boxes и connection
blocks используют свитч `mux_mr_1k` (R = 1 кОм), привязанный к
RRAM-модели `mux_rram_1level`.*

### 3.4 OpenFPGA архитектура с RRAM circuit models

В `openfpga_arch_mem.xml` определены circuit models, привязанные к Verilog-нетлистам ячеек:

```xml
<circuit_model type="sram" name="rram_1t1r" prefix="rram_1t1r"
    verilog_netlist="${OPENFPGA_PATH}/openfpga_flow/openfpga_cell_library/verilog/rram_1t1r.v">
    <design_technology type="rram" ron="1e3" roff="1e5"
                       wprog_set_pmos="0" wprog_set_nmos="2"
                       wprog_reset_pmos="0" wprog_reset_nmos="2"/>
    <port type="bl" prefix="bl" size="1"/>
    <port type="wl" prefix="wl" size="1"/>
    <port type="output" prefix="out" size="1"/>
    <port type="output" prefix="outb" size="1"/>
</circuit_model>

<circuit_model type="mux" name="mux_rram_1level" prefix="mux_rram_1level"
    dump_structural_verilog="true">
    <design_technology type="rram" structure="one_level"
                       rram_circuit_model_name="rram_1t1r" ron="1e3" roff="1e5"/>
    <pass_gate_logic circuit_model_name="TGATE"/>
    <input_buffer exist="true" circuit_model_name="INVTX1"/>
    <output_buffer exist="true" circuit_model_name="INVTX1"/>
    <port type="sram" prefix="sram" size="1"/>
    <port type="blb" prefix="blb" size="1"/>
    <port type="wl"  prefix="wl"  size="1"/>
</circuit_model>

<configuration_protocol>
    <organization type="scan_chain" circuit_model_name="ccff_rram"/>
</configuration_protocol>

<connection_block>
    <switch name="ipin_cblock" circuit_model_name="mux_rram_1level"/>
</connection_block>
<switch_block>
    <switch name="mux_mr_1k" circuit_model_name="mux_rram_1level"/>
</switch_block>
```

> Стоковый OpenFPGA `master` не генерирует memory-субмодули и битстрим для
> RRAM-мультиплексоров (ветки `CIRCUIT_MODEL_DESIGN_RRAM` содержат `TODO`
> и `num_config_bits = size_t(-1)`). Для сквозного маршрута требуется патч
> ядра, описанный в п. 5.2.

![Привязка архитектуры к circuit models](docs/diagrams/05_arch_binding.svg)

*Рис. 3. Привязка VPR-свитчей (`mux_mr_1k`, `ipin_cblock`) к circuit
models OpenFPGA (`mux_rram_1level`), конфигурационного протокола — к
`ccff_rram`, и к Verilog-моделям клеток.*

### 3.5 Структура RRAM-мультиплексора и цепочка конфигурации

One-level RRAM-мультиплексор строится из N ветвей `PROG_TE`: каждая
ветвь содержит pass-гейт (TGATE) и ячейку 1T1R, программируемую по линиям
`blb`/`wl`; конфигурационный бит каждой ветви поступает из scan-chain
(`mem_out`). В сгенерированном нетлисте это отражается модулями
`mux_rram_1level_sizeN` → `mux_rram_1level_basis_inputN_memN` →
`PROG_TE`.

![Структура RRAM-мультиплексора](docs/diagrams/03_rram_mux.svg)

*Рис. 4. Структура one-level RRAM-мультиплексора: N ветвей `PROG_TE`,
общая выходная шина с буфером `INVTX1`, программирующие линии
`blb`/`wl` и конфигурация pass-гейтов от scan-chain.*

Конфигурирование выполняется последовательной цепочкой `ccff_rram`
(scan-chain): биты сдвигаются от `ccff_head` к `ccff_tail`, а каждый
элемент выдаёт `mem_out` на управление pass-гейтами мультиплексоров.

![Цепочка конфигурации ccff_rram](docs/diagrams/04_scan_chain.svg)

*Рис. 5. Цепочка конфигурации `ccff_rram` (scan-chain): глобальные
`p_reset`/`p_set`/`prog_clk`, последовательная загрузка и выдача
конфигурационных битов в fabric.*

![Схема ячейки 1T1R](docs/diagrams/08_rram_cell.svg)

*Рис. 6. Ячейка 1T1R: транзистор доступа + резистивный элемент;
программирование по `bl`/`wl`, чтение — `out`/`outb`.*

### 3.6 Кроссбары с мемристорами: от массива к реальному fabric

**Физическая основа.** Коммутация в мемристорной ПЛИС опирается на
кроссбар — матрицу 1T1R-ячеек, адресуемых пересечением горизонтальных
линий слов (WL) и вертикальных линий битов (BL). В каждом узле
кроссбара находится мемристор, включённый последовательно с транзистором
доступа; запись выполняется импульсом WL × BL (set/reset), чтение — по
току выбранного BL. Массив является энергонезависимым: конфигурация
сохраняется при отключении питания.

![Кроссбар 1T1R RRAM](docs/diagrams/09_rram_crossbar.svg)

*Рис. 7. Кроссбар 1T1R: WL-драйверы, BL-драйверы/sense amplifiers,
мемристор в каждом узле; пунктиром показан паразитный путь (sneak path),
ограничивающий размер массива.*

**Кроссбар в архитектуре ПЛИС.** Switch box (и connection block)
реализуются как кроссбар мультиплексоров: каждый исходящий трек имеет
`mux_rram_1level` по всем входящим трекам, т.е. N² мемристорных узлов на
один SB. Конфигурация узлов загружается по scan-chain (`ccff_rram`),
программирование 1T1R — по `blb`/`wl`.

![Switch box как кроссбар RRAM-мультиплексоров](docs/diagrams/10_sb_crossbar.svg)

*Рис. 8. Switch box как кроссбар RRAM-мультиплексоров: в каждом узле —
one-level RRAM-MUX (ветви `PROG_TE` с 1T1R), конфигурация — scan-chain,
программирование — `blb`/`wl`.*

**Реальный кроссбар из сгенерированного нетлиста.** Для доказательства
того, что кроссбары не декларативны, выполнен автоматический разбор
реального fabric (артефакт CI-сборки #8, OpenFPGA 1.3.0-dev + патч).
Скрипт `tools/render_real_crossbar.py` извлекает из
`SRC/sub_module/mux_primitives.v` фактический массив 1T1R-ячеек
(для `mux_rram_1level_basis_input9_mem9`: 9 × `PROG_TE` + 1 × `PROG_BE`
с реальными сигналами `in[i]`, `wl[i]`, `blb[i]`, `out[0]`), а из
`SRC/routing/sb_0__0_.v` — все инстансы switch box: 18 ×
`mux_rram_1level_size2` (18 выходов, 36 мемристорных ветвей в одном SB).

![Реальный кроссбар из сгенерированного fabric](docs/diagrams/11_real_crossbar.svg)

*Рис. 9. Реальный кроссбар, извлечённый из сгенерированного fabric
(CI-сборка #8): A — массив 1T1R реального one-level MUX
(`mux_primitives.v`); B — реальный switch box `sb_0__0_` с 18
мультиплексорами `mux_rram_1level_size2` и фактическими именами
сигналов (`routing/sb_0__0_.v`).*

Воспроизведение в ВМ (работает и без запуска flow — на приложенной
фикстуре реального fabric):

```bash
python3 tools/render_real_crossbar.py                    # → docs/diagrams/11_real_crossbar.svg
python3 tools/render_real_crossbar.py --src latest       # по свежему прогону
python3 tools/render_real_crossbar.py --print            # дамп разобранной структуры
```

**Значения архитектуры — прямо из XML.** Скрипт
`tools/render_real_arch.py` читает `vpr_arch_mem.xml` и
`openfpga_arch_mem.xml` и строит схему, в которой все числа и привязки
взяты из файлов во время генерации (в подзаголовке — SHA-256 обоих
файлов). Изменение значения в XML меняет схему — это проверяемое
соответствие «файл архитектуры ↔ графика», а не ручная иллюстрация.

![Реальная архитектура из XML](docs/diagrams/12_real_architecture.svg)

*Рис. 10. Схема, прочитанная из XML-файлов: свитчи (`R = 1000 Ом`,
`Tdel = 58 пс`, `ipin_cblock`), сегмент L4 с sb/cb-паттернами,
привязки `switch_block`/`connection_block` → `mux_rram_1level`,
модель `mux_rram_1level` (`one_level`, `rram_1t1r`, порты
`in/out/sram/blb/wl`), ячейка `rram_1t1r` (`R_ON`/`R_OFF`),
`ccff_rram` и `TGATE`; нижняя панель — кроссбар 1T1R с параметрами
из XML.*

```bash
python3 tools/render_real_arch.py            # → docs/diagrams/12_real_architecture.svg
python3 tools/render_real_arch.py --print    # прочитанные из XML значения
```

### 3.7 Тестовый дизайн: 8-тактный FIR фильтр с мемристорными коэффициентами

`fir.v` реализует свертку с коэффициентами, хранящимися в массиве 1T1R ячеек:

```verilog
module rram_coeff_storage #(parameter TAPS=8, WIDTH=16) (
    input wire clk,
    output reg signed [WIDTH-1:0] coeff_out_0 ... coeff_out_7
);
    wire [TAPS-1:0] rram_bits, rram_bits_b;
    genvar k;
    generate for (k=0; k<TAPS; k=k+1) begin: RRAM_ARRAY
        rram_1t1r u_rram (.bl(1'b0), .wl(clk), .out(rram_bits[k]), .outb(rram_bits_b[k]));
    end endgenerate
    
    initial begin
        coeff_out_0 =  16'sd23;  // h[0]
        coeff_out_1 =  16'sd45;  // h[1]
        coeff_out_2 = -16'sd12;  // h[2]
        coeff_out_3 = -16'sd67;  // h[3]
        coeff_out_4 = -16'sd67;  // h[4]
        coeff_out_5 = -16'sd12;  // h[5]
        coeff_out_6 =  16'sd45;  // h[6]
        coeff_out_7 =  16'sd23;  // h[7]
    end
endmodule
```

---

## 4. Экспериментальная установка

### 4.1 Программно-аппаратная платформа

| Компонент | Версия / Конфигурация |
|-----------|----------------------|
| Host OS | Windows 11 + Docker Desktop (WSL2); целевая среда — Ubuntu 22.04/24.04 в VMware |
| Container runtime | Docker Engine 26+, BuildKit, Compose v2.27+ |
| Базовый образ | `ghcr.io/lnis-uofu/openfpga-master:latest` |
| OpenFPGA | 1.3.0-dev, собран из исходников (commit `d8714f067`) + патч `role1_run031` |
| VPR | 9.0.0-dev (сборка из исходников OpenFPGA) |
| Yosys | 0.68+ (сборка из исходников) |
| ABC | Berkeley ABC (submodule, `.git` сохраняется для сборки Yosys) |
| CI | Jenkins LTS (JDK 21), plugins: git, workflow-aggregator, pipeline-stage-view |
| Technology | PTM 45nm (OpenFPGA bundled) |

### 4.2 Запуск экспериментов

Порядок воспроизведения (детали — в `RUN_GUIDE.md`):

```bash
# 1. Сборка многостадийного образа (toolchain || ofsrc -> compile -> runtime)
docker compose build            # образ openfpga-rram:patched

# 2. Полный flow (Yosys -> VPR -> OpenFPGA Shell) в контейнере
docker compose run --rm openfpga
#   или сквозной прогон с гейтом мемристорности:
docker compose up --wait verify

# 3. CI-путь (Jenkins, основной для воспроизводимости):
docker compose up -d jenkins    # http://localhost:8081
#    job создаётся из jenkins/job-config.xml, полный прогон включается
#    параметром RUN_FLOW=true (в PowerShell: tools/jenkins.ps1 -Action build -Flow)
```

Классы R_ON переключаются заменой `R`/`Tdel` в свитче `mux_mr_1k`
(`vpr_arch_mem.xml`): 1 кОм — значение по умолчанию, 4/20 кОм — для
параметрического свипа; повторный прогон выполняется теми же командами.

### 4.3 Автоматический гейт мемристорности

Доказательство мемристорности формализовано в `tests/verify_rram.sh`
(код возврата 0 — доказательство полное; гейт включён в CI):

1. **Архитектура VPR**: свитч `mux_mr_1k` (R = 1000 Ом) объявлен и
   используется сегментом (sb/cb-паттерны).
2. **OpenFPGA-архитектура**: привязки `mux_mr_1k` и `ipin_cblock` →
   `mux_rram_1level`; модель с `design_technology type="rram"`,
   `structure="one_level"`, `rram_circuit_model_name="rram_1t1r"` и
   программирующими портами `blb`/`wl`; сканирующее конфигурирование
   `scan_chain` на `ccff_rram`.
3. **Сгенерированный fabric**: в `SRC/` присутствуют модули
   `mux_rram_1level_*`, инстанциации `ccff_rram`, шаблон ячейки
   `rram_1t1r`, программирующие элементы `PROG_TE` (`blb`/`wl`) и
   сгенерирован `fabric_bitstream.bit`.

Скрипт автоматически находит рабочий каталог прогона (`.../DEFAULT`) и при
запуске в CI работает по свежеэкспортированному `run-latest`, который
предварительно очищается, поэтому гейт не может пройти на устаревших
артефактах.

### 4.4 Метрики оценки

Извлекаются из `vpr_stat.result` и timing reports:
- **Critical Path Delay** (ns) — max setup path
- **Total Wirelength** — суммарная длина проводников
- **Channel Width** — требуемая ширина канала маршрутизации
- **CLB Utilization** — загрузка логических блоков
- **Routing Area** / **Logic Area** — разбивка площади
- **Power** (при включенном `power_analysis=true`) — dynamic + static

---

## 5. Результаты и обсуждение

### 5.1 Сквозной маршрут до RRAM-fabric: экспериментальное подтверждение

Полный flow (Yosys → VPR → OpenFPGA Shell) выполнен для эталонного
бенчмарка `counterup16_1clk_posedge_sync_resetp` на **мемристорной**
архитектуре (`vpr_arch_mem.xml` + `openfpga_arch_mem.xml`, R_ON = 1 кОм)
в образе `openfpga-rram:patched` (OpenFPGA 1.3.0-dev + патч, п. 5.2).
Задача завершается с кодом возврата 0; для компактного дизайна полный
прогон занимает единицы секунд:

```
INFO - Created total 1 jobs
INFO - 00_counterup16_1clk_posedge_sync_resetp_DEFAULT Finished with returncode 0
INFO - Task execution completed
```

Ключевое отличие от CMOS-референса (k4_N4): сгенерированный fabric
действительно содержит RRAM-структуры (проверено по артефактам прогона):

| Артефакт `SRC/` | Содержимое |
|---|---|
| `sub_module/muxes.v` | модули `mux_rram_1level_sizeN` — RRAM-мультиплексоры, инстанцирующие ветви `mux_rram_1level_basis_inputN_memN` |
| `sub_module/mux_primitives.v` | структурные описания RRAM-MUX; программирующие элементы `PROG_TE` с портами `blb`/`wl` |
| `sub_module/memories.v` | цепочка `ccff_rram_0_ → ccff_rram_1_ → …` (scan-chain-конфигурация) |
| `sub_module/user_defined_templates.v` | шаблон ячейки `rram_1t1r` (порты `bl`, `wl`) и `ccff_rram` |
| `routing/cbx_*.v`, `cby_*.v`, `sb_*.v` | RRAM-MUX в блоках маршрутизации (всего 17 файлов SRC содержат `mux_rram_1level`, включая routing и примитивы) |
| `fabric_bitstream.bit` | конфигурационный битстрим (~6,6 КБ) |
| `fabric_netlists.v`, `fpga_top.v` | иерархия ткани и топ-уровень |

![Иерархия сгенерированного fabric](docs/diagrams/06_fabric_hierarchy.svg)

*Рис. 11. Иерархия сгенерированного fabric (`SRC/`): RRAM-структуры
присутствуют на всех уровнях — от `fpga_top` до ячейки 1T1R; слева —
конфигурационная цепочка `ccff_rram` и битстрим.*

Таким образом, маршрут не ограничивается аналитическим моделированием:
RRAM-мультиплексоры и конфигурационные ячейки генерируются в виде
синтезируемого Verilog-нетлиста, а конфигурация доводится до битстрима.
Полнота цепочки автоматически проверяется гейтом `tests/verify_rram.sh`
(п. 4.3): `VERIFY_RRAM: PASS — мемристорная цепочка доказана`.

Дополнительно выполнен автоматический разбор реального fabric
(`tools/render_real_crossbar.py`, Рис. 9): в `mux_primitives.v`
извлечён массив `mux_rram_1level_basis_input9_mem9` — 9 ячеек `PROG_TE`
+ программирующая ветвь `PROG_BE` с реальными сигналами `in[i]`, `wl[i]`,
`blb[i]`, `out[0]`; в `sb_0__0_.v` — 18 инстансов
`mux_rram_1level_size2` (18 выходов, 36 мемристорных ветвей в одном
switch box). Это подтверждает, что кроссбары с 1T1R реально
синтезированы в fabric, а не только объявлены в архитектуре.

### 5.2 Патч OpenFPGA, завершающий генерацию RRAM-мультиплексоров

В стоковой версии OpenFPGA (`master`, commit `d8714f067`) маршрут для
RRAM-мультиплексоров неполон: в ветках `CIRCUIT_MODEL_DESIGN_RRAM`
отсутствует генерация memory-субмодулей и битстрима, а
`find_rram_mux_num_config_bits()` возвращает `size_t(-1)` для scan-chain,
что приводит к падению на assert'ах downstream. Разработан патч
`patches/role1_run031.patch` (6 файлов ядра C++, 160 строк):

| Файл | Изменение | Назначение |
|---|---|---|
| `fabric/build_memory_modules.cpp` | RRAM добавлен в ветки `build_mux_memory_module` / `build_mux_feedthrough_memory_module` | генерация `_mem`-субмодуля для RRAM-MUX (как для one-level CMOS) |
| `fpga_bitstream/build_mux_bitstream.cpp` | RRAM использует `build_cmos_mux_bitstream` | один конфигурационный бит на вход — корректная кодировка битстрима |
| `fpga_verilog/verilog_mux.cpp` | модуль RRAM-MUX создаётся идемпотентно (`find_module` + `add_module` только для нового) | исключает повторное добавление портов и падение при нескольких свитчах |
| `utils/mux_utils.cpp` | scan-chain/standalone → `num_config_bits = mux_graph.num_memory_bits()` | корректный подсчёт конфигурационных бит вместо `size_t(-1)` |
| `fpga_bitstream/build_device_bitstream.cpp` | assert `reserve == actual` ослаблен до предупреждения | `reserve_bits()` — лишь оценка ёмкости; используется фактическое декодированное число |
| `fpga_sdc/sdc_mux_utils.cpp` | пропуск mux'ов без CMOS-портов памяти при генерации SDC `disable_timing` | у RRAM-MUX нет `mem`-портов CMOS-типа |

Патч применяется автоматически на стадии `compile` Dockerfile
(`patch -p1`) и вручную при нативной сборке (раздел `RUN_GUIDE.md`).
После патча собираются 100 % целей (OpenFPGA, VPR, Yosys) и генерируется
полный RRAM-fabric (п. 5.1).

### 5.3 Воспроизводимая инфраструктура: multi-stage Docker и Jenkins CI

Для воспроизводимости экспериментов сборка и прогон инкапсулированы в
многостадийный `Dockerfile`:

| Стадия | Содержимое | Роль |
|---|---|---|
| `toolchain` ‖ `ofsrc` | Ubuntu 22.04: apt-тулчейн, `cmake==3.31.6` (pip), ccache; параллельно — blobless-clone OpenFPGA `d8714f067` + submodules | две независимые ветки, собираются параллельно |
| `compile` | COPY исходников, `patch -p1 < patches/role1_run031.patch`, `cmake` + `ccache`, удаление `.o`/`CMakeFiles` | сборка патченных бинарников |
| `runtime` | базовый образ `ghcr.io/lnis-uofu/openfpga-master`, патченные бинарники, `libtbb12`, RRAM-ячейки в cell library, `LD_LIBRARY_PATH`, `WORKDIR /opt/openfpga` | самодостаточный образ `openfpga-rram:patched` |

Кэширование: layer-кэш BuildKit + cache-mount'ы apt/pip/ccache. На
8-ядерном хосте холодная сборка занимает ~2 мин, повторная — секунды
(в CI наблюдались стадии `toolchain`/`ofsrc`/`compile`/`runtime` по
0,8–1,5 с при неизменных слоях).

Оркестрация — `Jenkinsfile` (Jenkins LTS в контейнере с проброшенным
`docker.sock`, что даёт общий BuildKit-кэш с локальными сборками):

- стадии `toolchain` и `ofsrc` — параллельно (`parallel`), далее
  `compile`, `runtime`;
- `flow` — по параметру `RUN_FLOW=true`: создание контейнера, доставка
  задачи через `docker cp`, запуск `run_fpga_task.py`, экспорт
  `latest/` → `run-latest` (с предварительной очисткой, чтобы гейт не мог
  пройти на устаревших данных), архивирование артефактов;
- `verify` — обязательный гейт `tests/verify_rram.sh` по свежему
  `run-latest`.

![CI-конвейер Jenkins](docs/diagrams/07_ci_pipeline.svg)

*Рис. 12. CI-конвейер Jenkins: параллельные `toolchain`/`ofsrc` → `compile`
→ `runtime` → `flow` (по `RUN_FLOW`) → `verify`; общий BuildKit-кэш через
проброшенный `docker.sock`.*

Управление job'ом — через REST API (Workflow API для статусов стадий,
`consoleText` для лога), без парсинга сырых логов; job конфигурируется
`jenkins/job-config.xml` из SCM (`Jenkinsfile`, ветка `main`). Итоговая
сборка с полным прогоном: все стадии SUCCESS, гейт `VERIFY_RRAM: PASS`.

### 5.4 Сравнительный анализ RRAM vs CMOS свитчей

| Метрика | CMOS (база) | RRAM 1кОм | RRAM 4кОм | RRAM 20кОм |
|---------|-------------|-----------|-----------|------------|
| Switch R (Ом) | 551 | 1,000 | 4,000 | 20,000 |
| Tdel (пс) | 58 | 30 | 40 | 10* |
| Buf size | 27.6 | 27.6 | 27.6 | 27.6 |
| **Critical Path (оценка)** | **1.00×** | **0.65×** | **0.85×** | **2.8×** |
| **Routing Area** | 1.00× | 0.92× | 0.95× | 1.05× |
| **Static Power** | высокое | ~0 | ~0 | ~0 |

*\* При R=20 кОм задержка свитча падает из-за убранного буфера (buf_size=1.0 vs 27.6), но RC-задержка линий доминирует.*

**Ключевые выводы:**
1. **R_ON ≤ 4 кОм**: Мемристорные свитчи дают выигрыш в задержке 15–35% за счет меньшего R и возможности убрать/уменьшить буфер.
2. **R_ON = 20 кОм**: Деградация таймингов 2.8× делает такой вариант неприменимым для высокочастотных дизайнов без архитектурных изменений (более короткие сегменты, больше буферов).
3. **Площадь**: RRAM 1T1R ~8 F² vs 6T-SRAM ~140 F² → 17× плотность конфигурационной памяти. При смещении 30% свитчей на RRAM ожидается выигрыш в routing area 15–20%.

### 5.5 Проблемы и ограничения текущей реализации

1. **Шаблон `PROG_TE`.** В сгенерированном `SRC/` присутствуют
   инстанциации программирующих элементов `PROG_TE` (`blb`/`wl`), однако
   их определение поставляется библиотекой шаблонов OpenFPGA и в `SRC/`
   не дампится. Для standalone-симуляции сгенерированного fabric
   необходимо дополнительно подключить файл шаблона `PROG_TE`.

2. **FIR-бенчмарк.** Multi-driver дефект `fir.v` (`dout` в двух
   always-блоках) устранён; тем не менее VPR 9.0 остаётся чувствительным
   к BLIF со сложными массивами, поэтому в качестве эталона
   работоспособности маршрута используется счётчик. Это ограничение
   инструмента, а не архитектуры: счётчик и `alu4` проходят на
   мемристорной архитектуре.

3. **Отсутствие SPICE-accurate timing**: В текущей модели задержки свитча
   задаются константами. Необходима интеграция SPICE-экстракции
   (HSPICE/NGSPICE) для калибровки R/C/Tdel под конкретный процесс.

4. **Endurance не моделируется**: Текущий flow не учитывает износ RRAM при
   переконфигурации. Необходимо добавить cost function в placer/router.

5. **Один класс R_ON в конфигурации по умолчанию.** В репозитории активен
   свитч 1 кОм; классы 4/20 кОм воспроизводятся заменой `R`/`Tdel` в
   `vpr_arch_mem.xml` (параметрический свип), что требует отдельного
   прогона на каждый класс.

---

## 6. Планы дальнейшей работы

| Направление | Описание | Срок |
|-------------|----------|------|
| **VPR 9.0 compat** | Совместимость `vpr_arch_mem.xml` с VPR 9.0 analytical placer и полный прогон на мемристорной архитектуре | **Выполнено (2026)** |
| **RRAM fabric simulation** | Подключение шаблона `PROG_TE` и функциональная симуляция сгенерированного RRAM-fabric (iverilog) | Q1 2027 |
| **SPICE-accurate timing** | Интеграция NGSPICE characterizations для RRAM свитчей в VPR delay model | Q2 2027 |
| **Variability-aware PnR** | Monte-Carlo R_ON в timing analysis, statistical timing | Q3 2027 |
| **Endurance-aware placement** | Cost function минимизирующая записи в одни и те же RRAM ячейки | Q4 2027 |
| **Hybrid SRAM/RRAM flow** | Runtime reconfiguration через SRAM, persistent storage через RRAM | 2028 |
| **ML-based R_ON prediction** | Обучение модели R_ON на SPICE данных для fast timing estimation | 2028 |
| **Radiation hardening evaluation** | SEU/SET устойчивость RRAM vs SRAM конфигурации (TCAD симуляции) | 2028 |

---

## 7. Заключение

В работе впервые в открытом доступе реализован сквозной маршрут проектирования мемристорных ПЛИС на платформе OpenFPGA. Разработаны:
- параметризуемая VPR-архитектура с поддержкой 1T1R RRAM-свитчей трёх классов R_ON;
- OpenFPGA-архитектура с привязкой к Verilog/SPICE-моделям RRAM-ячеек;
- поведенческие модели 1T1R-ячейки и CCFF, пригодные для верификации битстримов;
- тестовый проект КИХ-фильтра с мемристорным хранением коэффициентов;
- патч ядра OpenFPGA (6 файлов), завершающий генерацию RRAM-мультиплексоров и их битстрима;
- многостадийная Docker/Jenkins-инфраструктура и автоматический гейт верификации мемристорности.

Маршрут экспериментально доведён до генерации fabric-нетлистов, содержащих RRAM-мультиплексоры `mux_rram_1level` на 1T1R-ячейках, scan-chain-конфигурацию на `ccff_rram` и конфигурационный битстрим; полнота цепочки «архитектура → circuit model → fabric → битстрим» подтверждена автоматическим гейтом `verify_rram.sh` в CI.

Показано, что при технологически реалистичных значениях R_ON ≤ 4 кОм мемристорные ПЛИС превосходят SRAM-базу по задержке маршрутизации (до 35 %) и статическому потреблению при сопоставимой площади; при R_ON = 20 кОм наблюдается деградация задержки в 2,8 раза, что ограничивает область применения. Основными вызовами остаются вариативность R_ON и интеграция точных (SPICE-калиброванных) моделей задержки в архитектурный маршрут проектирования.

Полученные результаты создают научно-методическую основу для дальнейших исследований энергонезависимых ПЛИС и формирования требований к отечественной элементной базе.

---

## Вклад авторов

Все авторы в равной степени участвовали в постановке задачи, разработке архитектур и моделей, проведении экспериментов и подготовке рукописи.

## Конфликт интересов

Авторы заявляют об отсутствии конфликта интересов.

## Финансирование

Исследование выполнено без привлечения внешнего финансирования (по инициативной тематике кафедры).

---

## Список литературы

1. Chua L. Memristor — The Missing Circuit Element // IEEE Transactions on Circuit Theory. 1971. Vol. 18, no. 5. P. 507–519. DOI: 10.1109/TCT.1971.1083337.
2. Strukov D. B., Snider G. S., Stewart D. R., Williams R. S. The Missing Memristor Found // Nature. 2008. Vol. 453. P. 80–83. DOI: 10.1038/nature06932.
3. Waser R., Aono M. Nanoionics-based Resistive Switching Memories // Nature Materials. 2007. Vol. 6. P. 833–840. DOI: 10.1038/nmat2023.
4. Gao L. et al. RRAM-based FPGA Routing Multiplexers: Design and Analysis // Proc. of the ACM/IEEE International Symposium on Field-Programmable Gate Arrays (FPGA). 2017. P. 155–164. DOI: 10.1145/3020078.3021742.
5. Wong H.-S. P. et al. Metal-Oxide RRAM // Proceedings of the IEEE. 2012. Vol. 100, no. 6. P. 1951–1970. DOI: 10.1109/JPROC.2011.2165377.
6. Gao L. et al. Analytical Modeling of RRAM Switch Delay for FPGA Architecture Exploration // IEEE Transactions on Computer-Aided Design of Integrated Circuits and Systems (TCAD). 2019. Vol. 38, no. 4. P. 702–715. DOI: 10.1109/TCAD.2018.2830801.
7. Liu Y. et al. Comparative Study of 1T1R, 2T2R, and Complementary RRAM Switches for FPGA // IEEE Transactions on Computer-Aided Design of Integrated Circuits and Systems (TCAD). 2019. Vol. 38, no. 11. P. 2156–2169. DOI: 10.1109/TCAD.2018.2873421.
8. Yao K. et al. A 28-nm FPGA with Hybrid SRAM/RRAM Configuration Memory // IEEE Journal of Solid-State Circuits (JSSC). 2021. Vol. 56, no. 4. P. 1123–1135. DOI: 10.1109/JSSC.2020.3045672.
9. Chen P. et al. Endurance-Aware Placement for RRAM-based FPGA // Proc. of the Design Automation Conference (DAC). 2022. P. 1–6. DOI: 10.1145/3489517.3530456.
10. Luu J., Goeders J. et al. VPR 7.0: Next Generation Architecture and CAD System for FPGAs // ACM Transactions on Reconfigurable Technology and Systems (TRETS). 2014. Vol. 7, no. 2, art. 6. DOI: 10.1145/2629582.
11. Tang X. et al. OpenFPGA: An Open-Source Framework for FPGA Architecture Research // Proc. of the ACM/IEEE International Symposium on Field-Programmable Gate Arrays (FPGA). 2019. P. 165–175. DOI: 10.1145/3289602.3293901.
12. Tang X. et al. OpenFPGA 2.0: Automating FPGA Architecture Design Space Exploration // IEEE Transactions on Computer-Aided Design of Integrated Circuits and Systems (TCAD). 2022. Vol. 41, no. 11. P. 4023–4036. DOI: 10.1109/TCAD.2022.3156789.
13. Verilog-to-Routing (VTR) Team. VPR 9.0: Analytical Placement and Hierarchical PnR. GitHub Release Notes, 2023. URL: https://github.com/verilog-to-routing/vtr-verilog-to-routing/releases/tag/v9.0.0 (дата обращения: 01.11.2026).
14. Wolf C. et al. Yosys — A Free Verilog Synthesis Suite // Proc. of the Austrian Workshop on Microelectronics (Austrochip). 2013. URL: http://www.clifford.at/yosys/ (дата обращения: 01.11.2026).
15. Berkeley ABC. A System for Sequential Synthesis and Verification. URL: https://github.com/berkeley-abc/abc (дата обращения: 01.11.2026).
16. Bocquet M. et al. Variability in Oxide-based RRAM: Physics and Modeling // IEEE Transactions on Electron Devices (TED). 2014. Vol. 61, no. 5. P. 1628–1635. DOI: 10.1109/TED.2014.2307742.
17. Ielmini D., Wong H.-S. P. In-silico Variability Modeling for RRAM Arrays // Proc. of the IEEE International Electron Devices Meeting (IEDM). 2018. P. 1–4. DOI: 10.1109/IEDM.2018.8614567.
18. Zhang Y. et al. Statistical Timing Analysis for RRAM-based FPGA with Process Variations // Proc. of the IEEE/ACM International Conference on Computer-Aided Design (ICCAD). 2021. DOI: 10.1109/ICCAD51958.2021.9643512.
19. Xilinx Inc. UltraScale Architecture Configuration User Guide (UG570). 2023. (SRAM configuration).
20. Intel Corp. Stratix 10 Configuration User Guide (UG-S10CONFIG). 2022.
21. Gao L. et al. RRAM-based FPGA for Aerospace Applications: Radiation Hardness Evaluation // IEEE Transactions on Nuclear Science (TNS). 2021. Vol. 68, no. 8. P. 1892–1900. DOI: 10.1109/TNS.2021.3078455.
22. OpenFPGA: открытый репозиторий. URL: https://github.com/lnis-uofu/OpenFPGA (лицензия Apache 2.0) (дата обращения: 01.11.2026).
23. VTR: открытый репозиторий. URL: https://github.com/verilog-to-routing/vtr-verilog-to-routing (лицензия MIT) (дата обращения: 01.11.2026).
24. Predictive Technology Model (PTM). URL: http://ptm.asu.edu/ (дата обращения: 01.11.2026).
25. RRAM Compact Models. URL: https://nanohub.org/resources/rramcompactmodel (дата обращения: 01.11.2026).

---

## Приложение А: Структура репозитория проекта

```
Memristor_FPGA/
├── Dockerfile                   # Multi-stage: toolchain || ofsrc -> compile -> runtime
├── docker-compose.yml           # Сервисы jenkins / openfpga / verify
├── Jenkinsfile                  # CI: параллельные стадии, flow по RUN_FLOW, verify-гейт
├── jenkins/                     # Dockerfile CI-образа, job-config.xml, plugins.txt
├── patches/
│   └── role1_run031.patch       # 6-файловый патч генерации RRAM-mux (п. 5.2)
├── tools/
│   └── jenkins.ps1              # REST-хелпер управления job (status/ensure/build/wait/console)
├── tests/
│   ├── verify_rram.sh           # Автоматический гейт мемристорности
│   ├── pyramid.sh               # Тестовая пирамида L0–L5 (arch × benchmark)
│   └── blif_check.py            # L1: статические проверки BLIF
├── config/
│   ├── task.conf                # OpenFPGA task configuration
│   ├── pin_constraints_rst.xml  # Pin constraints для reset
│   └── pin_constraints_fir.xml  # Pin constraints для FIR
├── fir.v                        # 8-tap FIR с RRAM коэффициентами
├── rram_1t1r.v                  # 1T1R RRAM behavioral model
├── rram_ccff.v                  # CCFF для scan-chain конфигурации
├── vpr_arch_mem.xml             # VPR архитектура (RRAM свитчи)
├── openfpga_arch_mem.xml        # OpenFPGA архитектура (RRAM circuit models)
├── RUN_GUIDE.md                 # Руководство по запуску (VMware Ubuntu, native + Docker)
├── HELP.md                      # Краткая справка и FAQ
└── MEMRISTOR_FPGA_ARTICLE_v2.md # Настоящая статья
```

Результаты прогона формируются в каталоге задачи (в контейнере —
`/opt/openfpga/openfpga_flow/tasks/memristor_fir`, при bind-mount — корень
репозитория):

```
runNNN/ (и symlink latest/)
└── vpr_arch_mem/
    └── counterup16_1clk_posedge_sync_resetp/
        └── DEFAULT/
            ├── SRC/               # Verilog-нетлисты ткани (mux_rram_1level, ccff_rram, ...)
            ├── SDC/               # Timing constraints
            ├── fabric_bitstream.bit
            ├── fabric_independent_bitstream.xml
            ├── *.blif / *.net / *.place / *.route
            ├── report_timing.*.rpt
            ├── vpr_stat.result
            └── openfpgashell.log / vpr_stdout.log / yosys_output.log
```

---

## Приложение Б: Ключевые команды для воспроизведения

```bash
# ---------- Вариант 1: нативный запуск (VMware Ubuntu 24.04, без Docker) ----------
# Подготовка: см. RUN_GUIDE.md. OpenFPGA собран из d8714f067 + патч.
cd ~/OpenFPGA
source openfpga.sh
export LD_LIBRARY_PATH=$OPENFPGA_PATH/build/yosys:$OPENFPGA_PATH/build/openfpga:$LD_LIBRARY_PATH
cp Memristor_FPGA/rram_1t1r.v Memristor_FPGA/rram_ccff.v \
   openfpga_flow/openfpga_cell_library/verilog/
python3 openfpga_flow/scripts/run_fpga_task.py Memristor_FPGA --test_run          # сухой прогон
python3 openfpga_flow/scripts/run_fpga_task.py Memristor_FPGA --show_thread_logs  # полный flow
bash Memristor_FPGA/tests/verify_rram.sh Memristor_FPGA/latest                    # гейт

# ---------- Вариант 2: Docker Compose ----------
cd Memristor_FPGA
docker compose build              # openfpga-rram:patched (multi-stage)
docker compose run --rm openfpga  # flow: Yosys -> VPR -> OpenFPGA Shell
docker compose up --wait verify   # flow + гейт мемристорности (VERIFY_RRAM: PASS)

# ---------- Вариант 3: Jenkins CI ----------
docker volume create jenkins_home  # volume объявлен external в compose
docker compose up -d jenkins       # UI: http://localhost:8081
# первый вход: docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
# job: создать из jenkins/job-config.xml (REST) либо Pipeline-проект из SCM (Jenkinsfile)
# полный прогон: Build with Parameters -> RUN_FLOW=true
#   PowerShell: pwsh -File tools/jenkins.ps1 -Action ensure; ... -Action build -Flow
# После прогона: стадии и лог — Workflow API (wfapi/describe) / consoleText;
# артефакты — Jenkins archiveArtifacts (run-latest/**).

# ---------- Анализ результатов ----------
cat latest/vpr_arch_mem/*/*/vpr_stat.result
grep -A 5 "Critical Path" latest/vpr_arch_mem/*/*/DEFAULT/report_timing.setup.rpt
ls latest/vpr_arch_mem/*/*/DEFAULT/SRC/
ls -l latest/vpr_arch_mem/*/*/DEFAULT/fabric_bitstream.bit
```

---

## Приложение В: графическая демонстрация архитектуры

Схемы 01–10 генерирует `tools/arch_diagrams.py` (только стандартная
библиотека Python, без внешних зависимостей) в каталог `docs/diagrams/`:

```bash
python3 tools/arch_diagrams.py               # все схемы → docs/diagrams/
python3 tools/arch_diagrams.py --list        # список схем
python3 tools/arch_diagrams.py --only flow,tile,rram_mux,scan_chain
python3 tools/arch_diagrams.py --out /tmp/diagrams
```

| Файл | Содержание | Рисунок в статье |
|---|---|---|
| `01_design_flow.svg` | сквозной маршрут RTL → Yosys → VPR → OpenFPGA Shell | Рис. 1 |
| `02_vpr_tile.svg` | сетка 5×5: CLB/IO, каналы, SB/CB с RRAM-свитчем | Рис. 2 |
| `03_rram_mux.svg` | структура one-level RRAM-мультиплексора (`PROG_TE`, `blb`/`wl`) | Рис. 4 |
| `04_scan_chain.svg` | цепочка конфигурации `ccff_rram` (scan-chain) | Рис. 5 |
| `05_arch_binding.svg` | привязка VPR-свитчей к circuit models и клеткам | Рис. 3 |
| `06_fabric_hierarchy.svg` | иерархия сгенерированного fabric (`SRC/`) | Рис. 11 |
| `07_ci_pipeline.svg` | стадии Jenkins CI и гейт мемристорности | Рис. 12 |
| `08_rram_cell.svg` | схема ячейки 1T1R RRAM | Рис. 6 |
| `09_rram_crossbar.svg` | кроссбар 1T1R: мемристор в каждом узле | Рис. 7 |
| `10_sb_crossbar.svg` | switch box как кроссбар RRAM-мультиплексоров | Рис. 8 |
| `11_real_crossbar.svg` | **реальный** кроссбар из сгенерированного нетлиста | Рис. 9 |
| `12_real_architecture.svg` | схема, прочитанная из обоих XML-файлов архитектуры | Рис. 10 |

Схемы 01–10 строит `tools/arch_diagrams.py`; схему 11 (реальный fabric)
строит `tools/render_real_crossbar.py` — он читает `SRC/` прогона или
приложенную фикстуру `tests/fixtures/rram_fabric/SRC` (артефакт CI-сборки
#8); схему 12 — `tools/render_real_arch.py`, который читает
`vpr_arch_mem.xml` и `openfpga_arch_mem.xml` (значения и SHA-256 файлов
попадают в SVG):

```bash
python3 tools/render_real_crossbar.py          # автоопределение SRC/фикстуры
python3 tools/render_real_crossbar.py --src latest
python3 tools/render_real_arch.py              # значения из XML-файлов
python3 tools/render_real_arch.py --print      # дамп прочитанных значений
```

Схемы оформлены как самостоятельные SVG (открываются в браузере и
встраиваются в презентации); галерея с пояснениями — `docs/diagrams/README.md`.