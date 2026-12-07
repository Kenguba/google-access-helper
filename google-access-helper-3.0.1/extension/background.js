// 谷歌访问助手（修复版）后台
// 原理：把 Chrome 的代理设为一条 PAC 规则——
//   Google 相关域名 -> 本地核心 127.0.0.1:7890（mihomo，节点来自你自己的订阅）
//   其他所有域名   -> DIRECT 直连
// 不连任何远程服务器，不拉配置，不上报任何数据，没有过期时间。

const PAC_DATA = `
function FindProxyForURL(url, host) {
  var P = "PROXY 127.0.0.1:7890";
  var suffixes = [
    "googleapis.com",
    "gstatic.com",
    "googleusercontent.com",
    "googlevideo.com",
    "gmail.com",
    "googlemail.com",
    "youtube.com",
    "youtu.be",
    "ytimg.com",
    "ggpht.com",
    "google-analytics.com",
    "googletagmanager.com",
    "googleadservices.com",
    "googlesyndication.com",
    "google.com.hk",
    "chrome.com",
    "chromium.org",
    "android.com",
    "firebaseio.com",
    "firebaseapp.com",
    "recaptcha.net",
    "google.dev",
    "blogger.com",
    "blogspot.com"
  ];
  for (var i = 0; i < suffixes.length; i++) {
    if (host === suffixes[i] || dnsDomainIs(host, "." + suffixes[i])) return P;
  }
  // google country domains: google.com / google.co.jp / google.com.sg / google.de
  if (/(^|\\.)google\\.[a-z]{2,3}(\\.[a-z]{2})?$/.test(host)) return P;
  if (/(^|\\.)google\\.com(\\.[a-z]{2})?$/.test(host)) return P;
  return "DIRECT";
}
`;

async function applyProxy() {
  const { enabled } = await chrome.storage.local.get({ enabled: true });
  if (enabled) {
    await chrome.proxy.settings.set({
      value: { mode: "pac_script", pacScript: { data: PAC_DATA } },
      scope: "regular",
    });
    await chrome.action.setBadgeText({ text: "" });
  } else {
    await chrome.proxy.settings.set({
      value: { mode: "system" },
      scope: "regular",
    });
    await chrome.action.setBadgeText({ text: "关" });
    await chrome.action.setBadgeBackgroundColor({ color: "#888888" });
  }
}

chrome.runtime.onInstalled.addListener(applyProxy);
chrome.runtime.onStartup.addListener(applyProxy);
chrome.storage.onChanged.addListener((changes, area) => {
  if (area === "local" && changes.enabled) applyProxy();
});
