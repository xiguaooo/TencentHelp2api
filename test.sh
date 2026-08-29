#!/bin/bash
# ============================================================
#  元宝 OpenAI 代理 - 测试脚本
#  用法: bash test.sh [base_url]
#  默认: http://localhost:8080
# ============================================================
BASE="${1:-http://localhost:8080}"
echo "测试目标: $BASE"
echo ""

# 1. 健康检查
echo "=== 1. 健康检查 ==="
curl -s "$BASE/health" | python3 -m json.tool 2>/dev/null || curl -s "$BASE/health"
echo ""

# 2. 模型列表
echo "=== 2. 模型列表 GET /v1/models ==="
curl -s "$BASE/v1/models" | python3 -m json.tool 2>/dev/null || curl -s "$BASE/v1/models"
echo ""

# 3. 非流式对话
echo "=== 3. 非流式对话 POST /v1/chat/completions (stream=false) ==="
curl -s "$BASE/v1/chat/completions" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "yuanbao",
    "messages": [{"role": "user", "content": "微信怎么改密码？简短回答"}],
    "stream": false
  }' | python3 -m json.tool 2>/dev/null | head -30
echo ""

# 4. 流式对话
echo "=== 4. 流式对话 POST /v1/chat/completions (stream=true) ==="
curl -sN "$BASE/v1/chat/completions" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "yuanbao",
    "messages": [{"role": "user", "content": "你好"}],
    "stream": true
  }' | head -20
echo ""

# 5. 旧接口兼容性
echo "=== 5. 旧接口兼容 GET /kfbackend/api/webSearchStrategyJudge ==="
curl -s "$BASE/kfbackend/api/webSearchStrategyJudge?query=test&userid=test" | head -c 200
echo ""

echo ""
echo "=== 测试完成 ==="
