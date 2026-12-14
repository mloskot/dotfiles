#!/bin/bash
CC_ENV="${1}"
#export CC_ENV

# Set terminal title using the ANSI escape sequence OSC 0.
# Windows Terminal requires profile property suppressApplicationTitle set to false.
set_terminal_title() {
    printf '\e]0;%s\a' "$1"
}
set_terminal_title "cadcorp-cloud-${CC_ENV}"

# Force Azure CLI with configuration path per single environment
# https://learn.microsoft.com/en-us/cli/azure/azure-cli-configuration#cli-configuration-file
if [ -n "${AZURE_CONFIG_DIR}" ]; then
  echo "ERROR: AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR} already defined. Aborting."
  exit 1
fi
AZURE_CONFIG_DIR="${HOME}/cadcorp-cloud/.azure/${CC_ENV}"
if [ ! -d "${AZURE_CONFIG_DIR}" ]; then
  AZURE_CONFIG_DIR="${HOME}/.azure/${CC_ENV}"
fi
echo "INFO: Using AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}"
export AZURE_CONFIG_DIR
az_tenant_id=$(az account show --query homeTenantId --output tsv)
if [[ -z "${az_tenant_id}" ]]; then
  echo "az_tenant_id is empty despite AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}"
  exit 1
fi

# Set required session-local environment variables
tmux set-environment AZURE_CONFIG_DIR "${AZURE_CONFIG_DIR}"
tmux set-environment CC_ENV "${CC_ENV}"

# Configure Window 0 created by sesh
tmux rename-window cmd
tmux send-keys -t cmd "export AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}" Enter
tmux send-keys -t cmd "export CC_ENV=${CC_ENV}" Enter
tmux send-keys "cd ~/cadcorp-cloud" Enter

tmux new-window
tmux rename-window i-cmd
tmux send-keys -t i-cmd "export AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}" Enter
tmux send-keys -t i-cmd "export CC_ENV=${CC_ENV}" Enter
tmux send-keys "cd ~/cadcorp-cloud/cadcorp-cloud-infrastructure" Enter
tmux send-keys "mage subscription:switchDefault sub-hosting-${CC_ENV}" Enter

tmux new-window
tmux rename-window i-git
tmux send-keys -t i-git "export AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}" Enter
tmux send-keys -t i-git "export CC_ENV=${CC_ENV}" Enter
tmux send-keys "sleep 3 && cd ~/cadcorp-cloud/cadcorp-cloud-infrastructure" Enter
tmux send-keys "lazygit" Enter

tmux new-window
tmux rename-window i-copilot
tmux send-keys -t i-copilot "export AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}" Enter
tmux send-keys -t i-copilot "export CC_ENV=${CC_ENV}" Enter
tmux send-keys "sleep 3 && cd ~/cadcorp-cloud/cadcorp-cloud-infrastructure" Enter

tmux new-window
tmux rename-window g-cmd
tmux send-keys -t g-cmd "export AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}" Enter
tmux send-keys -t g-cmd "export CC_ENV=${CC_ENV}" Enter
tmux send-keys "sleep 3 && cd ~/cadcorp-cloud/cadcorp-cloud-gitops/clusters/${az_tenant_id}/${CC_ENV} && direnv allow" Enter

tmux new-window
tmux rename-window g-git
tmux send-keys -t g-git "export AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}" Enter
tmux send-keys -t g-git "export CC_ENV=${CC_ENV}" Enter
tmux send-keys "sleep 3 && cd ~/cadcorp-cloud/cadcorp-cloud-gitops/clusters/${az_tenant_id}/${CC_ENV} && direnv allow" Enter
tmux send-keys "lazygit" Enter

tmux new-window
tmux rename-window g-copilot
tmux send-keys -t g-copilot "export AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}" Enter
tmux send-keys -t g-copilot "export CC_ENV=${CC_ENV}" Enter
tmux send-keys "sleep 3 && cd ~/cadcorp-cloud/cadcorp-cloud-gitops/clusters/${az_tenant_id}/${CC_ENV} && direnv allow" Enter

tmux new-window
tmux rename-window g-k9s
tmux send-keys -t g-k9s "export AZURE_CONFIG_DIR=${AZURE_CONFIG_DIR}" Enter
tmux send-keys -t g-k9s "export CC_ENV=${CC_ENV}" Enter
tmux send-keys "sleep 3 && cd ~/cadcorp-cloud/cadcorp-cloud-gitops/clusters/${az_tenant_id}/${CC_ENV} && direnv allow" Enter
tmux send-keys "sleep 3" Enter
tmux send-keys "k9s" Enter

tmux select-window -t 0

unset az_tenant_id
