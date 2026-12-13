"""Verify the released component sources and explicit native-control exceptions.

This source gate complements (and never replaces) Playwright visual/workflow checks.
"""
from __future__ import annotations
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re

VARIANTS = ('azure_notable_pipeline','llm_notable_analysis_onprem_systemd','s3_notable_pipeline','s3_notable_pipeline_commercial')
def frontends(root: Path) -> list[Path]:
    return [p for p in [root/'frontend',root/'portal',*(root/v/'frontend/analyst-portal' for v in VARIANTS)] if (p/'src/suite-workspace.css').is_file()]

def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()

def selector_list(selector: str) -> list[str]:
    """Split selector groups without treating :is(...) or attribute commas as groups."""
    items, start, depth, quote, escaped = [], 0, 0, None, False
    for index, char in enumerate(selector):
        if escaped:
            escaped = False
        elif char == '\\':
            escaped = True
        elif quote:
            if char == quote:
                quote = None
        elif char in ('"', "'"):
            quote = char
        elif char in '([':
            depth += 1
        elif char in ')]':
            depth -= 1
        elif char == ',' and depth == 0:
            items.append(selector[start:index])
            start = index + 1
    items.append(selector[start:])
    return items

def sibling_combinator_after_scope(item: str, scope: str) -> str | None:
    """Return a ``+`` or ``~`` that follows the scope element itself.

    Sibling combinators there select elements beside the scoped root, outside
    its subtree. After a descendant or child step they stay inside the scope.
    """
    index, depth, quote = len(scope), 0, None
    while index < len(item):
        char = item[index]
        if quote:
            if char == '\\':
                index += 1
            elif char == quote:
                quote = None
        elif char in ('"', "'"):
            quote = char
        elif char in '([':
            depth += 1
        elif char in ')]':
            depth -= 1
        elif depth == 0 and (char.isspace() or char in '>+~'):
            break
        index += 1
    rest = item[index:].lstrip()
    return rest[0] if rest[:1] in ('+', '~') else None

def reviewed_redesign(css: Path, root: Path, entries: list[dict]) -> bool:
    """Allow only an explicitly reviewed, hash-bound and fully scoped redesign.

    The shared baseline remains the default. A user-selected redesign may replace
    its skin locally without changing shared primitive behavior or other apps.
    """
    matches = [entry for entry in entries if entry['path'] == str(css.relative_to(root))]
    if not matches:
        return False
    if len(matches) != 1:
        raise ValueError(f'{css}: duplicate redesign exception')
    entry = matches[0]
    scope = entry['scope']
    if not re.fullmatch(r'\.[a-z][a-z0-9-]+', scope) or not entry.get('reason') or not (root / entry['review']).is_file():
        raise ValueError(f'{css}: redesign needs a class scope, reason and review record')
    if digest(css) != entry['sha256']:
        raise ValueError(f'{css}: reviewed redesign changed; review its scope and rendered behavior again')
    source = re.sub(r'/\*.*?\*/', '', css.read_text(), flags=re.S)
    for match in re.finditer(r'([^{}]+)\{', source):
        selector = match[1].strip()
        if re.match(r'@media(?=[\s(])', selector):
            continue
        if any(not re.match(re.escape(scope) + r'(?=[\s.#:\[])', item.strip()) or sibling_combinator_after_scope(item.strip(), scope)
               for item in selector_list(selector)):
            raise ValueError(f'{css}: redesign selector escapes its reviewed scope: {selector}')
    return True

def native_controls(source: str):
    """Read JSX opening tags while respecting nested expressions and quoted > signs."""
    for match in re.finditer(r'<(button|input|textarea|select|dialog|div|section|aside)\b',source):
        i=match.end(); depth=0; quote=None; escaped=False
        while i<len(source):
            ch=source[i]
            if quote:
                if escaped: escaped=False
                elif ch=='\\': escaped=True
                elif ch==quote: quote=None
            elif ch in '\"\'`': quote=ch
            elif ch=='{': depth+=1
            elif ch=='}': depth-=1
            elif ch=='>' and depth==0:
                tag=source[match.start():i+1]
                if match[1] in ('div','section','aside'):
                    if not re.search(r'\brole=[\"\'](?:alertdialog|dialog)[\"\']',tag):break
                    kind='dialog-surface'
                else:kind=match[1]
                yield kind,hashlib.sha256(re.sub(r'\s+',' ',tag).encode()).hexdigest(),tag
                break
            i+=1

def inventory(root: Path):
    rows=[]
    shared=set(json.loads((root/'docs/suite-component-contract.json').read_text())['files'])
    for app in frontends(root):
        for path in sorted(p for p in (app/'src').rglob('*') if p.suffix in ('.tsx','.jsx')):
            if str(path.relative_to(app)) in shared or '.test.' in path.name or '.spec.' in path.name: continue
            for tag,sha,source in native_controls(path.read_text()):
                rows.append((str(path.relative_to(root)),tag,sha,source))
    return rows

def check_root(root: Path) -> None:
    contract=json.loads((root/'docs/suite-component-contract.json').read_text())
    exceptions=json.loads((root/'docs/suite-component-exceptions.json').read_text())
    redesigns=exceptions.get('approvedRedesigns', [])
    for entry in redesigns:
        if not (root / entry['path']).is_file():
            raise ValueError(f'{root}: stale redesign exception: {entry["path"]}')
    doc=(root/'docs/suite-ui-standard.md').read_text()
    if f'Version: **{contract["version"]}**' not in doc:raise ValueError(f'{root}: component/baseline versions disagree')
    for app in frontends(root):
        for relative,sha in contract['files'].items():
            if digest(app/relative)!=sha:raise ValueError(f'{app/relative}: shared component drift; update canonical source and synchronize all six frontends')
        for css in (app/'src').rglob('*.css'):
            if css.name=='suite-components.css':continue
            if re.search(r'\.suite-(button|input|textarea|native-select|badge|dialog)\b|--suite-(control|field|dialog)-',css.read_text()):
                if not reviewed_redesign(css, root, redesigns):
                    raise ValueError(f'{css}: app-local override of a shared component; use approved variants/layout props')
    actual=Counter((p,t,h) for p,t,h,_ in inventory(root))
    approved=Counter({(r['path'],r['tag'],r['sha256']):r['count'] for r in exceptions['nativeControls']})
    if actual!=approved:
        new=list((actual-approved).elements());stale=list((approved-actual).elements())
        raise ValueError(f'{root}: native-control inventory changed: {len(new)} new/changed, {len(stale)} stale. Use shared primitives or review an explicit preservation exception. New: {new[:3]}')

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[1]);parser.add_argument('--peer',type=Path,action='append',default=[])
    parser.add_argument('--require-peers',action='store_true',help='Fail unless at least one --peer checkout is compared')
    args=parser.parse_args();roots=[args.root,*args.peer]
    try:
        if any(peer.resolve()==args.root.resolve() for peer in args.peer):raise ValueError('--peer must name another repository, not the checked root')
        if args.require_peers and not args.peer:raise ValueError('--require-peers was set but no --peer repository was given; cross-repository parity was not checked')
        for root in roots:check_root(root)
        if len({(root/'docs/suite-component-contract.json').read_bytes() for root in roots})!=1:raise ValueError('Shared component manifests differ across repositories')
        count=sum(len(frontends(r)) for r in roots)
        if args.peer:
            print(f'Component source parity passed across {len(roots)} repositories (this checkout and {len(args.peer)} peer(s)): {count} frontends; native-control exceptions checked. Rendered/workflow validation is separate.')
        else:
            print(f'Component source checks passed for this repository only: {count} frontends; native-control exceptions checked. '
                  'No peer repositories were compared, so cross-repository parity was not checked; pass --peer for each peer checkout and --require-peers to fail without them. Rendered/workflow validation is separate.')
        return 0
    except (OSError,ValueError,KeyError) as error:
        print(f'Component check failed: {error}');return 1

if __name__=='__main__':raise SystemExit(main())
