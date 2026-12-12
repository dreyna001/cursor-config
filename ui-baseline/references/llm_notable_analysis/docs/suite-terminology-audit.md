# Incident Response terminology and compatibility

Use the [suite vocabulary](suite-vocabulary-and-object-model.md) for visible
product, navigation, and object names. Use **Incident Response Workspace**
for the app, **Incident Response Assistant** for the Assistant, and
**Conversations** for saved exchanges.

- Keep alerts, cases, and incidents distinct. **Closed Tickets** names
  synchronized external tickets. Evidence, citations, findings, and
  recommendations retain their distinct roles.
- Keep severity, priority, confidence, and human approval separate.
  Use labels that describe supported actions and their actual state.
- Keep persisted identifiers, routes, API fields, storage keys, and saved titles
  compatible. Apply user-facing wording at the display boundary.
- Use the [brand package](../brand/README.md) for the sign-in mark,
  favicon, and document wordmarks.

Run `python3 scripts/check_suite_terminology.py` from the repository root.
Use affected frontend tests and desktop browser checks when changing
visible wording or navigation.
