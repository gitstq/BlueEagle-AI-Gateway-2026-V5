# Python 调用示例 | Python Example

from openai import OpenAI

# 初始化客户端 - 仅需修改 base_url 和 api_key
client = OpenAI(
    api_key="YOUR_API_KEY",          # 替换为你的蓝鹰API Key
    base_url="https://ahg.codes/v1"  # 蓝鹰API地址
)

# ============ 示例1：基础对话 ============
print("=== 基础对话示例 ===")
response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "介绍一下蓝鹰AI网关的核心优势"}
    ]
)
print(response.choices[0].message.content)

# ============ 示例2：流式输出 ============
print("\n=== 流式输出示例 ===")
stream = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "user", "content": "写一首关于AI的诗"}
    ],
    stream=True
)
for chunk in stream:
    if chunk.choices[0].delta.content:
        print(chunk.choices[0].delta.content, end="", flush=True)
print()

# ============ 示例3：Claude 模型调用 ============
print("\n=== Claude模型示例 ===")
response = client.chat.completions.create(
    model="claude-4-sonnet",
    messages=[
        {"role": "user", "content": "用中文分析一下大模型API中转站的市场前景"}
    ]
)
print(response.choices[0].message.content)

# ============ 示例4：Gemini 模型调用 ============
print("\n=== Gemini模型示例 ===")
response = client.chat.completions.create(
    model="gemini-2.5-pro",
    messages=[
        {"role": "user", "content": "Explain quantum computing in simple terms"}
    ]
)
print(response.choices[0].message.content)

# ============ 示例5：多轮对话 ============
print("\n=== 多轮对话示例 ===")
messages = [
    {"role": "system", "content": "你是一个专业的技术顾问。"}
]
questions = [
    "什么是API网关？",
    "它在大模型场景中有什么优势？",
    "如何选择一个好的AI API中转服务？"
]
for q in questions:
    messages.append({"role": "user", "content": q})
    response = client.chat.completions.create(
        model="gpt-4o-mini",
        messages=messages
    )
    answer = response.choices[0].message.content
    print(f"Q: {q}\nA: {answer}\n")
    messages.append({"role": "assistant", "content": answer})

print("\n✅ 所有示例运行完成！")
print("📌 获取API Key请访问: https://ahg.codes")
