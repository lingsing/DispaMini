<img src="Icon.png" width="96" alt="Dispa Mini">

# Dispa Mini

[English](#english) · [简体中文](#简体中文)

## English

**Align two external displays on a Mac mini.** If your pointer jumps up or down as it crosses from a portrait monitor to a landscape one, choose a point on the shared edge where you want it to cross. Dispa Mini keeps the main display fixed and shifts the other display in the macOS layout. macOS handles pointer movement.

This independent adaptation of [Dispa by Yuhang](https://github.com/MichaelYuhe/Dispa) replaces the built-in display requirement with a main external display. It supports exactly two active external displays in extended mode. Turn off mirroring. The interface uses both Chinese and English.

### Build and open

Use macOS 14 or later and Xcode or Command Line Tools with Swift 5.10 or later. The script builds locally and uses an ad hoc signature. It does not install a login item.

```sh
git clone https://github.com/lingsing/DispaMini.git
cd DispaMini
bash scripts/build-app.sh
open build/DispaMini.app
```

### Align

1. Click **开始对齐** (Start alignment). Move the pointer to the edge of the secondary display closest to the main display.
2. Use the arrow keys or scroll to move the main display’s crosshair. Space recenters it.
3. Click to apply the arrangement or press Esc to cancel. Use **Undo** to revert the last change during the session.

A single crossing point cannot compensate for every difference in pixel density. Saved layouts support the main display on the left, below or on the right. To reopen the window, click the display icon in the menu bar.

## 简体中文

**让 Mac mini 的两台外接显示器在指定位置对齐。** 一台竖屏、一台横屏，鼠标跨屏时常会突然跳高或跳低。选择一个常用的跨屏位置，Dispa Mini 会固定主屏，只调整副屏在 macOS 中的相对位置。鼠标移动仍由系统处理。

本项目基于 [Yuhang 的 Dispa](https://github.com/MichaelYuhe/Dispa) 独立改编，以外接主屏取代原版要求的内置屏。仅支持恰好两台处于扩展模式的外接显示器，请关闭镜像。当前应用界面为中英文混合。

### 编译与启动

需要 macOS 14 或更高版本，以及包含 Swift 5.10 或更高版本的 Xcode 或命令行工具。编译脚本在本机签名，不会添加登录启动项。

```sh
git clone https://github.com/lingsing/DispaMini.git
cd DispaMini
bash scripts/build-app.sh
open build/DispaMini.app
```

### 校准双屏

1. 点击 **开始对齐**，将指针移到副屏靠近主屏的那条边。
2. 用方向键或滚轮调整主屏的十字准星，按空格键可居中。
3. 点击应用排列，按 Esc 取消。应用后可在本次运行期间点击 **Undo** 撤销上一次更改。

如果两块屏幕的像素密度不同，一个校准点无法保证整条边都对齐。主屏位于副屏左侧、下方或右侧时可以保存布局。关闭窗口后，点击菜单栏的双屏图标可重新打开。

## License / 许可

[MIT](LICENSE) · Original project © 2026 Yuhang · [Upstream source / 原始源码](https://github.com/MichaelYuhe/Dispa/tree/104b151)
