# k-text-utf16

K0027 · 双字节编码转换 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

UTF-16 大端或小端到 UTF-8，支持可选 BOM 检测与逐标量原文字节位置。截断代理对返回高代理起点，奇数尾字节返回其位置，失败不追加。一次读取完整切片，不保留跨调用解码状态。

## 使用与验证

在消费项目运行 `k add kense-labs/k-text-utf16` 和 `k lock`，然后在源码中使用 `import text_utf16;`。

[实现](text_utf16.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

ASCII、汉字和高低代理各自两端点组成的六个码元两两组合，取大端字节前缀 0–4。按显式合法组合与补充平面样本比较文本、标量位置和错误偏移。大小端 BOM、组合标记和截断见端到端。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
