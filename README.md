# k-num-percent

K0178 · 百分比运算 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

万分比(basis points, 0..10000)精确百分比算术，采用四舍五入(half-up)计算占比值，拒绝负总额或越界比例。

## 架构与安装

根门面 [`num_percent.k`](num_percent.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_percent;`：

```sh
k add kense-labs/k-num-percent --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_percent.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：总额 {0,100,250} 与万分比 {-1,0,2500,5000,10000,10001}，核对 0% 与 100% 边界及互补比例守恒。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
