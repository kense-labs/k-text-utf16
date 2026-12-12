# 有限域契约验证

- 实现提交 `73645d5ffc988f2bb027a0a713215cf75ee2d3e2`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为UTF-16 大端或小端到 UTF-8，支持可选 BOM 检测与逐标量原文字节位置。截断代理对返回高代理起点，奇数尾字节返回其位置，失败不追加。一次读取完整切片，不保留跨调用解码状态。
- [独立判据及枚举](model.k) 生成 180 个观察值，期望为真的有 56 个，为假的有 124 个。
- 输入边界为ASCII、汉字和高低代理各自两端点组成的六个码元两两组合，取大端字节前缀 0–4。按显式合法组合与补充平面样本比较文本、标量位置和错误偏移。大小端 BOM、组合标记和截断见端到端。
- 契约文件 SHA-256 为 `279ebe3b1c850090bd862150f8e7b7ce739b69340e5e80dcce7e9cd52ce79348`。

## 结果

```text
states: 359 generated, 180 distinct, 0 left on queue, depth 2
actions (times enabled): Done=179 Evaluate=179
VERDICT: PASS
states: 361 generated, 181 distinct, 0 left on queue, depth 2
actions (times enabled): Done=180 Evaluate=180
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `low < 0xdc00` 改为 `low <= 0xdc00` 后，第 84 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
