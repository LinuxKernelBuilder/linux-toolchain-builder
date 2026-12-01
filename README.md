# linux-toolchain-builder

用锁定的 GNU Binutils 源码构建交叉汇编器和链接器，并验证目标 ELF。

运行 `./run.sh /tmp/tools aarch64-linux-gnu`。目标支持 x86_64-lfs-linux-gnu、aarch64-linux-gnu、riscv64-linux-gnu。此仓库提供 binutils；GCC、glibc 自举由 linux-lfs-builder 的书籍步骤负责。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。
