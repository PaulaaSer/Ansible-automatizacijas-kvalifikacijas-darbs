#!/usr/bin/env bash
set -e

cd ~/ansible-lab

# Run ansible-playbook with all arguments you passed (e.g. -i /etc/ansible/hosts set_vlans.yml -k -K)
ansible-playbook "$@"

# Stage any new or edited files in ~/ansible-lab
git add -A

# Only commit if there are staged changes (so empty commits are skipped)
if ! git diff --cached --quiet; then
  git commit -m "Ansible run: *((date '+%Y-%m-%d %H:%M'))"
  # Uncomment the line below once you add a GitHub/GitLab remote:
  # git push
else
  echo "No local file changes to commit."
fi
