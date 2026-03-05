#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
学术助手智能体 - 单元测试
"""

import pytest
import sys
import os

# 添加 src 目录到路径
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'src'))

from academic_agent import AcademicAgent, PaperInfo


@pytest.fixture
def agent():
    """创建智能体实例"""
    return AcademicAgent()


@pytest.fixture
def sample_paper():
    """示例论文"""
    return PaperInfo(
        title="Test Paper on Deep Learning",
        authors=["Zhang, Wei", "Li, Ming"],
        abstract="This paper presents a novel deep learning approach...",
        keywords=["deep learning", "neural networks", "AI"],
        venue="NeurIPS",
        year=2023,
        url="https://example.com/paper",
        citations=50
    )


@pytest.fixture
def sample_papers():
    """示例论文列表"""
    return [
        PaperInfo(
            title=f"Paper {i} on Machine Learning",
            authors=[f"Author {i}"],
            abstract=f"Abstract for paper {i} about machine learning...",
            keywords=["machine learning", "AI"],
            venue="ICML",
            year=2023 - i,
            url=f"https://example.com/paper{i}",
            citations=100 - i * 10
        )
        for i in range(5)
    ]


class TestAcademicAgent:
    """测试学术智能体"""

    def test_init(self, agent):
        """测试初始化"""
        assert agent is not None
        assert agent.config is not None
        assert 'api_base' in agent.config

    def test_search_papers(self, agent):
        """测试论文搜索"""
        papers = agent.search_papers_by_direction("联邦学习", ["隐私保护"])
        assert isinstance(papers, list)
        assert len(papers) > 0
        assert isinstance(papers[0], PaperInfo)

    def test_check_direction(self, agent):
        """测试方向检查"""
        result = agent.check_direction_exists("深度学习")
        assert isinstance(result, dict)
        assert 'direction' in result
        assert 'exists' in result
        assert 'paper_count' in result

    def test_generate_review(self, agent, sample_papers):
        """测试综述生成"""
        review = agent.generate_review("机器学习", sample_papers)
        assert review is not None
        assert review.topic == "机器学习"
        assert isinstance(review.main_findings, list)
        assert isinstance(review.future_directions, list)

    def test_find_innovations(self, agent, sample_papers):
        """测试创新点发现"""
        innovations = agent.find_innovation_points(sample_papers, "人工智能")
        assert isinstance(innovations, list)
        # 可能返回空列表，取决于论文内容

    def test_find_references(self, agent):
        """测试参考论文查找"""
        papers = agent.find_reference_papers("强化学习")
        assert isinstance(papers, list)

    def test_assist_learning(self, agent, sample_paper):
        """测试学习辅助"""
        result = agent.assist_paper_learning(sample_paper, "理解核心方法")
        assert isinstance(result, dict)
        assert 'contributions' in result
        assert 'key_points' in result
        assert 'learning_path' in result

    def test_assist_writing(self, agent):
        """测试写作辅助"""
        result = agent.assist_paper_writing("introduction")
        assert isinstance(result, dict)
        assert 'structure' in result
        assert 'writing_tips' in result

    def test_plagiarism_check(self, agent):
        """测试查重功能"""
        text = "This is a sample text for plagiarism checking."
        result = agent.assist_plagiarism_check(text)
        assert isinstance(result, dict)
        assert 'overall_similarity' in result
        assert 'is_safe' in result
        assert 'risk_level' in result

    def test_process_request(self, agent):
        """测试请求处理"""
        # 测试搜索请求
        result = agent.process_request('search_papers', {'direction': 'AI'})
        assert result['success'] is True
        assert 'data' in result

        # 测试无效请求
        result = agent.process_request('invalid_action', {})
        assert result['error'] is not None


class TestPaperInfo:
    """测试论文信息数据结构"""

    def test_paper_creation(self, sample_paper):
        """测试论文创建"""
        assert sample_paper.title == "Test Paper on Deep Learning"
        assert len(sample_paper.authors) == 2
        assert sample_paper.year == 2023

    def test_paper_serialization(self, sample_paper):
        """测试论文序列化"""
        from dataclasses import asdict
        data = asdict(sample_paper)
        assert isinstance(data, dict)
        assert data['title'] == sample_paper.title


if __name__ == '__main__':
    pytest.main([__file__, '-v'])
