# 蓝鹰AI网关 API 接口文档

## 基础信息

- **Base URL**: `https://ahg.codes/v1`
- **认证方式**: Bearer Token（在请求头中携带 `Authorization: Bearer YOUR_API_KEY`）
- **接口规范**: 完全兼容 OpenAI API 规范

## 获取 API Key

1. 访问 [https://ahg.codes](https://ahg.codes)
2. 注册账号（支持手机号/邮箱注册）
3. 注册即送免费测试额度
4. 在控制台中获取 API Key

## 支持的接口

### 1. Chat Completions

**端点**: `POST /v1/chat/completions`

**请求参数**:

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| model | string | ✅ | 模型名称 |
| messages | array | ✅ | 消息列表 |
| stream | boolean | ❌ | 是否流式输出（默认false） |
| temperature | float | ❌ | 温度参数（0-2） |
| max_tokens | integer | ❌ | 最大生成token数 |
| top_p | float | ❌ | 核采样参数 |

**支持模型列表**:

| 模型名称 | 模型系列 |
|---------|---------|
| gpt-4o | OpenAI |
| gpt-4o-mini | OpenAI |
| gpt-4-turbo | OpenAI |
| gpt-3.5-turbo | OpenAI |
| o1 | OpenAI |
| o3-mini | OpenAI |
| claude-4-sonnet | Anthropic |
| claude-4-opus | Anthropic |
| claude-3.5-sonnet | Anthropic |
| claude-3.5-haiku | Anthropic |
| gemini-2.5-pro | Google |
| gemini-2.5-flash | Google |
| gemini-2.0-flash | Google |

### 2. Models

**端点**: `GET /v1/models`

返回当前可用的所有模型列表。

## 错误码说明

| HTTP状态码 | 说明 |
|-----------|------|
| 200 | 请求成功 |
| 400 | 请求参数错误 |
| 401 | 认证失败（API Key无效或余额不足） |
| 429 | 请求频率超限 |
| 500 | 服务器内部错误 |
| 503 | 服务暂时不可用（模型维护中） |

## 计费说明

- 充值比例：1元人民币 = 1美元额度
- 消耗倍率：0.09x（官方价格的9%）
- 额度永久有效，不清零
- 按量计费，用多少扣多少

## 技术支持

如有任何问题，请访问 [https://ahg.codes](https://ahg.codes) 联系在线客服。
