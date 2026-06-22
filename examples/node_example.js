// Node.js 调用示例 | Node.js Example
import OpenAI from 'openai';

// 初始化客户端 - 仅需修改 baseURL 和 apiKey
const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',          // 替换为你的蓝鹰API Key
  baseURL: 'https://ahg.codes/v1'  // 蓝鹰API地址
});

// ============ 示例1：基础对话 ============
console.log('=== 基础对话示例 ===');
const response = await client.chat.completions.create({
  model: 'gpt-4o',
  messages: [
    { role: 'system', content: 'You are a helpful assistant.' },
    { role: 'user', content: '介绍一下蓝鹰AI网关的核心优势' }
  ]
});
console.log(response.choices[0].message.content);

// ============ 示例2：流式输出 ============
console.log('\n=== 流式输出示例 ===');
const stream = await client.chat.completions.create({
  model: 'gpt-4o',
  messages: [
    { role: 'user', content: '写一首关于AI的诗' }
  ],
  stream: true
});

for await (const chunk of stream) {
  const content = chunk.choices[0]?.delta?.content || '';
  process.stdout.write(content);
}
console.log();

// ============ 示例3：Claude 模型调用 ============
console.log('\n=== Claude模型示例 ===');
const claudeResponse = await client.chat.completions.create({
  model: 'claude-4-sonnet',
  messages: [
    { role: 'user', content: '用中文分析一下大模型API中转站的市场前景' }
  ]
});
console.log(claudeResponse.choices[0].message.content);

// ============ 示例4：Gemini 模型调用 ============
console.log('\n=== Gemini模型示例 ===');
const geminiResponse = await client.chat.completions.create({
  model: 'gemini-2.5-pro',
  messages: [
    { role: 'user', content: 'Explain quantum computing in simple terms' }
  ]
});
console.log(geminiResponse.choices[0].message.content);

console.log('\n✅ 所有示例运行完成！');
console.log('📌 获取API Key请访问: https://ahg.codes');
