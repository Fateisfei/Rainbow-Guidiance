"""Unit tests for Tools/CurriculumData schema validation and codegen."""

from __future__ import annotations

import json
import os
import shutil
import tempfile
import unittest

from codegen_core import SchemaError
import gen_curriculum
from track_validators import (
    load_chinese_lessons,
    load_early_levels,
    load_primary_curriculum,
    load_toddler_specs,
)

BASE = os.path.dirname(os.path.abspath(__file__))


def _edit_json(path: str, mutator) -> None:
    with open(path, "r", encoding="utf-8") as fh:
        data = json.load(fh)
    mutator(data)
    with open(path, "w", encoding="utf-8") as fh:
        json.dump(data, fh, ensure_ascii=False)


class CodegenTests(unittest.TestCase):
    def test_repo_data_validates_and_matches_generated_swift(self) -> None:
        swift_out = os.path.abspath(
            os.path.join(BASE, "..", "..", "RainbowGuardians", "Models", "CurriculumData.swift")
        )
        rc = gen_curriculum.main(["--check", swift_out])
        self.assertEqual(rc, 0)

    def test_early_levels_rejects_wrong_addition_options(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "early_levels.json")
            shutil.copy(os.path.join(BASE, "early_levels.json"), path)
            # Level 13 (index 12) is visualAdd 1+1=2; drop 2 from answerOptions
            _edit_json(path, lambda data: data[12].__setitem__("answerOptions", [1, 3, 4]))
            with self.assertRaises(SchemaError):
                load_early_levels(tmp)

    def test_toddler_specs_rejects_unknown_unit_id(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "toddler_specs.json")
            shutil.copy(os.path.join(BASE, "toddler_specs.json"), path)
            _edit_json(path, lambda data: data[0].__setitem__("unitID", "g2v1u1"))
            with self.assertRaises(SchemaError):
                load_toddler_specs(tmp, {"g1v1u1", "g2v1u1"})

    def test_chinese_lessons_rejects_missing_answer_in_options(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "chinese_lessons.json")
            shutil.copy(os.path.join(BASE, "chinese_lessons.json"), path)
            _edit_json(path, lambda data: data["oneToThree"][0].__setitem__("options", ["o", "e", "i"]))
            with self.assertRaises(SchemaError):
                load_chinese_lessons(tmp)

    def test_primary_curriculum_rejects_duplicate_options(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            for fname in os.listdir(BASE):
                if fname.endswith(".json"):
                    shutil.copy(os.path.join(BASE, fname), os.path.join(tmp, fname))
            path = os.path.join(tmp, "q1.json")
            _edit_json(path, lambda data: data[0][4].__setitem__(1, data[0][4][0]))
            with self.assertRaises(SchemaError):
                load_primary_curriculum(tmp)


if __name__ == "__main__":
    unittest.main()
