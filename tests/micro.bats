#!/usr/bin/env bats

setup() {
    test_dir="${BATS_TEST_TMPDIR}"
    home="${test_dir}/home"
    bin="${test_dir}/bin"
    calls="${test_dir}/calls"
    mkdir -p "${home}/.dotfiles" "${bin}" "${home}/.local/bin"
    cp "${BATS_TEST_DIRNAME}/../err.sh" "${home}/.dotfiles/err.sh"
    cp "${BATS_TEST_DIRNAME}/../log.sh" "${home}/.dotfiles/log.sh"

    cat > "${bin}/curl" <<'EOF'
#!/bin/bash
case "$*" in
    *api.github.com*)
        printf '{"tag_name":"v%s"}\n' "${MICRO_LATEST_VERSION}"
        ;;
    *)
        printf 'archive\n' >> "${CALLS}"
        output=""
        while (($#)); do
            case "$1" in
                -Lo)
                    output="$2"
                    shift 2
                    ;;
                *)
                    url="$1"
                    shift
                    ;;
            esac
        done
        printf 'download %s\n' "${url}" >> "${CALLS}"
        printf 'archive' > "${output}"
        ;;
esac
EOF

    cat > "${bin}/tar" <<'EOF'
#!/bin/bash
directory="${HOME}/.local/bin"
while (($#)); do
    case "$1" in
        --directory)
            directory="$2"
            shift 2
            ;;
        *)
            shift
            ;;
    esac
done
mkdir -p "${directory}" >/dev/null 2>&1
cat > "${directory}/micro" <<'MICRO'
#!/bin/bash
printf 'micro %s\n' "${MICRO_LATEST_VERSION}"
MICRO
chmod +x "${directory}/micro"
EOF

    chmod +x "${bin}/curl" "${bin}/tar"
}

run_micro_installer() {
    local -a environment=(
        "HOME=${home}"
        "PATH=${bin}:/usr/bin:/bin"
        "CALLS=${calls}"
        "MICRO_LATEST_VERSION=${1}"
    )

    run env "${environment[@]}" /bin/bash -c "source \"\$1\"" _ \
        "${BATS_TEST_DIRNAME}/../install/terminal/app-micro.sh"
}

@test "download latest micro release for x86_64" {
    run_micro_installer 2.0.15

    [ "$status" -eq 0 ]
    grep -q 'download https://github.com/micro-editor/micro/releases/download/v2.0.15/micro-2.0.15-linux64.tar.gz' "${calls}"
    [ -x "${home}/.local/bin/micro" ]
}
