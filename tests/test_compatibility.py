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
