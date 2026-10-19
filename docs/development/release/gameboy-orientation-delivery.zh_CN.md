<p align="right"><a href="gameboy-orientation-delivery.md">English</a> · <strong>简体中文</strong></p>

# Game Boy 方向更新：十四游戏验收交付

历史验收构建：本页绑定 COM13 已安装的 1.9 方向镜像。随后源码／交付包版本递增到 1.10，功能源码与游戏未变，见[1.10 使用说明](gameboy-1.10-form.zh_CN.md)及[当前固件](gameboy-firmware.zh_CN.md)。1.10 尚未烧录或新增设备验收。

2026-10-19，COM13 完整安装本次横屏／安卓模式更新及十四款预装游戏后，用户反馈
“测试通过”。此反馈确认本轮实际操作，不新增未提供的逐项测试清单、手柄型号／固件、
全部游戏通关或耐久结论。

## 本地完整包

归档目录：`artifacts/releases/GameBoy-1.9-orientation-14games/`。
完整镜像：`FoloToy-GameBoy-orientation-14games-full.bin`，8,388,608 字节。
明确完整安装时从 `0x0` 写入，覆盖固件、游戏、存档、设置和配对，包含原十四款游戏。
此前不含游戏的清洁镜像不是本次交付包；历史包保留。
版本标记仍为 1.9，通过以下哈希识别本次更新，10 月 14 日旧包不包含本次功能。

| 产物 | SHA-256 |
| --- | --- |
| 十四游戏完整 BIN | `3adbf6c3145da2c5d46d285567dae8e6d675e2d5048f599b0144766832a300f7` |
| 应用 | `172cb244dfe43d83a6d80acaf7339f41fb44831066bf7d156c6eda6fa7eae5fd` |
| 匹配 ELF | `06da8b194bf6f17d8ad62c9ea494832068e21369f8f0986bc71223441568d1be` |

目录保留完整镜像／校验侧车、应用、ELF／MAP、合并固件、引导、分区表、初始存档镜像、
烧录参数及 `manifest.json`。十份复制文件、应用／ELF 身份、组件／分区一致性和十四款
ROM 名称／哈希均已核对；ROM 分区与归档的十四游戏 1.9 包一致。
本次归档没有重新构建或再次烧录。

## 使用

- 暂停第六项循环当前游戏的竖屏、横屏、横屏翻转，继续后生效，菜单保持竖屏。
- 设置第四项循环并保存后续游戏的默认方向，不改变当前会话；无配置默认竖屏。
- 横屏时逆时针横握，翻转时顺时针横握；按键保持游戏语义，长按机身 OK 或 Select 暂停。
- Xbox 模式无法识别时可尝试兼容的 BLE HID 安卓模式；ESP32-C3 仍不支持经典蓝牙、
  USB 或 2.4 GHz 接收器。

完整操作见[1.9 使用／更新表单](gameboy-1.9-form.zh_CN.md)，实现及兼容边界见
[游戏方向](../gameboy-orientation.zh_CN.md)。

## 验证及仓库范围

Build：PASS，ESP-IDF 5.5.3，沿用实测应用。
Host tests：PASS，43 组、0 失败，复用未变化的有效结果。
Device tests：PASS，完整写入／哈希、35 秒匹配启动身份及用户本轮测试反馈，COM13 已释放。
Unverified：全部手柄／固件、反复回连、全部游戏通关、断电存档、耐久和仪器性能测试。
Windows 未执行 Bash 门禁入口，使用原生命令及 actionlint 检查。
详细证据与历史见[验证记录](../gameboy-validation.zh_CN.md)。

同步到现有 Git 仓库的内容仅为源码、测试和双语文档，ROM、完整固件、ELF／MAP、存档
及原始日志仅本地保留，不创建标签、GitHub Release 或社区发布。
源码提交以 Git 历史为准，本地 manifest 绑定准确二进制身份。
