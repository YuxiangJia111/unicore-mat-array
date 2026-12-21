# UniCore 三格式矩阵乘法复现

保留作者的 2 个 Group、每组 16×8 个 Tile、每个 Tile 4×2 个 DualPE，共 2,048 个 DualPE 位置。三个格式分别综合，共用顶层接口。各格式均通过矩阵数值及逐行输出有效信号检查。

| 格式 | K 维 | LUT | FF | DSP | RAMB18 | 综合估计 WNS |
|---|---:|---:|---:|---:|---:|---:|
| BF16 | 32 | 946,308 | 1,275,663 | 6,272 | 0 | +0.828 ns |
| FP8 | 32 | 383,940 | 307,264 | 2,176 | 0 | −1.195 ns |
| NVFP4 | 64 | 371,078 | 455,407 | 3,714 | 148 | +0.110 ns |

器件为 `xcvu9p-fsgd2104-2L-e`，综合约束为 3.333 ns。FP8 的定点转 FP32 路径存在建立时间违例。时序为综合估计，布线后时序未验证。

- BF16 使用原生 8×8 位尾数乘法与 FP32 链式累加。
- FP8 使用作者 E4M3 补偿近似乘法与 36 位定点累加。
- NVFP4 将双路 E2M1 的 18 位累加打包至 DSP，输出端应用块尺度和张量尺度。

[详细复现报告](REPORT_ZH.md) 包含输出归约树的平均资源与计算细节。`profiles/` 保存三种格式的 RTL 和测试向量，`provenance/` 保存作者版本及 SpinalHDL 修改，`reports/` 保存本地可取得的原始报告子集。表中数据来自此前在服务器上核实的结果。原始时序报告及 NVFP4 资源报告待服务器恢复后同步。

使用 Python 3 和 Vivado 2025.2。按安装位置设置 `VIVADO_ROOT`，并在运行前配置 Vivado 许可环境。

```bash
python3 tools/flow.py verify --format ALL
python3 tools/flow.py synth --format ALL
python3 tools/resources.py --stage synth
```

