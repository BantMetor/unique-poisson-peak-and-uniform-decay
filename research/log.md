# 查新与研究记录

**记录日期为 2026-12-14，时区为上海。** 研究对象为公开预印本第 3 节的标准初态。研究流程采用 [wjmdd/codex-research-pipeline](https://github.com/wjmdd/codex-research-pipeline/tree/09bbd55e070eb4884472e7000e20154825769c6f)。原仓库的界面含其他课题的示例和演示状态。本项目将真实记录与验证文件写到独立的[面板](index.html)，没有沿用示例的“已验证”标记。

## 证据边界

| 来源 | 检查部位与用途 |
| --- | --- |
| [Coletti、Luiz、Rada，预印本 v1](https://arxiv.org/pdf/2508.07099v1) | arXiv 记录提交于 2025-08-09。第 5–8 页给出模型和标准初态方程，第 9–10 页给出泊松表格、图 6 和最优参数存在性与唯一性问题，第 11–13 页讨论 Zeta 分布，第 14–15 页给出均匀分布图和趋零猜想。原方程已给出峰值的隐式表达。这里的主工作是关于分布参数的证明。 |
| [期刊记录](https://doi.org/10.1088/1742-5468/ae69b9) · [Crossref](https://api.crossref.org/works/10.1088/1742-5468/ae69b9) | Journal of Statistical Mechanics: Theory and Experiment，2026 年第 5 期，053402。已核对元数据。出版商全文请求返回 403，未核对终稿对模型、数值和开放问题的改动。 |
| [Lebensztayn、Rodriguez](https://arxiv.org/abs/2507.07914) | 2025 年的相关峰值结果，讨论经典模型及其他交互参数，给出 1 − log 2。 |
| [Rada 等](https://arxiv.org/abs/2006.07992) | 2020 年预印本，固定听闻次数和最终规模。固定阈值 k 与从 0 至 k 随机抽取阈值是不同模型。 |
| [Ben-Ari、Lebensztayn、Santos](https://arxiv.org/pdf/2511.23390) | 通过 Semantic Scholar 追到的引用。论文研究准平稳分布，参考文献列出随机认知模型。所检查的摘要、引用位置和关键词未见本文两项结论。 |

扫描范围包括 arXiv 论文索引、公开网页、GitHub、Crossref、Semantic Scholar、OpenAlex、OpenCitations 和 DataCite。主要检索组合为原题名加 Poisson、peak、maximizer、uniform、conjecture、random threshold、maximum proportion、spreaders，以及作者姓名、DOI、arXiv 号和葡语关键词。扫描过其他方向，包括图猜想和组合序列。没有把已找到完整证明、问题定义不清或仅有搜索摘要的项目列为本课题的未解猜想。

截至记录日，[OpenAlex](https://openalex.org/W4416241117) 元数据计有 2 条引用，但明细接口达到共享额度上限。Semantic Scholar 的 [DOI 引用查询](https://api.semanticscholar.org/graph/v1/paper/DOI:10.1088/1742-5468/ae69b9/citations?fields=title) 返回 1 条，见上表。不能假定与 OpenAlex 的两条逐一对应。Crossref、OpenCitations 和 DataCite 的相应计数或列表为零，各索引收录口径不同。Google Scholar 入口未成功打开。可访问范围内未检出相同解答，首创性仍待确认。

预印本的[分发许可](https://arxiv.org/licenses/nonexclusive-distrib/1.0/)为 arXiv 非独占分发许可，期刊版 Crossref 记录指向 [IOP 标准条款](https://publishingsupport.iopscience.iop.org/iop-standard/v1)。其余来源只作引文和对照，未依赖再发布许可。项目不收录原论文 PDF、原图或大段引文。图 1 基于独立计算生成。流程仓库只在本地 .tools 下使用，未替用户选定开源协议或发布材料。

## 选题与停止标准

[候选记录](candidates.json)按意义、可行性、形式化可行性和查新证据分别评分，范围 1–5。评分是项目内的判断，不代表录用概率。组合成同一篇稿件的标准是共用阈值机制、统一表示和可检验的结论。

- 泊松问题的最小目标是存在性。若发现两个驻点或不能控制大参数，就不能基于网格宣称唯一性。数值图仅用于找候选根。最终标准是全正半轴的符号证明和端点有理数区间。
- 均匀问题的最小目标是证明峰值趋于零。仅在固定时间点收敛不足以推出最大值收敛，需要排除后续更高峰。最终证明利用单峰性和正零点的夹逼，并给出主项。
- Zeta 延伸的最小目标是解释原文极限。单调性须比较同一时间的曲线，在峰值时刻所在区间证明严格不等式。

## 反例搜索与修订

1. 尝试直接证明辅助比值 C(z,h(z))/D(z) 随 z 下降。浮点试算显示其先降后回升，不能用全局单调性证明唯一性。改为大区间上界加零点处导数判号。正文第 4 节不依赖数值网格。
2. 预印本式 (4) 把首轮继续听闻与标作 i ≥ 1 的通用继续听闻行同时列出。照字面叠加会重复计算。正文按第 2 节的阈值定义、Remark 2 与分布特例的首轮概率处理，通用行从第 2 次接触起用。零阈值只在首次听到后进入拒绝状态。此解释对原文问题的对应关系很重要。
3. 漂移程序在 λ=2 时与表 1 相符，在 16 时未能通过原表数值的比对。t=4 的直接下界约 0.0007084，不足以判别。改取接近峰值的 21/5，以独立双重求和及显式尾界得到 0.00072304935758 以上，超过表中 0.000716 的舍入区间。该结果只针对预印本和文中所述模型，未断定偏差原因。脚本保留此差异说明。
4. 启动时只有一名传播者，平均曲线在零时为零。单靠紧集上的一致逼近不足以排除早停。第 7 节用二倍时间区间的激活与损失估计补足。第 8 节在两个不同尺度下直接研究随机人数，不将固定阈值的极限直接外推。
5. 数值计算、图和 Lean 均在本机重跑。原流程脚本只检查退出码及两个占位词，另行检查了 8 条定理的公理输出。仅出现 propext、Classical.choice、Quot.sound 或其子集。权重的离散不等式与分段有理不等式已覆盖，推广到实数的代数计算和所有分析、概率步骤仍由正文承担。

## 可核对文件

- [正文](../output/pdf/peaks.pdf) · [排版源码](../peaks.typ) · [独立生成图](peaks.svg)
- [精确证书算法](../verification/certify.py) · [证书输出](../verification/certificate.txt)
- [浮点诊断](../verification/diagnostics.py) · [数值结果](../verification/diagnostics.txt) · [绘图脚本](../verification/figure.py)
- [形式证明](../lean/Peak.lean) · [Lean 编译记录](../verification/lean-check.json) · [复现说明](../README.md)

本项目仍需要独立同行核查和终稿查新。署名、期刊选择及投稿须另行决定。
