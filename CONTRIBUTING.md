# Contributing

Casks in `Casks/` are written by each project's release, never by hand: a change to a cask is a change to that project's release configuration. Changes to this repository's own files (README, checks) arrive as a pull request from a feature branch; `mise run check` passes before it merges.

By taking part you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).

## Outside contributors

The maintainers listed in [CODEOWNERS](.github/CODEOWNERS) merge their own pull requests once `mise run check` is green and the change is proven; they do not review each other, and they use the short [template](.github/PULL_REQUEST_TEMPLATE.md). Everyone else follows these rules.

1. **Issue first.** Open an issue (bug or feature) and wait until a maintainer labels it `status: ready`. A pull request for an issue that is not `status: ready` is closed with a pointer back to the issue. Typo and docs-only fixes are exempt.
2. **Open the pull request** with the [outside template](.github/PULL_REQUEST_TEMPLATE/outside.md): add `?template=outside.md` to the compare URL. A maintainer reads the body and closes the pull request when the `Closes #N` line, a section or the AI disclosure is missing, when it has more than two commits, or when the issue is not `status: ready`.
3. **Evidence.** The pull request states:
   - the intention: the problem, for whom, and what the change guarantees;
   - how the change was found: where you looked, why you looked there, the decision and the alternatives you rejected, with the numbers that rejected them;
   - proof: a test that fails before and passes after, and output identical to before except where intended. A cask change names the release it follows;
   - an independent review done before opening, with its findings.
4. **Review.** A maintainer reviews before merge, and every comment is acted on or answered. A pull request without proof, or without a reply for 14 days after a maintainer asked for one, is closed; it can be reopened when the proof is there.

### What needs an accepted issue first

Anything outside the table below changes through a normal pull request that follows the rules above. These areas change only when an accepted issue (`status: ready`) names them and says why; a maintainer checks when a pull request touches one:

| Area | Why it is protected |
| --- | --- |
| `Casks/` | Written by each project release, never by hand |
| `mise.toml` | The check command and the pinned tools |
| `.github/` | Workflows, templates and ownership |

### AI assistance

Disclose any AI assistance in the pull request: the tool, which parts, and that you verified every line. You are responsible for everything you submit. The Intention and How this was found sections are written by you, not by a model; AI text anywhere else is marked as a quote block. A pull request that reads as autonomous or unreviewed AI output is closed, and repeated cases lose the right to contribute. Maintainer replies follow the shared [saved replies](https://github.com/versatile-sh/.github/blob/main/SAVED_REPLIES.md).

## Security

Do not open a public issue for a vulnerability; follow [SECURITY.md](SECURITY.md).
