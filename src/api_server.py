#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
学术助手智能体 - Flask API 服务
提供 RESTful API 接口供外部调用
"""

from flask import Flask, request, jsonify
from flask_cors import CORS
import json
import logging
from datetime import datetime
from src.academic_agent import AcademicAgent, PaperInfo

app = Flask(__name__)
CORS(app)

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

# 初始化智能体
agent = AcademicAgent()


@app.route('/health', methods=['GET'])
def health_check():
    """健康检查接口"""
    return jsonify({
        'status': 'healthy',
        'timestamp': datetime.now().isoformat(),
        'service': 'academic-agent'
    })


@app.route('/api/v1/search', methods=['POST'])
def search_papers():
    """
    搜索论文接口
    
    Request:
    {
        "direction": "研究方向",
        "keywords": ["关键词 1", "关键词 2"],
        "year_range": [2020, 2024]
    }
    """
    try:
        data = request.json
        papers = agent.search_papers_by_direction(
            direction=data.get('direction', ''),
            keywords=data.get('keywords'),
            year_range=tuple(data.get('year_range', [])) if data.get('year_range') else None
        )
        return jsonify({
            'success': True,
            'count': len(papers),
            'papers': [vars(p) for p in papers]
        })
    except Exception as e:
        logger.error(f"Search error: {e}")
        return jsonify({'success': False, 'error': str(e)}), 500


@app.route('/api/v1/innovations', methods=['POST'])
def find_innovations():
    """
    查找创新点接口
    
    Request:
    {
        "papers": [...],
        "field": "研究领域"
    }
    """
    try:
        data = request.json
        papers = [PaperInfo(**p) for p in data.get('papers', [])]
        innovations = agent.find_innovation_points(papers, data.get('field', ''))
        return jsonify({
            'success': True,
            'count': len(innovations),
            'innovations': [vars(i) for i in innovations]
        })
    except Exception as e:
        logger.error(f"Innovation error: {e}")
        return jsonify({'success': False, 'error': str(e)}), 500


@app.route('/api/v1/check-direction', methods=['POST'])
def check_direction():
    """
    检查研究方向接口
    
    Request:
    {
        "direction": "研究方向"
    }
    """
    try:
        data = request.json
        result = agent.check_direction_exists(data.get('direction', ''))
        return jsonify({'success': True, 'data': result})
    except Exception as e:
        logger.error(f"Check direction error: {e}")
        return jsonify({'success': False, 'error': str(e)}), 500


@app.route('/api/v1/review', methods=['POST'])
def generate_review():
    """
    生成综述接口
    
    Request:
    {
        "topic": "综述主题",
        "papers": [...]  # 可选
    }
    """
    try:
        data = request.json
        review = agent.generate_review(data.get('topic', ''), data.get('papers'))
        return jsonify({
            'success': True,
            'review': vars(review)
        })
    except Exception as e:
        logger.error(f"Review error: {e}")
        return jsonify({'success': False, 'error': str(e)}), 500


@app.route('/api/v1/references', methods=['POST'])
def find_references():
    """
    查找参考论文接口
    
    Request:
    {
        "direction": "研究方向",
        "criteria": {...}
    }
    """
    try:
        data = request.json
        papers = agent.find_reference_papers(
            data.get('direction', ''),
            data.get('criteria')
        )
        return jsonify({
            'success': True,
            'count': len(papers),
            'papers': [vars(p) for p in papers]
        })
    except Exception as e:
        logger.error(f"References error: {e}")
        return jsonify({'success': False, 'error': str(e)}), 500


@app.route('/api/v1/assist/learning', methods=['POST'])
def assist_learning():
    """
    辅助论文学习接口
    
    Request:
    {
        "paper": {...},
        "goal": "学习目标"
    }
    """
    try:
        data = request.json
        paper = PaperInfo(**data.get('paper', {}))
        result = agent.assist_paper_learning(paper, data.get('goal'))
        return jsonify({'success': True, 'data': result})
    except Exception as e:
        logger.error(f"Learning assist error: {e}")
        return jsonify({'success': False, 'error': str(e)}), 500


@app.route('/api/v1/assist/writing', methods=['POST'])
def assist_writing():
    """
    辅助论文写作接口
    
    Request:
    {
        "section": "章节名",
        "content": "已有内容",
        "references": [...]
    }
    """
    try:
        data = request.json
        result = agent.assist_paper_writing(
            data.get('section', ''),
            data.get('content'),
            data.get('references')
        )
        return jsonify({'success': True, 'data': result})
    except Exception as e:
        logger.error(f"Writing assist error: {e}")
        return jsonify({'success': False, 'error': str(e)}), 500


@app.route('/api/v1/plagiarism-check', methods=['POST'])
def plagiarism_check():
    """
    论文查重接口
    
    Request:
    {
        "text": "待检查文本",
        "threshold": 0.7
    }
    """
    try:
        data = request.json
        result = agent.assist_plagiarism_check(
            data.get('text', ''),
            data.get('threshold', 0.7)
        )
        return jsonify({'success': True, 'data': result})
    except Exception as e:
        logger.error(f"Plagiarism check error: {e}")
        return jsonify({'success': False, 'error': str(e)}), 500


@app.route('/api/v1/chat', methods=['POST'])
def chat():
    """
    通用聊天接口
    
    Request:
    {
        "message": "用户消息",
        "context": {...}
    }
    """
    try:
        data = request.json
        message = data.get('message', '').lower()
        
        # 简单意图识别
        if any(kw in message for kw in ['搜索', '查找', '论文']):
            # 调用搜索
            direction = data.get('direction', 'general')
            papers = agent.search_papers_by_direction(direction)
            return jsonify({
                'success': True,
                'response': f"找到 {len(papers)} 篇相关论文",
                'papers': [vars(p) for p in papers[:5]]
            })
        elif any(kw in message for kw in ['创新', '创新点']):
            return jsonify({
                'success': True,
                'response': "请提供相关论文列表，我将帮您分析创新点"
            })
        elif any(kw in message for kw in ['综述', 'review']):
            topic = data.get('topic', 'research')
            review = agent.generate_review(topic)
            return jsonify({
                'success': True,
                'response': "综述生成完成",
                'review': vars(review)
            })
        elif any(kw in message for kw in ['写作', 'write']):
            return jsonify({
                'success': True,
                'response': "我可以帮助您进行论文写作，请指定章节（abstract/introduction/method/experiment/conclusion）"
            })
        elif any(kw in message for kw in ['查重', 'plagiarism']):
            return jsonify({
                'success': True,
                'response': "请提供待检查的文本内容"
            })
        else:
            return jsonify({
                'success': True,
                'response': "我是学术助手智能体，可以帮助您：1)搜索论文 2)发现创新点 3)生成综述 4)辅助写作 5)论文查重。请告诉我您的需求。"
            })
    except Exception as e:
        logger.error(f"Chat error: {e}")
        return jsonify({'success': False, 'error': str(e)}), 500


@app.errorhandler(404)
def not_found(e):
    return jsonify({'error': 'Not found'}), 404


@app.errorhandler(500)
def server_error(e):
    return jsonify({'error': 'Internal server error'}), 500


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument('--host', default='0.0.0.0', help='Host')
    parser.add_argument('--port', type=int, default=8080, help='Port')
    parser.add_argument('--debug', action='store_true', help='Debug mode')
    args = parser.parse_args()
    
    logger.info(f"Starting Academic Agent API server on {args.host}:{args.port}")
    app.run(host=args.host, port=args.port, debug=args.debug)
