# Contributing

Testing Locally:

```shell
asdf plugin test <plugin-name> <plugin-url> [--asdf-tool-version <version>] [--asdf-plugin-gitref <git-ref>] [test-command*]

# TODO: adapt this
asdf plugin test git-spice https://github.com/michael-delphos/asdf-git-spice.git "gs --version"
```

Tests are automatically run in GitHub Actions on push and PR.
