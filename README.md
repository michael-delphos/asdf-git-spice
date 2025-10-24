<div align="center">

# asdf-git-spice [![Build](https://github.com/michael-delphos/asdf-git-spice/actions/workflows/build.yml/badge.svg)](https://github.com/michael-delphos/asdf-git-spice/actions/workflows/build.yml) [![Lint](https://github.com/michael-delphos/asdf-git-spice/actions/workflows/lint.yml/badge.svg)](https://github.com/michael-delphos/asdf-git-spice/actions/workflows/lint.yml)

[git-spice](https://abhinav.github.io/git-spice/) plugin for the [asdf version manager](https://asdf-vm.com).

</div>

# Contents

- [Dependencies](#dependencies)
- [Install](#install)
- [Contributing](#contributing)
- [License](#license)

# Dependencies

**TODO: adapt this section**

- `bash`, `curl`, `tar`, and [POSIX utilities](https://pubs.opengroup.org/onlinepubs/9699919799/idx/utilities.html).
- `SOME_ENV_VAR`: set this environment variable in your shell config to load the correct version of tool x.

# Install

Plugin:

```shell
asdf plugin add git-spice
# or
asdf plugin add git-spice https://github.com/michael-delphos/asdf-git-spice.git
```

git-spice:

```shell
# Show all installable versions
asdf list-all git-spice

# Install specific version
asdf install git-spice latest

# Set a version globally (on your ~/.tool-versions file)
asdf global git-spice latest

# Now git-spice commands are available
gs --version
```

Check [asdf](https://github.com/asdf-vm/asdf) readme for more instructions on how to
install & manage versions.

# Contributing

Contributions of any kind welcome! See the [contributing guide](contributing.md).

[Thanks goes to these contributors](https://github.com/michael-delphos/asdf-git-spice/graphs/contributors)!

# License

See [LICENSE](LICENSE) © [michael-delphos](https://github.com/michael-delphos/)
