# 谷歌访问助手（修复版 v3.0.1）

v3.0.1 修复：v3.0.0 的 PAC 规则里有一行中文注释，Chrome 要求 pacScript 只能是 ASCII 文本，整份 PAC 被拒收、代理不生效；本版把那行注释改成英文，代理规则本身一字未改。

修复版的做法：

- 扩展升级到 Manifest V3，只做分流：Google 相关域名走本地核心，其他全部直连
- 本地核心用 mihomo（Clash Meta 内核），节点用你自己的订阅或自建节点，不连任何第三方下发服务器
- 砍掉远程拉配置、上报网址、48 小时过期

## 使用
Chrome 打开 chrome://extensions，开开发者模式，「加载已解压的扩展程序」选 extension 文件夹；也可以把 谷歌访问助手修复版.crx 拖进扩展页安装（被 Chrome 拦截时用前一种）

## 文件

- extension/ 扩展本体（MV3）
- 谷歌访问助手修复版.crx 签名好的扩展包
- core/config.example.yaml 核心配置模板（不含任何真实节点）
- 启动核心.bat 一键启动本地核心
