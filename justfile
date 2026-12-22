alias c := compile
alias ca := compile-all
alias cdb := compile-db
alias f := flash

[private]
default:
    @just --list --unsorted

[private]
qmk goal board keymap *args:
    qmk {{ goal }} -kb {{ board }} -km {{ keymap }} {{ args }}

[group('compile')]
compile board keymap="mitsuruu" *args: (qmk "compile" board keymap args)

[group('compile')]
compile-db board keymap="mitsuruu" *args: (qmk "compile" board keymap "--compiledb" args)

[group('compile')]
compile-all *args:
    qmk userspace-compile {{ args }}

[group('flash')]
flash board keymap="mitsuruu" *args: (qmk "flash" board keymap args)

[group('util')]
clean:
    qmk clean
    find . -name '*.bin' -delete
    find . -name '*.uf2' -delete
    find . -name '*.hex' -delete

[group('util')]
pull:
    git -C "$(qmk env QMK_HOME)" pull
    qmk git-submodule
    git submodule update --init --remote modules

[group('scripts')]
layout-options board:
    ./scripts/via-layout-options/via-layout-options.py {{ board }}
