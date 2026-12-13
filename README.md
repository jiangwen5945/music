# music · 声轨（musicdl Web 播放器）

一个基于 [CharlesPikachu/musicdl](https://github.com/CharlesPikachu/musicdl) 的网页版音乐搜索 / 播放 / 下载器。
搜索结果是流式返回的（SSE），一首解析好就立刻出现，不用等整页加载。

- 支持音乐源：咪咕（默认开启）、网易云、酷我、QQ 音乐
- 播放走后端代理，支持拖动进度条（HTTP Range）
- 封面、同步歌词、下载进度实时显示

> ⚠️ 仅供学习和研究使用，请尊重各音乐平台版权与使用条款。搜索与解析逻辑全部来自 musicdl。

## 本地运行

```bash
python3 -m venv .venv
.venv/bin/pip install -r app/requirements.txt
PORT=8899 .venv/bin/python app/app.py
# 打开 http://127.0.0.1:8899
```

macOS 也可以直接双击 `启动音乐播放器.command`。

> 端口别用 5000：macOS 的 AirPlay 接收会占用它。

## GitHub Pages 说明

Pages 只能托管静态文件，跑不了 Python 后端，所以 `docs/` 是**纯前端静态版**：

- 页面本身能打开，但搜索、播放、下载都需要后端
- 本机启动后端后，在 Pages 地址后加 `?api=http://127.0.0.1:8899` 即可连上
  例：`https://<你的用户名>.github.io/music/?api=http://127.0.0.1:8899`
- 连接成功后提示条会自动消失；地址会记在 localStorage，下次直接打开也行

后端已开启 CORS，允许 `*`，方便静态页面跨域调用（本地自用即可，别暴露到公网）。

## 目录结构

```
app/app.py         Flask 后端：SSE 流式搜索 / 音频代理(Range) / 封面 / 下载
app/static/        本地版界面（index.html / style.css / app.js）
docs/              GitHub Pages 静态版（相对路径 + 后端地址提示条）
```

## 已做的兼容处理

`app/app.py` 的 `_safe_search` 兼容了 musicdl 2.14+ 移除了 `_search(progress_id=...)` 参数的变化，
否则搜索会一直返回 0 条结果（原版异常被内部吞掉了）。

## Credits

- 搜索与解析：[CharlesPikachu/musicdl](https://github.com/CharlesPikachu/musicdl)
- 网页界面：musicdl 仓库自带示例 `claudeai-modern-web-music-player`
