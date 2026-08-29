# TencentHelp2api

腾讯元宝 (kf.qq.com) 转 OpenAI 兼容 API 代理。

将腾讯元宝的 SSE 流式接口封装为标准 OpenAI `/v1/chat/completions` 接口，支持所有兼容 OpenAI 协议的客户端（ChatGPT-Next-Web、LobeChat、OpenCode、codex、claude-code 等）。

## 功能特性

- ✅ **OpenAI 兼容接口** — `POST /v1/chat/completions`，支持流式 (SSE) 和非流式
- ✅ **动态 UserId** — 自动从元宝接口获取有效 userid，无需手动配置
- ✅ **Function Call 适配** — 自动检测并适配工具调用标记
- ✅ **HTTP 代理支持** — 支持通过 HTTP CONNECT 隧道访问，正确处理 chunked 编码
- ✅ **并发控制 & 超时 & 重试** — 内置请求限流、超时自动断开、失败重试
- ✅ **前端聊天界面** — 内置 Web 聊天页，支持多会话、历史持久化
- ✅ **管理后台** — 实时统计、配置热更新、功能开关
- ✅ **CORS 跨域** — 可配置允许的来源

## 快速开始

### 1. 安装运行

```bash
# 无需依赖，直接运行
node proxy.js
```

### 2. 访问

- 聊天页面：http://localhost:60809
- 管理后台：http://localhost:60809/admin
- 健康检查：http://localhost:60809/health

### 3. API 调用

```bash
curl http://localhost:60809/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "yuanbao",
    "messages": [{"role": "user", "content": "你好"}],
    "stream": true
  }'
```

## 配置

编辑 `config.json` 或在管理后台修改（支持热更新）：

| 配置项 | 默认值 | 说明 |
|--------|--------|------|
| `port` | `60809` | 监听端口 |
| `apiKey` | `""` | API Key，留空不鉴权 |
| `defaultUserId` | `""` | 回退 userid，动态获取失败时使用 |
| `maxConcurrent` | `20` | 最大并发请求数 |
| `requestTimeoutMs` | `60000` | 请求超时（毫秒） |
| `userIdTimeoutMs` | `30000` | 动态获取 userid 的请求超时（毫秒） |
| `retryCount` | `1` | 失败重试次数 |
| `retryDelayMs` | `1000` | 重试间隔（毫秒） |
| `corsOrigins` | `[]` | 允许的 CORS 来源，空数组=允许所有 |
| `functionCall.enabled` | `true` | 是否启用 Function Call 适配 |
| `logging.level` | `"info"` | 日志级别：debug / info / warn / error |

## Docker 部署

```bash
docker build -t tencenthelp2api .
docker run -d -p 60809:60809 --name tencenthelp2api tencenthelp2api
```

## 支持的模型

| 模型名 | 说明 |
|--------|------|
| `yuanbao` | 腾讯元宝 |
| `hunyuan` | 腾讯混元（同 yuanbao） |
| `tencent-yuanbao` | 别名 |

## API 接口

### `POST /v1/chat/completions`

OpenAI 兼容的聊天补全接口，支持 `stream: true/false`。

### `POST /v1/responses`

OpenAI Responses API（适配层）。

### `GET /v1/models`

返回可用模型列表。

### `GET /health`

健康检查，返回服务状态和统计信息。

### `GET /api/config` / `POST /api/config`

获取 / 更新配置（热更新）。

### `GET /api/stats`

获取运行统计数据。

## 项目结构

```
├── proxy.js              # 核心代理服务
├── config.json           # 配置文件
├── index.html            # 前端聊天页面
├── admin.html            # 管理后台
├── Dockerfile            # Docker 构建
├── ecosystem.config.js   # PM2 配置
├── yuanbao-proxy.service # systemd 服务
├── test.sh               # 测试脚本
└── README.md             # 说明文档
```

## License

MIT
