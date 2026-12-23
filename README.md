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

## Credits

Thanks for the helpful snippets and solutions, the videos on cool tools, and the overall inspiration!

- [Chris](https://github.com/typecraft-dev/dotfiles) aka Typecraft
- [Elliott](https://github.com/elliottminns/dotfiles) aka Dreams of Autonomy / Code
- [Josean](https://github.com/josean-dev/dev-environment-files)
- [Julie](https://github.com/juliamertz/dotfiles)
- [Omer](https://github.com/omerxx/dotfiles) aks DevOps Toolbox
- [Sam](https://github.com/smnatale/dotfiles)
