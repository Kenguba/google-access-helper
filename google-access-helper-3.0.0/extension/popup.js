const statusEl = document.getElementById("coreStatus");
const btn = document.getElementById("toggle");

async function refresh() {
  const { enabled } = await chrome.storage.local.get({ enabled: true });
  btn.textContent = enabled ? "暂停" : "启动";
  btn.className = enabled ? "" : "off";
  if (!enabled) {
    statusEl.innerHTML = '<span class="bad">已暂停，全部直连</span>';
    return;
  }
  try {
    const r = await fetch("http://127.0.0.1:9090/version", { cache: "no-store" });
    const j = await r.json();
    statusEl.innerHTML =
      '<span class="ok">本地核心运行中</span>（mihomo ' + (j.version || "") + "）";
  } catch (e) {
    statusEl.innerHTML =
      '<span class="bad">本地核心没在跑</span><br>先双击「启动核心.bat」再用，不然 Google 打不开';
  }
}

btn.addEventListener("click", async () => {
  const { enabled } = await chrome.storage.local.get({ enabled: true });
  await chrome.storage.local.set({ enabled: !enabled });
  refresh();
});

refresh();
