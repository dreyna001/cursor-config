# ATO terminology exceptions

Shared vocabulary: 1.0.0. The [suite vocabulary](suite-vocabulary-and-object-model.md)
remains authoritative; these are ATO-specific display choices.

- **ATO Workspace** is the application name. **SSP Drafting** names its current
  capability; an SSP workspace is one system's working environment, not another app.
- Use **AI assistant** in ATO navigation, headings and accessible names. This is
  the user's explicit local exception to the shared assistant persona name.
- **Agency templates & writing** is the administration destination for shared
  writing guidance, examples and DOCX templates.
- Systems, profiles, controls, evidence, citations and shared proposals retain
  distinct meanings. An SSP profile is a requirements profile, not a user profile.
- UI wording does not rename API/storage contracts or grant permissions. Content
  review, document output approval and authorization to operate remain distinct.

- **Can edit** and **Read-only** describe workspace access. The saved SSP's
  **Draft**, **Ready for review**, or **Reviewed** status uses the server's
  readiness result. **Ready for review** describes readiness to review.
- **Save draft and continue** saves the draft before leaving the editor.
  Evidence empty states offer **Upload evidence** or **Clear filters** where
  available. A load failure names the affected content and offers a retry
  when the operation can be repeated.

Run `python3 scripts/check_suite_terminology.py` for known naming drift and verify
changed wording in the affected frontend tests and desktop browser workflow.
The checker alone does not establish semantic or accessibility correctness.
