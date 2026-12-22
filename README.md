# dotfiles

This is Okontu (Okonomi Ubuntu) with opinionated collection of dotfiles
and installers for Ubuntu Linux.
Inspired by [Omakub](https://omakub.org) project.

## Using

```bash
gh repo clone mloskot/dotfiles ~/.dotfiles
cd ~/.dotfiles
make stow
```

Verify the stowed symbolic links with `make show-links`.

Learn the available `make` targets with `make help`.

Enjoy!

## Structure

Each top-level directory, with a few exceptions, is a  [stow package](https://www.gnu.org/software/stow/manual/stow.html#Terminology).

The exceptions are:

- [.config/](.config/)
- [.github/](.github/)
- [install/](install/)
- [windows/](windows/)

## Contributing

```bash
mise trust
mise intsall
pre-commit install -c .config/pre-commit-config.yaml
pre-commit run --all-files -c .config/pre-commit-config.yaml
```
