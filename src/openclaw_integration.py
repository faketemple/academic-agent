#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
学术助手智能体 - OpenClaw 集成
提供与 OpenClaw 的接口，使得智能体可以通过 OpenClaw 调用
"""

import requests
import json
from typing import Dict, Any, Optional

# 服务配置
ACADEMIC_AGENT_URL = "http://localhost:8081"


class AcademicAgentClient:
    """学术助手智能体客户端"""
    
    def __init__(self, base_url: str = ACADEMIC_AGENT_URL):
        self.base_url = base_url
        self.session = requests.Session()
        self.session.headers.update({"Content-Type": "application/json"})
    
    def _request(self, endpoint: str, data: Dict) -> Dict:
        """发送请求"""
        try:
            response = self.session.post(
                f"{self.base_url}{endpoint}",
                json=data,
                timeout=60
            )
            response.raise_for_status()
            return response.json()
        except requests.exceptions.RequestException as e:
            return {"success": False, "error": str(e)}
    
    def health_check(self) -> Dict:
        """健康检查"""
        try:
            response = self.session.get(f"{self.base_url}/health", timeout=10)
            return response.json()
        except Exception as e:
            return {"status": "error", "message": str(e)}
    
    def search_papers(self, direction: str, keywords: list = None, 
                      year_range: list = None) -> Dict:
        """搜索论文"""
        data = {"direction": direction}
        if keywords:
            data["keywords"] = keywords
        if year_range:
            data["year_range"] = year_range
        return self._request("/api/v1/search", data)
    
    def find_innovations(self, papers: list, field: str) -> Dict:
        """查找创新点"""
        return self._request("/api/v1/innovations", {
            "papers": papers,
            "field": field
        })
    
    def check_direction(self, direction: str) -> Dict:
        """检查研究方向"""
        return self._request("/api/v1/check-direction", {
            "direction": direction
        })
    
    def generate_review(self, topic: str) -> Dict:
        """生成综述"""
        return self._request("/api/v1/review", {
            "topic": topic
        })
    
    def find_references(self, direction: str, criteria: dict = None) -> Dict:
        """查找参考论文"""
        data = {"direction": direction}
        if criteria:
            data["criteria"] = criteria
        return self._request("/api/v1/references", data)
    
    def assist_learning(self, paper: dict, goal: str = None) -> Dict:
        """辅助学习"""
        data = {"paper": paper}
        if goal:
            data["goal"] = goal
        return self._request("/api/v1/assist/learning", data)
    
    def assist_writing(self, section: str, content: str = None, 
                       references: list = None) -> Dict:
        """辅助写作"""
        data = {"section": section}
        if content:
            data["content"] = content
        if references:
            data["references"] = references
        return self._request("/api/v1/assist/writing", data)
    
    def plagiarism_check(self, text: str, threshold: float = 0.7) -> Dict:
        """论文查重"""
        return self._request("/api/v1/plagiarism-check", {
            "text": text,
            "threshold": threshold
        })
    
    def chat(self, message: str, context: dict = None) -> Dict:
        """通用聊天"""
        data = {"message": message}
        if context:
            data["context"] = context
        return self._request("/api/v1/chat", data)


def main():
    """测试客户端"""
    client = AcademicAgentClient()
    
    print("=== 健康检查 ===")
    print(json.dumps(client.health_check(), indent=2, ensure_ascii=False))
    
    print("\n=== 搜索论文 ===")
    result = client.search_papers("联邦学习", ["隐私保护"])
    print(f"找到 {result.get('count', 0)} 篇论文")
    
    print("\n=== 检查方向 ===")
    result = client.check_direction("多模态学习")
    print(f"方向：{result.get('data', {}).get('direction')}")
    print(f"存在：{result.get('data', {}).get('exists')}")
    
    print("\n=== 生成综述 ===")
    result = client.generate_review("深度学习")
    print(f"主题：{result.get('review', {}).get('topic')}")
    
    print("\n=== 写作辅助 ===")
    result = client.assist_writing("introduction")
    print(f"章节结构：{result.get('data', {}).get('structure')}")
    
    print("\n=== 查重检查 ===")
    result = client.plagiarism_check("这是一段测试文本")
    print(f"相似度：{result.get('data', {}).get('overall_similarity')}")
    print(f"安全：{result.get('data', {}).get('is_safe')}")


if __name__ == '__main__':
    main()
