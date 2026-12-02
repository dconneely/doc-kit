# How to cut a release

## Goal

Give the changes under `## [Unreleased]` in `CHANGELOG.md` a version and a date, and tag the commit
that does so, so that adopters can read what changed since the release their adoption record names
and pin the hooks to it. Follow it when `## [Unreleased]` holds changes adopters should take. The
kit publishes no GitHub releases: the tag and the changelog are the release.

## Prerequisites

- Signing set up in git, with `commit.gpgsign` on: the release commit is signed, and the release is
  a signed annotated tag.
- `gh`, signed in to GitHub, to read CI's results.
- A clean working tree on `main`, with every change for the release committed.

## Steps

1. **Check the entries against the commits.**

   ```sh
   git log --oneline "$(git describe --tags --abbrev=0)..HEAD"
   ```

   Every change an adopter can see needs an entry under `## [Unreleased]`, and no entry may describe
   a change only this repository sees (`docs/spec.md` §3.2). An entry an adopter must act on says
   what to do, such as regenerating the decisions index. Fix the entries in a commit of their own.

2. **Choose the version.**

   Follow [Semantic Versioning](https://semver.org). While the major version is 0, bump the minor
   version, or the patch version for a release of small corrections only, as 0.7.1 was.

3. **Date the entries.**

   Insert `## [X.Y.Z] - YYYY-MM-DD` directly below `## [Unreleased]`, leaving `## [Unreleased]`
   empty above it, as Keep a Changelog's example does
   ([research note 0002](../research/0002-conventions-this-kit-cites.md)). Change nothing else.

4. **Commit the heading.**

   ```sh
   git commit -m "docs: release X.Y.Z" CHANGELOG.md
   ```

5. **Push the commit, and wait for CI to pass on it.**

   Hook adopters pin to the tag, so tag only a commit that passes. CI runs on a push to `main`, on
   Linux, macOS and Windows.

   ```sh
   git push
   gh run list --commit "$(git rev-parse HEAD)"
   ```

   Every run must finish with `success`. If one fails, fix it in a new commit and repeat this step;
   the heading stays where it is.

6. **Tag the commit that passed, and push the tag.**

   ```sh
   git tag -s vX.Y.Z -m vX.Y.Z
   git push origin vX.Y.Z
   ```

## Verification

- `git tag -v vX.Y.Z` reports a good signature, and `git show vX.Y.Z` shows the commit CI passed.
- `## [Unreleased]` is empty and directly above `## [X.Y.Z]`.
