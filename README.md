# SME 决赛 24 小时协作台

决赛 48 小时（周六 08:30 发题 → 周日 09:00 签到开赛）的四人协作时间线单页站点。

## 本地预览

直接用浏览器打开 `index.html` 即可，无需构建、无任何外部依赖。

## 部署到 GitHub Pages

本仓库已启用 GitHub Pages（main 分支根目录），访问地址：

```
https://chan070905-alt.github.io/sme-final-hub/
```

首次部署后若 404，等待 1–2 分钟让 Pages 构建完成，强制刷新即可。

## 更新内容

修改 `index.html` 后提交推送：

```bash
git add index.html
git commit -m "更新协作台内容"
git push
```

约 1 分钟后线上自动生效。

## 说明

- 纯静态单文件，所有样式与脚本内联，离线可正常打开。
- 页面中的分工选择与当前阶段判断保存在访问者浏览器本地（localStorage / URL hash），不上传服务器。
- 腾讯文档、Canva 链接为团队内部共享文件，请勿把本仓库设为需要对外保密时使用。
