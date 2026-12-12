#!/usr/bin/env bash
set -euo pipefail

camera_path=/dev/v4l/by-id/usb-Innomaker_Innomaker-U20CAM-1080p-S1_SN0001-video-index0
follower_port=/dev/serial/by-id/usb-1a86_USB_Single_Serial_5B14113226-if00

lerobot-rollout \
  --strategy.type=base \
  --inference.type=remote \
  --inference.endpoint=tcp/127.0.0.1:7447 \
  --inference.deployment=manipulation \
  --inference.mode=chunk \
  --inference.semantics=so101-degrees-gripper-percent-v1 \
  --robot.type=so101_follower \
  --robot.port="$follower_port" \
  --robot.id=dave_arm \
  --robot.use_degrees=true \
  --robot.cameras="{world: {type: opencv, index_or_path: \"$camera_path\", width: 640, height: 480, fps: 30, fourcc: MJPG, warmup_s: 3}}" \
  --rename_map='{"observation.images.world":"observation.images.camera1"}' \
  --task="Pick up the cube and place it in the cup" \
  --fps=30 \
  --duration=20 \
  --interactive=true \
  --return_to_initial_position=false