"""Preserve the reviewed donor identity and apply it to every supported build route."""
import hashlib
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[2]


class GeometricIntegration(unittest.TestCase):
    def test_exact_existing_assets_are_reused(self):
        hashes = {
            'CodeStrike-geometric.png': 'b4276b392cddc1c1724e6e018e233931be914fbf0becf82d9ed4a535325db860',
            'CodeStrike-geometric.svg': '27e871c8413625fcbe85897c3a2708b8f0c1ba8b35ec0b24c9e149b48109a384',
            'CodeStrike-geometric.ico': '277d9f382ef4dffb73062a9794eb888348da61534497e5d73ed04ae68f108e81',
            'CodeStrike-geometric-32.rgba': 'efb5a2e7e8a2928446119ee19de4f22f4590c00943ce96d437d6f11dd3a89f8f',
        }
        for filename, expected in hashes.items():
            asset = ROOT / f'assets/branding/{filename}'
            self.assertEqual(hashlib.sha256(asset.read_bytes()).hexdigest(), expected)

    def test_overlay_routes_splash_about_and_native_window(self):
        patch = (ROOT / 'editor/patches/codestrike-geometric-overlay.patch').read_text()
        self.assertEqual(
            patch.count('CodeStrike-geometric.png'),
            2,
        )
        self.assertIn('CodeStrike-geometric-32.rgba', patch)
        self.assertIn('RgbaIcon::new', patch)
        self.assertIn('.window_icon(Icon::from(rgba))', patch)
        self.assertIn(
            'windows_icon::embed("../../assets/branding/CodeStrike-geometric.ico", "lapce")',
            patch,
        )
        self.assertFalse((ROOT / 'src/bin/desktop.rs').exists())

    def test_build_routes_apply_post_donor_branding(self):
        self.assertIn(
            'prepare-lapce-branding.ps1',
            (ROOT / 'scripts/build-codestrike.ps1').read_text(),
        )
        for name in [
            'editor-candidate',
            'rust-language-tools',
            'reviewed-rust-analyzer',
            'geometric-branding',
        ]:
            text = (ROOT / f'.github/workflows/{name}.yml').read_text()
            self.assertIn('prepare-lapce-branding.ps1', text)
        self.assertIn(
            'assets/branding/CodeStrike-geometric.svg',
            (ROOT / 'README.md').read_text(),
        )


if __name__ == '__main__':
    unittest.main()
