# k-text-utf16

K0027 · 双字节编码转换 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

UTF-16 大端或小端到 UTF-8，支持可选 BOM 检测与逐标量原文字节位置。截断代理对返回高代理起点，奇数尾字节返回其位置，失败不追加。一次读取完整切片，不保留跨调用解码状态。

## 架构与安装

公开接口与实现位于 [`text_utf16.k`](text_utf16.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import text_utf16;`：

```sh
k add kense-labs/k-text-utf16 --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](text_utf16.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：ASCII、汉字和高低代理各自两端点组成的六个码元两两组合，取大端字节前缀 0–4。按显式合法组合与补充平面样本比较文本、标量位置和错误偏移。大小端 BOM、组合标记和截断见端到端。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
