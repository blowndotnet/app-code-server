# Home Assistant App: Coder VS code-server

[![GitHub Release][releases-shield]][releases]
![Project Stage][project-stage-shield]
[![License][license-shield]](LICENSE.md)

[![Github Actions][github-actions-shield]][github-actions]
![Project Maintenance][maintenance-shield]
[![GitHub Activity][commits-shield]][commits]

A VSCode experience, accessible through the browser.

![Coder VS code-server in the Home Assistant Frontend](images/screenshot.png)

## About

This app runs [code-server](https://github.com/coder/code-server), which
gives you a Visual Studio Code experience straight from the browser. It allows
you to edit your Home Assistant configuration directly from your web browser,
directly from within the Home Assistant frontend.

The app has the Home Assistant, MDI icons and YAML extensions pre-installed
and pre-configured right out of the box. This means that auto-completion works
instantly, without the need for configuring anything.

This is an unofficial community app. It is not affiliated with or endorsed by
Coder or Microsoft.

## Installation

Install it from the [Blowndotnet app repository][ha-apps]:

[![Add the app repository to your Home Assistant instance.][repository-badge]][repository]

[:books: Read the full app documentation][docs]

## Support

Got questions?

You have several options to get them answered:

- [Open an issue here][issue] on GitHub for app support and feature requests.
- The [Home Assistant Discord chat server][discord-ha] for general Home
  Assistant discussions and questions.
- The Home Assistant [Community Forum][forum].
- Join the [Reddit subreddit][reddit] in [/r/homeassistant][reddit]

## Contributing

This is an active open-source project. We are always open to people who want to
use the code or contribute to it.

We have set up a separate document containing our
[contribution guidelines](.github/CONTRIBUTING.md).

Thank you for being involved! :heart_eyes:

## Authors & contributors

This app is a fork of [Studio Code Server][upstream], created by
[Franck Nijhof][frenck] for the Home Assistant Community Apps. The fork is
maintained by [Jon Lusky][jlusky].

For a full list of all authors and contributors,
check [the contributors' page][contributors].

## License

MIT License

Copyright (c) 2019-2026 Franck Nijhof

Copyright (c) 2026 Jon Lusky

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

[commits-shield]: https://img.shields.io/github/commit-activity/y/blowndotnet/app-code-server.svg
[commits]: https://github.com/blowndotnet/app-code-server/commits/main
[contributors]: https://github.com/blowndotnet/app-code-server/graphs/contributors
[discord-ha]: https://discord.gg/c5DvZ4e
[docs]: https://github.com/blowndotnet/app-code-server/blob/main/code-server/DOCS.md
[forum]: https://community.home-assistant.io
[frenck]: https://github.com/frenck
[github-actions-shield]: https://github.com/blowndotnet/app-code-server/actions/workflows/deploy.yaml/badge.svg?branch=main
[github-actions]: https://github.com/blowndotnet/app-code-server/actions/workflows/deploy.yaml
[ha-apps]: https://github.com/blowndotnet/ha-apps
[issue]: https://github.com/blowndotnet/app-code-server/issues
[jlusky]: https://github.com/jlusky
[license-shield]: https://img.shields.io/github/license/blowndotnet/app-code-server.svg
[maintenance-shield]: https://img.shields.io/badge/maintained-yes-brightgreen.svg
[project-stage-shield]: https://img.shields.io/badge/project%20stage-production%20ready-brightgreen.svg
[reddit]: https://reddit.com/r/homeassistant
[repository-badge]: https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg
[repository]: https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fblowndotnet%2Fha-apps
[releases-shield]: https://img.shields.io/github/release/blowndotnet/app-code-server.svg
[releases]: https://github.com/blowndotnet/app-code-server/releases
[upstream]: https://github.com/hassio-addons/app-vscode
