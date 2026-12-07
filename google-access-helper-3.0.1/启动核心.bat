@echo off
chcp 65001 >nul
title 谷歌访问助手 - 本地核心（不要关这个窗口，关了 Google 就打不开）
cd /d %~dp0core
echo 本地核心启动中，端口 7890，只给谷歌访问助手扩展用
echo 需要先把 mihomo.exe（Clash Meta 内核）放进 core 文件夹，
echo 并把 config.example.yaml 改名为 config.yaml、填上你自己的节点
mihomo.exe -f config.yaml
pause
