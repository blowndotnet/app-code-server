# Contributing

When contributing to this repository, please first discuss the change you wish
to make via issue, email, or any other method with the owners of this repository
before making a change.

## Issues and feature requests

You've found a bug in the source code, a mistake in the documentation or maybe
you'd like a new feature? You can help us by submitting an issue to our
[GitHub Repository][github]. Before you create an issue, make sure you search
the archive, maybe your question was already answered.

Even better: You could submit a pull request with a fix / new feature!

## Pull request process

1. Search our repository for open or closed [pull requests][prs] that relates
   to your submission. You don't want to duplicate effort.

1. You may merge the pull request in once you have the sign-off of two other
   developers, or if you do not have permission to do that, you may request
   the second reviewer to merge it for you.

## Labels

Every pull request needs a label from the first group in
[labels.yaml](labels.yaml). It decides where the change appears in the release
notes and what the next version is: `breaking-change` makes a major release,
`new-feature` a minor one, and anything else a patch.

## Dependency updates

[Renovate][renovate] opens a pull request when a dependency is out of date, and
moves it along to the newest version. It never merges one itself. Update the
ESPHome extension in `vscode.extensions` by hand, as its releases aren't
published where Renovate can find them.

## Releases

- Every merge to `main` publishes the `edge` image and updates the draft
  release.
- To release, review the draft on the releases page and publish it. The Deploy
  workflow then publishes the image for that version, and as `latest`.
- The Deploy workflow then starts the updater in the [app repository][ha-apps],
  which commits the new version there. That offers the update in Home Assistant,
  without another approval. Rebuilding the image of an existing release doesn't,
  so publish a new version instead.
- Starting the updater needs the `HA_APPS_TOKEN` secret, a fine-grained token
  that only has read and write access to Actions in `ha-apps`. Without it, the
  updater finds new versions on its own schedule, which can take hours.
- For a beta, use a tag like `v8.1.0-beta.1` and mark the release as a
  pre-release. Its image is also published as `beta`.
- Publishing or re-running an older release publishes only its version. `latest`
  and `beta` stay on the newest release.

[github]: https://github.com/blowndotnet/app-code-server/issues
[ha-apps]: https://github.com/blowndotnet/ha-apps
[prs]: https://github.com/blowndotnet/app-code-server/pulls
[renovate]: https://docs.renovatebot.com
