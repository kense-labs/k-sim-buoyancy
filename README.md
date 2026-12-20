# k-sim-buoyancy

K1516 · 浮力近似 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 阿基米德浮力与排开体积计算器，按物体底部高度与液面高计算浸没高度与排开流体体积，拒绝负尺寸与非正密度。

## 架构与安装

根门面 [`sim_buoyancy.k`](sim_buoyancy.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import sim_buoyancy;`：

```sh
k add kense-labs/k-sim-buoyancy --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](sim_buoyancy.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：底面高度、物体高、液面高度与流体密度共 24 组浮力验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
