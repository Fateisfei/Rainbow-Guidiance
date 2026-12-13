"""Shared schema validation and Swift codegen helpers for Tools/CurriculumData."""

from __future__ import annotations

from contextlib import contextmanager
import json
import os
from typing import Any, Iterable, Optional, Sequence


class SchemaError(Exception):
    """Raised when an input JSON file violates its track schema."""

    def __init__(self, path: str, message: str) -> None:
        self.path = path
        self.message = message
        super().__init__(f"[{path}] {message}")


class ValidationContext:
    """Tracks the current file/record path for actionable schema error messages."""

    def __init__(self, root: str) -> None:
        self._stack: list[str] = [root]

    @property
    def location(self) -> str:
        return "".join(self._stack)

    @contextmanager
    def push(self, segment: str):
        self._stack.append(segment)
        try:
            yield
        finally:
            self._stack.pop()

    def fail(self, message: str) -> None:
        raise SchemaError(self.location, message)


def load_json(path: str) -> Any:
    """Load a UTF-8 JSON file, raising SchemaError on I/O or parse failure."""
    try:
        with open(path, "r", encoding="utf-8") as fh:
            return json.load(fh)
    except (OSError, json.JSONDecodeError) as exc:
        raise SchemaError(os.path.basename(path), f"无法读取或解析 JSON: {exc}") from exc


def require_dict(ctx: ValidationContext, value: Any, allowed_keys: Optional[Iterable[str]] = None) -> dict[str, Any]:
    if not isinstance(value, dict):
        ctx.fail(f"期望对象(dict)，实际为 {type(value).__name__}")
    if allowed_keys is not None:
        allowed = set(allowed_keys)
        unknown = sorted(set(value.keys()) - allowed)
        if unknown:
            ctx.fail(f"包含未定义字段: {', '.join(unknown)}")
    return value


def require_list(ctx: ValidationContext, value: Any, min_len: int = 0) -> list[Any]:
    if not isinstance(value, list):
        ctx.fail(f"期望数组(list)，实际为 {type(value).__name__}")
    if len(value) < min_len:
        ctx.fail(f"数组长度至少为 {min_len}，实际为 {len(value)}")
    return value


def require_str(ctx: ValidationContext, value: Any, non_empty: bool = True) -> str:
    if not isinstance(value, str):
        ctx.fail(f"期望字符串，实际为 {type(value).__name__}")
    if non_empty and not value.strip():
        ctx.fail("字符串不能为空")
    return value


def require_int(
    ctx: ValidationContext,
    value: Any,
    min_val: Optional[int] = None,
    max_val: Optional[int] = None,
) -> int:
    # bool is a subclass of int in Python; reject booleans explicitly.
    if isinstance(value, bool) or not isinstance(value, int):
        ctx.fail(f"期望整数，实际为 {type(value).__name__}")
    if min_val is not None and value < min_val:
        ctx.fail(f"整数 {value} 小于最小值 {min_val}")
    if max_val is not None and value > max_val:
        ctx.fail(f"整数 {value} 大于最大值 {max_val}")
    return value


def require_bool(ctx: ValidationContext, value: Any) -> bool:
    if not isinstance(value, bool):
        ctx.fail(f"期望布尔值，实际为 {type(value).__name__}")
    return value


def require_enum(ctx: ValidationContext, value: Any, choices: Sequence[str]) -> str:
    s = require_str(ctx, value, non_empty=True)
    if s not in choices:
        ctx.fail(f"非法枚举值 '{s}'，允许值: {', '.join(choices)}")
    return s


def require_unique(ctx: ValidationContext, items: Sequence[Any], label: str = "元素") -> None:
    seen = set()
    for item in items:
        if item in seen:
            ctx.fail(f"{label}存在重复值: {item!r}")
        seen.add(item)


def escape_swift(text: str) -> str:
    """Escape a Python string for embedding inside a Swift string literal."""
    return (
        text.replace("\\", "\\\\")
        .replace("\"", "\\\"")
        .replace("\n", "\\n")
        .replace("\r", "\\r")
        .replace("\t", "\\t")
    )


def swift_str(text: str) -> str:
    return f"\"{escape_swift(text)}\""


def write_swift_output(path: str, content: str, check_only: bool = False) -> bool:
    """Write Swift output or verify it matches existing file when check_only=True.

    Returns True if up-to-date (in check mode) or written successfully.
    """
    if check_only:
        if not os.path.exists(path):
            return False
        with open(path, "r", encoding="utf-8") as fh:
            return fh.read() == content

    os.makedirs(os.path.dirname(os.path.abspath(path)), exist_ok=True)
    with open(path, "w", encoding="utf-8") as fh:
        fh.write(content)
    return True
