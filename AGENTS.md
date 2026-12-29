# What this is
Setup scripts and config for this WSL machine, run by [packe](https://pypi.org/project/packe/).

This repo is for general machine setup. Company-specific tools and changes don't belong here.
`laniakea.boo` is the user's private server, not a company one, so its setup does belong here.

# Where things go
- `cmds/`: commands, first in PATH
- `sys.d/`: base system packages and settings
- `svc.d/<NN.pack>/`: everything else, in the matching pack. Config files go next to the script that installs them
- `bootstrap.bash/`: only what is needed to run packe itself

# Writing scripts
- Read the neighbouring scripts first and follow their conventions
- Name scripts `<N>.<name>.bash`. The number sets the order
- Scripts run as root, after `prerun.bash`. Files under `/home/gr` must end up owned by `gr`
- Scripts must be safe to re-run

# Applying changes
Apply a change by running its script, not by making the same change by hand.
Select scripts by number or name:

- `sudo GR_ROOT=/opt/gr /opt/gr/cmds/grx list svc/61/2`
- `sudo GR_ROOT=/opt/gr /opt/gr/cmds/grx run svc/61/2`

# Git
- Before making changes, sync `/opt/gr` with the remote
- When a task is finished, ask the user whether to commit
