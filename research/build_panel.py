"""Rebuild the local review page after updating the evidence files."""
import json
from html import escape
from pathlib import Path

base = Path(__file__).resolve().parent
candidates = json.loads((base/'candidates.json').read_text(encoding='utf8'))
check = json.loads((base.parent/'verification/lean-check.json').read_text(encoding='utf8'))
ok = (check['passed'] and check['exitCode']==0 and not check['hasSorry']
      and not check['hasAdmit'] and 'sorryAx' not in check['stdout']
      and check['stdout'].count('depends on axioms')==8)
status = '8 条引理编译通过' if ok else '引理验证未通过'
parts = ['''<!doctype html>
<html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>随机认知模型 · 研究记录</title>
<style>
*{box-sizing:border-box}body{margin:auto;padding:32px 5% 64px;max-width:1060px;color:#172735;background:#fafbf9;font:16px/1.8 "Microsoft YaHei",sans-serif}
header{display:flex;flex-wrap:wrap;justify-content:space-between;color:#006562;border-bottom:2px solid #006562;font-weight:bold;padding:6px 0;letter-spacing:.08em}
h1{font-size:clamp(27px,4vw,40px);line-height:1.35;margin:28px 0 10px} h2{font-size:23px;margin:12px 0 2px}h3{font-size:17px;margin:24px 0 4px}
p{margin:6px 0} a{color:#006562;text-underline-offset:4px}nav{display:flex;flex-wrap:wrap;gap:8px 22px;margin:16px 0}
article{border-top:1px solid #adbfbd;padding:16px 0}figure{margin:24px 0;background:white;padding:18px}img{width:100%}
figcaption,small{color:#495960;font-size:14px}b{color:#006562}summary{cursor:pointer;color:#006562;font-weight:600;padding:7px 0}
aside{border-left:4px solid #a75925;background:#fcf3e7;padding:12px 16px;margin:12px 0}footer{border-top:2px solid #006562;margin-top:20px}
</style><body><header><span>概率论 · 统计物理</span><span>2026 / 12 / 14</span></header>
<main><h1>传播峰值与随机认知阈值</h1>
<p>研究对象是最初只有一名传播者、人与人均匀接触的 Maki–Thompson 模型。阈值为零的人第一次听到就拒绝传播。</p>
<nav><a href="../output/pdf/peaks.pdf">阅读英文证明稿 ↗</a><a href="../README.md">中文导读</a><a href="log.md">查新与复核记录</a><a href="../peaks.typ">可编辑稿</a><a href="candidates.json">候选数据</a></nav>
<aside>两项原文问题均有解析证明稿。期刊终稿与全部引用尚未核全，尚无独立同行评审。下方分数只用于本项目选题。</aside>
<figure><img src="peaks.svg" alt="左图为泊松均值与峰值关系，右图为均匀阈值下的缩放峰值"><figcaption>图 1　泊松峰值在均值约 1.67 处达到最大，均匀阈值下的峰值乘以 k+1 后趋近 0.27203。图中曲线和点由原始漂移系数独立计算。</figcaption></figure>''']
for i, item in enumerate(candidates,1):
    src = item['sources'][0]
    scores = ' / '.join(map(str,item['scores'].values()))
    c = {k:escape(v) for k,v in item.items() if isinstance(v,str)}
    parts.append(f'''<article><small>0{i}　{c["location"]}　·　{c["scope"]}</small>
    <h2>{c["title"]}</h2><p>{c["question"]}</p><p><b>{c["result"]}</b></p>
    <details><summary>原文依据与待核项</summary>
    <p><a href="{escape(src["url"])}">原文 {escape(src["claim"])}</a></p>
    <p>文献已知范围为{c["knownBoundary"]}</p><p>{c["proposedContribution"]}</p>
    <p>推导信心较{c["confidence"]}{c["blocker"]}</p>
    <small>意义 / 可行性 / 形式化可行性 / 查新证据　{scores}　（各项满分 5）</small></details></article>''')
parts.append(f'''</main><footer><h3>核验记录 · Lean 4.19.0</h3><p>{status}，覆盖离散恒等式与不等式。全文解析证明与概率极限仍需人工复核。</p>
<nav><a href="../lean/Peak.lean">Lean 源码</a><a href="../verification/lean-check.json">编译记录</a>
<a href="../verification/certificate.txt">有理数证书</a><a href="../verification/certify.py">证书算法</a>
<a href="../verification/diagnostics.txt">独立复算</a><a href="../verification/diagnostics.py">复算代码</a>
<a href="../verification/figure.py">绘图脚本</a></nav></footer></body></html>''')
(base/'index.html').write_text('\n'.join(parts),encoding='utf8')
