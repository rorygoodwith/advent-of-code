set shell := ["bash", "-ueco", "pipefail"]

default:
    @just --choose

# Setup a Python VirtualEnv in the given folder. eg just setup-venv .
[group('utility')]
[no-cd]
setup-venv folder:
    bash {{justfile_directory()}}/.utility-scripts/setup-venv.sh {{folder}}