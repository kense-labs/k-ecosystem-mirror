# k-ecosystem-mirror

K1992 · 依赖镜像目录 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

依赖离线镜像目录定位器，按 (pkg_id, version) 匹配镜像副本并强制仅返回已校验完整的镜像节点。

## 架构与安装

根门面 [`ecosystem_mirror.k`](ecosystem_mirror.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ecosystem_mirror;`：

```sh
k add kense-labs/k-ecosystem-mirror --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ecosystem_mirror.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：包 ID、版本号与镜像完整性标记共 16 组镜像定位验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
