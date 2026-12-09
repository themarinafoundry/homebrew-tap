# The Marina Foundry Homebrew tap

Homebrew formulae for tools by The Marina Foundry.

## heron

[heron](https://github.com/themarinafoundry/heron) sets up a new Mac the way you like it: your apps, their settings, kept in sync across your Macs.

```sh
brew tap themarinafoundry/tap
brew trust --tap themarinafoundry/tap   # Homebrew 6+ loads third-party taps only once trusted
brew install heron
```

`brew upgrade heron` picks up new releases. To build the latest `main` instead of a release, use `brew install --HEAD heron`.

Formulae here are updated automatically when a release is tagged in the tool's repository; please open issues and pull requests there.
