## Docker setup

From the repository root, build the Linux image and check that LeRobot starts.

```sh
docker build -t so101-smolvla .
docker run --rm so101-smolvla lerobot-rollout --help
```

Keep the complete SmolVLA checkpoint directory and each robot's LeRobot calibration on the host. Mount them when running the container. Replace the two example host paths with your own absolute paths.

```sh
docker run --rm -it \
  --mount type=bind,src=/absolute/path/to/pretrained_model,dst=/models/pretrained_model,readonly \
  --mount type=bind,src=/absolute/path/to/calibration,dst=/calibration \
  -e HF_LEROBOT_CALIBRATION=/calibration \
  --device=/dev/ttyUSB0 \
  --device=/dev/video0 \
  so101-smolvla
```

Use the actual host device nodes and update the serial and camera paths in the rollout or recording script to match the paths exposed inside the container. Recording with a leader arm also requires passing through its serial device. Match the configured robot ID to its calibration file. For local inference, run `bash rollout.sh /models/pretrained_model` in the container after setting those paths.

## Publishing a clean checkout

Git already tracks files under `checkpoints/` and `outputs/`. To keep the local copies and remove them from the next published snapshot, run the following before committing and pushing.

```sh
git rm -r --cached -- checkpoints outputs
```

For a fresh repository, publish only the cleaned snapshot if older commits should also be excluded. The removal commit leaves earlier versions in Git history. If that history is published, teammates can use `GIT_LFS_SKIP_SMUDGE=1 git clone <repo-url>` to skip automatic LFS downloads.