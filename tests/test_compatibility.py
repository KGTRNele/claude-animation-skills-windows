import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'kit'))
import anim

class Compatibility(unittest.TestCase):
    def test_utf8_bom_spec(self):
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / 'spec.json'
            p.write_text(json.dumps({'label': 'café'}), encoding='utf-8-sig')
            self.assertEqual(anim.load_spec(p, {'label': '', 'hold': 0})['label'], 'café')

    def test_plugin_identity(self):
        plugin = json.loads((ROOT / '.claude-plugin/plugin.json').read_text(encoding='utf-8'))
        market = json.loads((ROOT / '.claude-plugin/marketplace.json').read_text(encoding='utf-8'))
        self.assertEqual(plugin['name'], market['plugins'][0]['name'])
        self.assertEqual(market['name'], 'claude-animation-skills-windows')

    def test_all_skills(self):
        skills = list((ROOT / 'skills').glob('*/SKILL.md'))
        self.assertEqual(len(skills), 11)
        for skill in skills:
            self.assertIn('Windows', skill.read_text(encoding='utf-8'))

    def test_link_copy_fallback(self):
        with tempfile.TemporaryDirectory() as tmp:
            src, dst = Path(tmp)/'a', Path(tmp)/'nested'/'b'
            src.write_bytes(b'abc')
            with patch.object(anim.os, 'link', side_effect=OSError):
                anim.link(src, dst)
            self.assertEqual(dst.read_bytes(), b'abc')

    def test_hyperframes_unicode_output(self):
        import subprocess
        original_run = subprocess.run
        def emit_unicode(cmd, **kwargs):
            return original_run([sys.executable, '-c',
                "import sys; sys.stdout.buffer.write(bytes.fromhex('e29490ff')); sys.stderr.buffer.write(bytes.fromhex('e29490'))"], **kwargs)
        with patch.object(anim.subprocess, 'run', side_effect=emit_unicode):
            result = anim.hyperframes('--version')
        self.assertEqual(result.returncode, 0)
        self.assertEqual(result.stdout, '\u2510\ufffd')
        self.assertEqual(result.stderr, '\u2510')

    def test_render_handles_missing_log_output(self):
        import subprocess
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / 'graph.mp4'
            def fake_render(*args):
                out.write_bytes(b'video')
                return subprocess.CompletedProcess([], 0, None, None)
            with patch.object(anim, 'hyperframes', side_effect=fake_render):
                anim.render(Path(tmp), out)
            self.assertTrue(out.exists())
