import os
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from deepclean.setup import setup, doctor, claude_target
from deepclean.cli import main


class SetupTests(unittest.TestCase):
    def test_setup_preserves_custom_command(self):
        with tempfile.TemporaryDirectory() as folder:
            with patch.dict(os.environ, {"CLAUDE_CONFIG_DIR": folder}), patch("deepclean.setup.shutil.which", return_value=None):
                target = claude_target()
                target.parent.mkdir()
                target.write_text("custom command", encoding="utf-8")
                self.assertEqual(setup(), 0)
                self.assertEqual(target.read_text(encoding="utf-8"), "custom command")

    def test_setup_installs_and_repeats(self):
        with tempfile.TemporaryDirectory() as folder:
            with patch.dict(os.environ, {"CLAUDE_CONFIG_DIR": folder}), patch("deepclean.setup.shutil.which", return_value=None):
                self.assertEqual(main(["setup"]), 0)
                target = claude_target()
                self.assertTrue(target.is_file())
                original = target.read_bytes()
                self.assertEqual(setup(), 0)
                self.assertEqual(target.read_bytes(), original)

    def test_doctor_does_not_write(self):
        with tempfile.TemporaryDirectory() as folder:
            with patch.dict(os.environ, {"CLAUDE_CONFIG_DIR": folder}):
                self.assertEqual(doctor(), 0)
                self.assertFalse(claude_target().exists())
