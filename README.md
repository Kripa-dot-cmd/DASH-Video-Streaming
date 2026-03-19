# DASH Video Streaming Project
### CSI_6_SIT Smart Internet Technologies

## Project Overview
End-to-end DASH video streaming implementation using Linux VMs, ffmpeg transcoding, Aapache web server, and dash.js player.

## System Architecture
- **Server VM**: Ubuntu Server, Apache2, ffmpeg, iPerf
- **Client VM**: Ubuntu Desktop, Firefox, iPerf 
- **Network**: Internal Network (192.168.56.0/24)
- **Server IP**: 192.168.56.10
- **Client IP**: 192.168.56.20

## Installation & Deployment Instructions

### Step 1: Install ffmpeg
```bash
sudo apt update
sudo apt install ffmpeg -y
ffmpeg -version
```
### Step 2: Transcode Videos
```bash
ffmpeg -i video1.mp4 -b:v 1.5M -bufsize 1.5M -preset ultrafast video1_1500k.mp4
ffmpeg -i video1.mp4 -b:v 2.0M -bufsize 2.0M -preset ultrafast video1_2000k.mp4
ffmpeg -i video1.mp4 -b:v 4.0M -bufsize 4.0M -preset ultrafast video1_4000k.mp4
```

### Step 3: Create DASH Manifests
```bash 
ffmpeg -i video1_1500k.mp4 -i video1_2000k.mp4 -i video1_4000k.mp4 \
-map 0 -map 1 -map 2 -c copy -f dash -seg_duration 4 \
-use_template 1 -use_timeline 1 manifest1.mpd
```

### Step 4: Setup Apache Web Server
```bash
sudo apt install apache2 -y
sudo mkdir -p /var/www/html/dash/video1
sudo mkdir -p /var/www/html/dash/video2
sudo chmod -R 777 /var/www/html/dash/
sudo service apache2 start
```

### Step 5: Setup DASH Player
Access the player at: http://192.168.56.10/player.html

### Step 6: iPerf TCP Connection 
```bash
# On Server
iPerf -s
# On Client 
iPerf -c 192.168.56.10 -b 1M -S 0x10

### Step 7: Traffic Control Scenarios

#### TBF ( Token Bucket Filter)
```bash
sudo tc qdisc add dev enp0s8 root tbf rate 2.5mbit burst 20k latency 50ms
```

#### HTB (Hierarchical Token Bucket)
```bash
sudo tc qdisc add dev enp0s8 root handle 1: htb default 10
sudo tc class add dev enp0s8 parent 1: classid 1:10 htb rate 2.5mbit ceil 5mbit burst 20k
```

#### Traffic Ploicing (Client Ingress)
```bash
sudo tc qdisc add dev enp0s8 ingress
sudo tc filter add dev enp0s8 parent ffff: protocol ip u32 match u32 0 0 police rate 3.5mbit burst 20k drop flowid :1
```

## MOS Results
| Scenario | MOS Score | Quality |
|----------|-----------|---------|
| TBF 2.5Mbps | 4 | Good |
| HTB 2.5-5Mbps | 3 | Fair |

	
