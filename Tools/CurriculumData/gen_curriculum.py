"""Unified JSON -> Swift codegen for all Rainbow Guardians curriculum tracks.

Usage:
    python3 Tools/CurriculumData/gen_curriculum.py [OUT_SWIFT]
    python3 Tools/CurriculumData/gen_curriculum.py --check [OUT_SWIFT]
"""

from __future__ import annotations

import argparse
from collections import Counter
import os
import sys

BASE = os.path.dirname(os.path.abspath(__file__))
if BASE not in sys.path:
    sys.path.insert(0, BASE)

from codegen_core import SchemaError, write_swift_output
from track_validators import (
    emit_chinese_lessons,
    emit_early_levels,
    emit_primary_curriculum,
    emit_toddler_specs,
    load_chinese_lessons,
    load_early_levels,
    load_primary_curriculum,
    load_toddler_specs,
)


def generate_swift(base_dir: str) -> tuple[str, dict[str, int]]:
    subjects, qrows = load_primary_curriculum(base_dir)
    valid_unit_ids = {s[6] for s in subjects}
    early_levels = load_early_levels(base_dir)
    toddler_specs = load_toddler_specs(base_dir, valid_unit_ids)
    chinese_lessons = load_chinese_lessons(base_dir)

    lines: list[str] = [
        "import Foundation",
        "",
        "// MARK: - 统一课程数据（由 Tools/CurriculumData/gen_curriculum.py 生成，勿手工改结构）",
        "",
        "public enum CurriculumData {",
        "",
    ]
    lines.extend(emit_primary_curriculum(subjects, qrows))
    lines.append("")
    lines.extend(emit_early_levels(early_levels))
    lines.append("")
    lines.extend(emit_toddler_specs(toddler_specs))
    lines.append("")
    lines.extend(emit_chinese_lessons(chinese_lessons))
    lines.append("}")

    stats = {
        "units": len(subjects),
        "questions": len(qrows),
        "early_levels": len(early_levels),
        "toddler_specs": len(toddler_specs),
        "chinese_lessons": sum(len(v) for v in chinese_lessons.values()),
    }
    print("units", len(subjects), "questions", len(qrows))
    print(Counter((s[0], s[1]) for s in subjects))
    print(
        f"early_levels {stats['early_levels']} "
        f"toddler_specs {stats['toddler_specs']} "
        f"chinese_lessons {stats['chinese_lessons']}"
    )
    return "\n".join(lines) + "\n", stats


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Validate curriculum JSONs and generate Swift data.")
    parser.add_argument(
        "output",
        nargs="?",
        default=os.path.join(BASE, "CurriculumData.swift"),
        help="Target Swift output path",
    )
    parser.add_argument(
        "--check",
        action="store_true",
        help="Validate JSON schemas and verify the generated Swift file is up to date without writing.",
    )
    args = parser.parse_args(argv)

    try:
        content, _ = generate_swift(BASE)
    except SchemaError as exc:
        print(f"Schema validation failed: {exc}", file=sys.stderr)
        return 1

    ok = write_swift_output(args.output, content, check_only=args.check)
    if args.check:
        if not ok:
            print(f"Out of date: {args.output} does not match generated output.", file=sys.stderr)
            return 1
        print("check ok:", args.output)
    else:
        print("wrote", args.output)
    return 0


if __name__ == "__main__":
    sys.exit(main())
