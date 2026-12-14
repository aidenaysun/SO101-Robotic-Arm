#!/usr/bin/env bash
set -euo pipefail

policy_dir=${1:?Usage: bash rollout.sh <pretrained_model_dir>}
device="$(python -c 'import torch; print("cuda" if torch.cuda.is_available() else "cpu")')"
follower_port=/dev/serial/by-id/usb-1a86_USB_Single_Serial_5B14113226-if00
camera_path=/dev/v4l/by-id/usb-Innomaker_Innomaker-U20CAM-1080p-S1_SN0001-video-index0

lerobot-rollout \
  --strategy.type=base \
  --policy.path="$policy_dir" \
  --device="$device" \
  --robot.type=so101_follower \
  --robot.port="$follower_port" \
  --robot.id=dave_arm \
  --robot.cameras="{world: {type: opencv, index_or_path: \"$camera_path\", width: 640, height: 480, fps: 30, fourcc: MJPG, warmup_s: 3}}" \
  --rename_map='{"observation.images.world":"observation.images.camera1"}' \
  --task="Pick up the cube and place it in the cup" \
  --duration=120 \
  --interactive=true \
  --return_to_initial_position=false