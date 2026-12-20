# google-access-helper
<p align="center"><img width="15%" src="./logo.png" /></p>
<h1 align="center">谷歌访问助手</h1>

**本软件可永久免费使用！**

分成两组，先看你是哪一组：

---

## 一、直接使用（已经配置好，拿来就能用）

这一组不用填节点，下载整包双击安装就行。注意只下载 crx 不行，crx 只是扩展那一半，真正跑流量的是核心，整包里两件都有。

- [仓库整包下载](https://codeload.github.com/Kenguba/google-access-helper/zip/refs/heads/master)（含傻瓜式安装脚本，Windows / macOS / Linux 都可以）

- [v3.0.1 发布页](https://github.com/Kenguba/google-access-helper/releases/tag/v3.0.1) · [google-access-helper-3.0.1.crx 直下](https://github.com/Kenguba/google-access-helper/releases/download/v3.0.1/google-access-helper-3.0.1.crx)（17,834 B，最新版，单独下载不能用，要配整包里的核心）

- [v3.0.0 发布页](https://github.com/Kenguba/google-access-helper/releases/tag/v3.0.0) · [google-access-helper-3.0.0.crx 直下](https://github.com/Kenguba/google-access-helper/releases/download/v3.0.0/google-access-helper-3.0.0.crx)（17,260 B）

- [全部发布](https://github.com/Kenguba/google-access-helper/releases)

安装流程五步，只装一次，以后开机什么都不用做：

1. 下载：点上面「仓库整包下载」，解压，进 [google-access-helper-3.0.1](https://github.com/Kenguba/google-access-helper/tree/master/google-access-helper-3.0.1) 文件夹

2. 运行安装脚本：Windows 双击 [install.bat](https://github.com/Kenguba/google-access-helper/blob/master/google-access-helper-3.0.1/install.bat)，macOS / Linux 终端运行 `sh install.sh`（[install.sh](https://github.com/Kenguba/google-access-helper/blob/master/google-access-helper-3.0.1/install.sh)）；脚本自动按你的系统和芯片下载对应版 mihomo 核心、装到固定文件夹、设置开机自启（隐藏运行）、马上启动核心，并自动打开 Chrome 扩展页

3. 装扩展：在打开的扩展页右上角开开发者模式，点「加载已解压的扩展程序」，选安装文件夹里的 `extension` 文件夹；Chrome 不许任何程序替你静默装扩展，这一步只能手动点一次；扩展页地址是 `chrome://extensions`，GitHub 和 Chrome 都不许网页直接点开这个地址，所以脚本自动帮你打开，不用自己点

4. 打开 Google：点浏览器右上角扩展图标看到「本地核心运行中」，打开 Google 就能用；以后每次开机核心自动在后台跑，直接打开 Google

卸载：运行 [uninstall.bat](https://github.com/Kenguba/google-access-helper/blob/master/google-access-helper-3.0.1/uninstall.bat)（Windows）或 [uninstall.sh](https://github.com/Kenguba/google-access-helper/blob/master/google-access-helper-3.0.1/uninstall.sh)（macOS / Linux），再去扩展页移除扩展。

---



## 二、自己配置（教你把自己的节点填进去）

这一组是配置版：仓库里不含任何人的节点，你把自己的节点填好再按上面流程安装。已经配置好、拿来就能用的完整包不公开发布，只自己用。

1. 下载整包解压，进 [google-access-helper-3.0.1](https://github.com/Kenguba/google-access-helper/tree/master/google-access-helper-3.0.1) 文件夹

2. 填节点：把你的节点填进 `core/config.yaml`（模板是 `core/config.example.yaml`，照模板格式把服务器、端口、UUID、公钥换成你自己的）；包里已有 `core/config.yaml` 时跳过这步，脚本直接用它

3. 填完回到上面第一组第 2 步，运行安装脚本，装扩展，打开 Google

节点只存在你自己电脑的 `core/config.yaml` 里，不要把填好节点的文件上传到公开仓库。
