# k-binaryfmt-resources

K1177 · 可执行资源读取 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

可执行文件内嵌资源目录读取器，按 (type_id, res_id) 定位资源切片并严格校验偏移+长度不越出资源段。

## 架构与安装

根门面 [`binaryfmt_resources.k`](binaryfmt_resources.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import binaryfmt_resources;`：

```sh
k add kense-labs/k-binaryfmt-resources --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](binaryfmt_resources.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：类型 ID、资源 ID 与切片越界共 24 组资源打开校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
