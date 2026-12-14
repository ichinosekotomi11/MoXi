<img align="right" width="96" src="Assets.xcassets/AppIcon.appiconset/icon.png" alt="墨习图标">

# 墨习 MoXi

在 iPad 上用 Apple Pencil 或手指临摹汉字。从一个字的起收笔练起，也可以在一张长纸上写完整篇《滕王阁序》。

**[下载最新版 IPA](https://github.com/ichinosekotomi11/MoXi/releases/latest)** · iPadOS 17 及以上 · 需要自行签名

## 开始练习

- 点左上角的篇名选字帖，或到「书库」搜索维基文库、从古文岛网页选文、粘贴文章。保存前可删改段落、转换简体，最多 10000 个练习字。
- 「单字」可逐字练习。「整篇」每行六字，双指滑纸。开启仅用 Apple Pencil 后，单指即可滚动。
- 钢笔采用斜切笔尖，轻提收锋。中性笔适合小字，柔笔更饱满。笔型右侧的更多菜单还提供毛笔、秀丽笔和铅笔。
- 在「笔锋」调整收锋和长按拉直时间。双击切换橡皮，捏合跟随系统设置。部分手势需要兼容的 Apple Pencil 和 iPadOS 17.5 及以上。
- 单字可分享图片，整篇导出长页 PDF。笔迹和字帖保存在本机，卸载前请导出作品。

## 安装与构建

下载的 IPA 未签名，需使用自己的签名和设备描述文件。也可以在 Mac 上用 Xcode 打开 MoXi.xcodeproj，选择 MoXi 目标，在 Signing & Capabilities 中选择自己的 Team，设置唯一的 Bundle Identifier，然后选中已连接的 iPad，按 Command + R。

在项目根目录执行以下命令可生成未签名的 IPA 和校验文件。已用 Xcode 27.2 构建验证。

```sh
./build.sh
cd dist
shasum -a 256 -c MoXi-1.6-unsigned.ipa.sha256
```

[Ink.swift](Ink.swift) 包含采样滤波、钢笔配置和矢量轮廓。搜索 GoodnotesPenConfig 可调节平滑度、线宽上下限和收锋长度。[Mo.swift](Mo.swift) 负责手势、画布、书库与本地存储。

## 已知限制

整篇画布按六行分块保存。跨块的单笔可能被裁切，撤销只覆盖附近的分块。含橡皮或颗粒铅笔的分块在 PDF 中以位图合成。搜索会向维基文库发送关键词，网页内容由相应站点提供，请核对正文和使用权限。

## 字体

[Fonts](Fonts) 收录霞鹜文楷、马善政、志莽行书、刘建毛草、龙藏和站酷小薇体。各字体附带对应的 SIL Open Font License 文件，授权范围限于相应字体。
