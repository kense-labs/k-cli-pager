# k-cli-pager

K0809 · 分页浏览 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

终端文本分页器，按页高切分行区间并计算总页数与起止行号，越界页码与非法页高返回结构化错误。

## 架构与安装

根门面 [`cli_pager.k`](cli_pager.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cli_pager;`：

```sh
k add kense-labs/k-cli-pager --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](cli_pager.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：总行数 0..7、页高 0..3 与请求页码 0..3 共 48 组分页窗口验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
