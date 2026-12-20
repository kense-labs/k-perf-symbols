# k-perf-symbols

K1195 · 采样地址映射 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

采样地址符号化映射器，将指令指针（IP）匹配至有序半开函数区间 [start, end) 并返回函数 ID 与函数内偏移。

## 架构与安装

根门面 [`perf_symbols.k`](perf_symbols.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import perf_symbols;`：

```sh
k add kense-labs/k-perf-symbols --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](perf_symbols.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：采样 IP 跨 2 个函数半开区间与未映射空洞共 24 组地址符号化验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
