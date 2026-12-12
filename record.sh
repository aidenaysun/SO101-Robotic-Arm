#!/usr/bin/env bash
# Usage: bash record.sh <dataset_name> [num_episodes] [extra lerobot-record flags...]
set -euo pipefail

DATASET_NAME=${1:?Usage: bash record.sh <dataset_name> [num_episodes] [extra flags...]}
shift

NUM_EPISODES=50
if [[ $# -gt 0 && $1 != --* ]]; then
  NUM_EPISODES=$1
  shift
fi

HF_NAMESPACE=${HF_NAMESPACE:-aidenaysun}
FOLLOWER_PORT=/dev/serial/by-id/usb-1a86_USB_Single_Serial_5B14113226-if00
LEADER_PORT=/dev/serial/by-id/usb-1a86_USB_Single_Serial_5B79014591-if00
CAMERA_PATH=/dev/v4l/by-id/usb-Innomaker_Innomaker-U20CAM-1080p-S1_SN0001-video-index0

lerobot-record \
  --robot.type=so101_follower \
  --robot.port="$FOLLOWER_PORT" \
  --robot.id=dave_arm \
  --robot.cameras="{world: {type: opencv, index_or_path: \"$CAMERA_PATH\", width: 640, height: 480, fps: 30, fourcc: MJPG, warmup_s: 3}}" \
  --teleop.type=so101_leader \
  --teleop.port="$LEADER_PORT" \
  --teleop.id=dave_leader \
  --display_data=false \
  --dataset.repo_id="$HF_NAMESPACE/$DATASET_NAME" \
  --dataset.single_task="Pick up the cube and place it in the cup" \
  --dataset.num_episodes="$NUM_EPISODES" \
  --dataset.episode_time_s=30 \
  --dataset.reset_time_s=20 \
  --dataset.fps=30 \
  --dataset.push_to_hub=false \
  "$@"