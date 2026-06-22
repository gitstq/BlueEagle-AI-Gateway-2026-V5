#!/bin/bash
# curl 调用示例 | curl Example
# 使用前请将 YOUR_API_KEY 替换为你的蓝鹰API Key

BASE_URL="https://ahg.codes/v1"
API_KEY="YOUR_API_KEY"

echo "=== 示例1：GPT-4o 基础对话 ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ]
  }' | python3 -m json.tool

echo -e "\n=== 示例2：GPT-4o 流式输出 ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "用三句话介绍蓝鹰AI网关"}
    ],
    "stream": true
  }'

echo -e "\n\n=== 示例3：Claude 4 Sonnet ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "claude-4-sonnet",
    "messages": [
      {"role": "user", "content": "What are the advantages of using an AI API gateway?"}
    ]
  }' | python3 -m json.tool

echo -e "\n=== 示例4：Gemini 2.5 Pro ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "Explain the concept of neural networks"}
    ]
  }' | python3 -m json.tool

echo -e "\n=== 示例5：GPT-4o-mini（低成本） ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o-mini",
    "messages": [
      {"role": "user", "content": "Say hello in 10 languages"}
    ]
  }' | python3 -m json.tool

echo -e "\n✅ 所有示例运行完成！"
echo "📌 获取API Key请访问: https://ahg.codes"
