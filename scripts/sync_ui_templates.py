#!/usr/bin/env python3
"""Generate legacy skill previews from the released offline UI companion."""
import argparse
import html
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
TARGETS = (
    'global/skills/development-stack/references/unified-workspace-template.html',
    'global/codex/skills/development-stack/references/unified-workspace-template.html',
    'global/codex/skills/investigation-desk-ui/assets/unified-workspace-template.html',
)
PROFILE_LINKS = '''<script>
// Installed packages resolve the same companion through their user-profile root.
(() => {
  const path = location.pathname.replace(/\\\\/g, '/');
  const root = path.includes('/.cursor/skills/')
    ? '../../../../.agents/ui-baseline/'
    : path.includes('/.agents/skills/') ? '../../../ui-baseline/' : null;
  const base = new URL(root ?? '__SUITE_REPOSITORY_BASE__', location.href);
  document.querySelectorAll('[data-suite-reference]').forEach(element => {
    const attribute = element.hasAttribute('href') ? 'href' : 'src';
    if (root || attribute === 'src') {
      element.setAttribute(attribute, new URL(element.dataset.suiteReference, base).href);
    }
  });
})();
</script>'''


def render(source, target):
    prefix = '../' * (len(Path(target).parts) - 1) + 'ui-baseline/'

    def reference(match):
        attribute, url = match.groups()
        url = html.unescape(url)
        if not url or url.startswith(('#', 'https:', 'http:', 'mailto:', 'data:')):
            return match[0]
        if ':' in url or url.startswith('/'):
            raise ValueError(f'Nonportable baseline reference: {url}')
        value = html.escape(url, quote=True)
        data_attribute = f'data-suite-reference="{value}"'
        if attribute == 'src':
            return data_attribute
        return f'href="{prefix}{value}" {data_attribute}'

    content = re.sub(r'(?<=\s)(href|src)="([^"]*)"', reference, source)
    profile_links = PROFILE_LINKS.replace('__SUITE_REPOSITORY_BASE__', prefix)
    return content.replace('</body>', profile_links + '\n</body>')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    source = (ROOT / 'ui-baseline/visual-reference.html').read_text(encoding='utf-8')
    for relative in TARGETS:
        expected = render(source, relative)
        target = ROOT / relative
        if args.check:
            if target.read_text(encoding='utf-8') != expected:
                raise SystemExit(f'Stale generated UI preview: {relative}')
        else:
            target.write_text(expected, encoding='utf-8')
    print(f'{len(TARGETS)} generated UI companions match the released baseline')


if __name__ == '__main__':
    main()
