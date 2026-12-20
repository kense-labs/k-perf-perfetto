# k-perf-perfetto

K1186 · 性能轨迹交换 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Perfetto 轨迹包交换转换器，校验轨道 UUID 非零、包时间戳严格单调不减与负载字节上限。

## 架构与安装

根门面 [`perf_perfetto.k`](perf_perfetto.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import perf_perfetto;`：

```sh
k add kense-labs/k-perf-perfetto --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](perf_perfetto.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：轨道 UUID、时间戳单调性与包字节数共 32 组轨迹转换校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
