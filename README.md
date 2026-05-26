# claude.service

A systemd unit that keeps `claude` running on your dev machine.

## Usage

```bash
curl -fsSL https://raw.githubusercontent.com/kanade-k-1228/claude.service/main/install.sh | bash
```

After install, the `claude@0` instance is started automatically.

```bash
systemctl --user status  claude@0  # check status
systemctl --user restart claude@0  # restart
tmux attach -t claude:0            # view the session (detach: Ctrl-b d)
sudo loginctl enable-linger $USER  # keep running after logout
```

### Running multiple sessions

The unit is a systemd template, so you can launch instances in parallel.

```bash
systemctl --user start claude@1    # start the claude@1 instance
systemctl --user enable claude@1   # auto-start on boot
tmux attach -t claude:1            # corresponding tmux session
```

### Stopping / removing sessions

```bash
systemctl --user list-units 'claude@*'      # running instances
systemctl --user list-unit-files 'claude@*' # instances configured to auto-start
systemctl --user stop claude@1              # stop an instance
systemctl --user disable claude@1           # remove from auto-start
```

Wipe all instances and the unit file:

```bash
curl -fsSL https://raw.githubusercontent.com/kanade-k-1228/claude.service/main/uninstall.sh | bash
```
