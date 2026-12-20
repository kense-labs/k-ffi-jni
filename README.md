# k-ffi-jni

K1035 · 虚拟机接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

JNI 虚拟机方法调用桥，在未决 Java 异常或局部引用帧耗尽时阻断调用，防止 VM 协议违例。

## 架构与安装

根门面 [`ffi_jni.k`](ffi_jni.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ffi_jni;`：

```sh
k add kense-labs/k-ffi-jni --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ffi_jni.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：未决异常标志、局部引用槽位 0..4 与对象/方法 ID 合法性共 48 组调用校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
