# Resume Optimizer & JD Match · CVTailor

Resume optimizer and JD match: compare your resume with a job description line by line, show the proof for each requirement or mark it missing, and suggest edits that never invent experience, as tracked changes in your Word file.

## Features

- Break a job description into skills, certificates, experience and duties
- Show the resume sentence that proves each requirement, or mark it missing
- Suggest edits and flag the ones that need your real experience
- Write edits into your own Word resume as tracked changes
- Parsed on your computer; name and phone masked before AI

# 简历优化与JD岗位匹配 · CVTailor

把简历和岗位描述（JD）逐条对照：每条要求在简历里找出能证明它的原句，或标为“只有关键词”“缺失”；改写建议只重组你已经写过的事实，以修订的形式写回你自己的 Word 简历，在 Word / WPS 里逐条接受或拒绝。匹配分只作参考，以逐条证据为准。

## 能做什么

- **拆 JD**：把岗位描述拆成编号的行，分出岗位职责、任职要求、加分项，跳过薪资福利；按规则起草要求清单（硬技能、证书、学历、资历、软技能、职责），一行里同时写学历和年限时拆成两条。你正在用的模型可以改这份清单，每条要附上 JD 原句，CVTailor 逐字核对，找不到原句的丢掉；模型漏掉的常见技能和证书由插件按同义词表补上（K8s = Kubernetes、PG = PostgreSQL、英语六级 = CET-6 等，共 180 条）。
- **找证据**：每条要求在简历里检索最多 3 段候选（同义写法也算），并给出规则初判：经历、学历或证书里有相关内容 / 只在技能清单等处出现 / 没找到。
- **判断与核对**：由模型判断每条是“有证据”“只有关键词”还是“缺失”，并引用简历原句。CVTailor 在简历里逐字查找引用：找不到的、抄自 JD 的、硬技能和证书的引用里没有出现这项技能的，都退回（标为“证据不符”），回到待判断。
- **改写不编造**：模型可以改写某一段，或在某段后面加一行。改写里出现原段落没有的数字、技能、证书、公司或产品名，CVTailor 直接退回；需要新事实的位置写成“[待补充：…]”，由你填真实经历或删掉。“参与”改成“主导”这类升级用词会提醒。
- **写回你的 Word**：.docx 简历在原文件的副本上写修订（`w:ins` / `w:del`，作者 CVTailor），只改动到的词，其余格式、页眉页脚、图片原样保留；写完回读：拒绝全部修订等于原文、接受全部等于改写，其他部件逐字节不变。文本框、超链接、域、已有修订的段落不写，列为“需要手动改”。PDF 和文本简历按读出的内容新建一份 .docx，改写同样是修订。
- **岗位对照表**：另导出一份 .docx：逐条证据（要求、结论、简历原句和出处）、改写建议、需要你补充的真实经历、参考匹配分和它的算法。

支持 .docx、.pdf（要有文字层，左右两栏排版会按先左后右读）、.txt、.md。扫描件会被拒绝，并提示用 Word 版或先 OCR；旧版 .doc / .wps 请先另存为 .docx。

参考匹配分：硬技能权重 3，证书、学历、资历 2，其余 1，加分项减半；有证据得 1、只有关键词 0.5、缺失 0，还没判断的按规则初判估计。

## 隐私

文件在本机解析和生成；只把 JD 和必要的简历片段交给你正在用的模型。交出去之前，姓名、手机和座机、邮箱、身份证号、住址、生日、微信 / QQ 号、个人主页链接都换成〔姓名1〕〔手机1〕这样的代号；写 Word 文件时再换回原文。对照记录存在本机 `~/.cvtailor/sessions/`（.docx 简历另存一份副本用来写修订），最多保留 30 份。CVTailor 本身不调用任何模型。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| Cursor、Claude Code、Codex | `node dist/bin/cvtailor.cjs install` 登记 MCP 服务，对模型说“按这个 JD 帮我改简历”。工具：`prepare_resume_match`、`set_jd_requirements`、`get_match_batch`、`submit_match_verdicts`、`get_match_report`、`submit_resume_edits`、`export_tailored_resume`、`open_cvtailor_panel` |
| DeepSeek Harness | 插件包 `dsh-resume-optimizer-jd-match-cvtailor`：模型技能、右侧栏页面、`/cvtailor resume=<简历> jd=<JD 文件或文字>` 指令 |
| 本机页面 | `cvtailor serve`：选简历、粘贴 JD 开始对照（要求清单用规则草稿），看逐条证据、人工确认、撤掉改写、下载两份 Word；“一键示例”用的是随包的虚构简历和岗位 |
| 命令行 | 见下 |

```sh
cvtailor prepare --resume 简历.docx --jd 岗位.txt --json          # 或 --jd-text "<JD>"；读文件、打码、起草要求
cvtailor requirements --session <编号> --file requirements.json  # 交要求清单；或 --draft 用规则草稿
cvtailor verify --session <编号> --verdicts verdicts.json        # 交结论，逐字核对引用
cvtailor batch --session <编号>                                  # 下一批（含被退回的）
cvtailor report --session <编号>                                 # 逐条证据表、参考分、带编号的简历段落
cvtailor edits --session <编号> --edits edits.json               # 交改写，核对不编造
cvtailor export --session <编号> [--out 目录] [--table-only]     # 写修订版简历和岗位对照表（--table-only 只写对照表）；默认放在简历旁边
cvtailor demo                                                   # 用虚构示例跑一遍
```

格式：

- 要求：`{"category":"hard_skill|soft_skill|certificate|education|experience|duty|other","text":"Go","quote":"JD 原句","keywords":["Go","Golang"],"preferred":false}`
- 结论：`{"id":"Q3","verdict":"evidenced|keyword_only|missing","quotes":["简历原句"],"note":"理由"}`
- 改写：`{"block":"P12","text":"改写后的整段","sources":["P12"],"requirements":["Q3"]}`，或 `{"after":"P12","text":"新加的一行"}`

## 局限

- 要求清单的规则草稿只认常见写法和同义词表里的技能；行业专有技能、隐含要求要靠模型补。
- 判断证据靠模型，插件只能保证引用真实存在、不能保证判断正确；请自己过一遍逐条证据。
- 不编造的检查覆盖数字、同义词表里的技能、英文专有名词和“××公司 / 大学 / 《…》”之类的名称；换个说法的新事实（比如没写过的职责）查不出来，所以每条修订都要你在 Word 里过目再接受。
- 文本框、超链接、域里的文字不写修订；PDF 简历新建的 .docx 是简单排版，不还原原 PDF 的版式。
- 不保证通过任何 ATS 筛选或获得面试。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-resume-optimizer-jd-match-cvtailor
```

### Claude Code, Codex and Cursor

```bash
npx -y resume-optimizer-jd-match-cvtailor-mcp@latest install
```

The same program also runs as `cvtailor mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/cvtailor.html

```bash
cvtailor --help
```
