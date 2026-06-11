#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""匿名化 skill 内置参考模板的封面区个人信息。

用法（在 starter 仓库根目录）：
  python3 tools/anonymize_template.py \
    --input skill/assets/swun_banshi1_reference.docx \
    --output skill/assets/swun_banshi1_reference.docx

替换策略：逐个 w:t 文本节点做子串替换（替换表见 REPLACEMENTS）；
完成后全包扫描敏感词，仍有命中则退出码非零。
"""

from __future__ import annotations

import argparse
import io
import sys
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

W_NS = "http://schemas.openxmlformats.org/wordprocessingml/2006/main"
NS = {"w": W_NS}

# 敏感词 → 占位符（顺序执行；长串在前避免部分覆盖）
REPLACEMENTS = [
    ("基于GAN的安全图像水印研究与应用", "＿＿＿＿＿＿＿＿＿＿＿＿"),
    ("高春琴", "＿＿＿"),
    ("郭现峰", "＿＿＿"),
    ("冯万忠", "＿＿＿"),
    ("网络与信息安全", "＿＿＿＿＿＿＿"),
    ("密码学", "＿＿＿"),
    ("计算机与人工智能", "＿＿＿＿＿＿＿＿"),
    ("2025 年 6月 6 日", "    年  月  日"),
    ("2025 年 6 月 10  日", "    年  月  日"),
    ("数字水印模型图", "示例插图"),
    ("常见攻击对比实验", "示例数据表"),
]

# 匿名化完成后全包不得再出现的关键词
FORBIDDEN = ["高春琴", "郭现峰", "冯万忠", "220854", "数字水印", "GAN的安全图像水印"]


def _register_namespaces(xml_bytes: bytes) -> None:
    for _event, (prefix, uri) in ET.iterparse(
            io.BytesIO(xml_bytes), events=["start-ns"]):
        ET.register_namespace(prefix or "", uri)


def anonymize_document_xml(doc_xml: bytes) -> bytes:
    _register_namespaces(doc_xml)
    tree = ET.ElementTree(ET.fromstring(doc_xml))
    for t in tree.getroot().iter(f"{{{W_NS}}}t"):
        if not t.text:
            continue
        for old, new in REPLACEMENTS:
            if old in t.text:
                t.text = t.text.replace(old, new)
    buf = io.BytesIO()
    tree.write(buf, xml_declaration=True, encoding="UTF-8")
    return buf.getvalue()


def scan_forbidden(docx_path: Path) -> list[str]:
    hits = []
    with zipfile.ZipFile(docx_path) as z:
        for name in z.namelist():
            data = z.read(name)
            try:
                text = data.decode("utf-8")
            except UnicodeDecodeError:
                continue
            for kw in FORBIDDEN:
                if kw in text:
                    hits.append(f"{name}: {kw}")
    return hits


def scan_repo(root: Path) -> list[str]:
    """全仓敏感词扫描（文本文件 + docx 解包），排除黑名单脚本自身与 .git。"""
    hits: list[str] = []
    self_path = Path(__file__).resolve()
    for p in sorted(root.rglob("*")):
        if not p.is_file() or ".git" in p.parts:
            continue
        if p.resolve() == self_path:
            continue
        if p.suffix == ".docx":
            hits.extend(f"{p}: {h}" for h in scan_forbidden(p))
            continue
        try:
            text = p.read_text(encoding="utf-8")
        except (UnicodeDecodeError, OSError):
            continue
        for kw in FORBIDDEN:
            if kw in text:
                hits.append(f"{p}: {kw}")
    return hits


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--scan-repo", type=Path, metavar="DIR",
                        help="仅扫描目录敏感词，不做替换")
    args = parser.parse_args()

    if args.scan_repo:
        hits = scan_repo(args.scan_repo.resolve())
        if hits:
            print("SCAN FAIL — 发现敏感词：", file=sys.stderr)
            for h in hits:
                print("  -", h, file=sys.stderr)
            return 1
        print("SCAN OK: 全仓零命中")
        return 0

    if not args.input or not args.output:
        parser.error("--input/--output 必填（或改用 --scan-repo DIR）")

    with zipfile.ZipFile(args.input, "r") as zin:
        entries = []
        for name in zin.namelist():
            data = zin.read(name)
            if name == "word/document.xml":
                data = anonymize_document_xml(data)
            entries.append((name, data))

    tmp = args.output.with_suffix(".tmp.docx")
    with zipfile.ZipFile(tmp, "w", compression=zipfile.ZIP_DEFLATED) as zout:
        for name, data in entries:
            zout.writestr(name, data)
    tmp.replace(args.output)

    hits = scan_forbidden(args.output)
    if hits:
        print("ANONYMIZE FAIL — 仍含敏感词：", file=sys.stderr)
        for h in hits:
            print("  -", h, file=sys.stderr)
        return 1
    print(f"ANONYMIZE OK: {args.output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
