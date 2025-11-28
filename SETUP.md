# Wav2Lip Non-Commercial Open Source Setup Guide

This guide will help you install and set up the non-commercial open source version of Wav2Lip for lip-syncing videos.

## Prerequisites

Before starting, ensure you have the following installed on your system:

1. **Python 3.6** (required version)
2. **ffmpeg**: 
   - Linux: `sudo apt-get install ffmpeg`
   - Windows: Download from [ffmpeg.org](https://ffmpeg.org/download.html)
   - macOS: `brew install ffmpeg`

## Installation Steps

### 1. Clone the Repository

```bash
git clone https://github.com/Rudrabha/Wav2Lip.git
cd Wav2Lip
```

### 2. Install Python Dependencies

Install the required Python packages:

Note: requirements.txt fixed packages version may be conflict, remove version to make the installation works.
Removing version causes version unstable.

```bash
pip install -r requirements.txt
```

**Note**: If you encounter version compatibility issues, try these alternatives:

**Option A - Compatible versions:**
```bash
pip install librosa==0.7.0 numpy==1.17.1 opencv-contrib-python==4.4.0.44 opencv-python==4.4.0.44 torch==1.1.0 torchvision==0.3.0 tqdm==4.45.0 numba==0.48
```

**Option B - More flexible versions (if exact versions fail):**
```bash
pip install librosa==0.7.0 numpy>=1.17.1,<1.20.0 opencv-python>=4.4.0 opencv-contrib-python>=4.4.0 torch>=1.1.0,<1.8.0 torchvision>=0.3.0,<0.9.0 tqdm>=4.45.0 numba>=0.48,<0.55
```

### 3. Download Face Detection Model

Create the required directory and download the face detection model:

```bash
# Create the directory structure
mkdir -p face_detection/detection/sfd
```

Download the face detection pre-trained model from one of these links:
- **Primary Link**: [s3fd-619a316812.pth](https://www.adrianbulat.com/downloads/python-fan/s3fd-619a316812.pth)
- **Alternative Link**: [SharePoint Link](https://iiitaphyd-my.sharepoint.com/:u:/g/personal/prajwal_k_research_iiit_ac_in/EZsy6qWuivtDnANIG73iHjIBjMSoojcIV0NULXV-yiuiIg?e=qTasa8)

Place the downloaded file at: `face_detection/detection/sfd/s3fd.pth`

### 4. Download Pre-trained Wav2Lip Models

Create a checkpoints directory:

```bash
mkdir -p checkpoints
```

Choose and download one of these pre-trained models:

#### Option A: Wav2Lip (Highly Accurate Lip-sync)
- **Download**: [Wav2Lip Model](https://drive.google.com/drive/folders/153HLrqlBNxzZcHi17PEvP09kkAfzRshM?usp=share_link)
- **Best for**: Maximum lip-sync accuracy

#### Option B: Wav2Lip + GAN (Better Visual Quality)
- **Download**: [Wav2Lip + GAN Model](https://drive.google.com/file/d/15G3U08c8xsCkOqQxE38Z2XXDnPcOptNk/view?usp=share_link)
- **Best for**: Better visual quality with slightly less accurate lip-sync

Place the downloaded checkpoint file in the `checkpoints/` folder.

## Usage

### Activate Python Virtual Environment
wav2lip_env\Scripts\activate

### Basic Inference

Generate lip-synced videos using this command:

```bash
python inference.py --checkpoint_path checkpoints/Wav2Lip-SD-NOGAN.pt --face <input_video.mp4> --audio <audio_file.wav>
```

**Example**:
```bash
python inference.py --checkpoint_path checkpoints/Wav2Lip-SD-NOGAN.pt --face sample\big_buck_bunny.mp4 --audio sample\harvard.wav
```

The result will be saved as `results/result_voice.mp4` by default.

### Advanced Options

#### Improve Results with Padding
```bash
python inference.py --checkpoint_path checkpoints/wav2lip_gan.pth --face video.mp4 --audio audio.wav --pads 0 20 0 0
```

#### Disable Face Smoothing (for artifacts)
```bash
python inference.py --checkpoint_path checkpoints/wav2lip_gan.pth --face video.mp4 --audio audio.wav --nosmooth
```

#### Adjust Resolution
```bash
python inference.py --checkpoint_path checkpoints/wav2lip_gan.pth --face video.mp4 --audio audio.wav --resize_factor 2
```

#### Custom Output Path
```bash
python inference.py --checkpoint_path checkpoints/Wav2Lip-SD-NOGAN.pt --face sample\big_buck_bunny.mp4 --audio sample\xe_dien.wav --outfile results/my_output.mp4
```

## Tips for Better Results

1. **Adjust Face Padding**: Use `--pads 0 20 0 0` to include more of the chin region
2. **Handle Artifacts**: If you see mouth displacement or double mouths, try `--nosmooth`
3. **Resolution Matters**: The model works better on lower resolution faces (720p often better than 1080p)
4. **Experiment with Models**: Try both the regular Wav2Lip and GAN versions to see which works better for your content
5. **Audio Quality**: Ensure your audio is clear and well-synchronized

## Supported Audio Formats

The audio source can be any file supported by FFMPEG:
- `*.wav`
- `*.mp3`
- Video files (audio will be automatically extracted)

## Troubleshooting

### Common Issues

1. **Package Version Conflicts**: 
   - Use a virtual environment to avoid conflicts with existing packages
   - If exact versions in requirements.txt are unavailable, use the compatible versions provided above

2. **Librosa Compatibility Error** (`TypeError: mel() takes 0 positional arguments`):
   - This happens with newer librosa versions
   - The audio.py file has been updated to fix this issue
   - Make sure you're using librosa==0.7.0

3. **OpenCV Version Not Found**:
   - Some older OpenCV versions are no longer available
   - Use opencv-python==4.4.0.44 instead of 4.1.0.25

4. **Import Errors**: Make sure all dependencies are installed with correct versions

5. **CUDA Issues**: If you have GPU issues, you can run on CPU (will be slower)

6. **Face Detection Problems**: Ensure the s3fd.pth file is in the correct location

7. **Poor Results**: Try adjusting `--pads`, `--resize_factor`, or `--nosmooth` parameters

### Docker Alternative

If you encounter dependency issues, there's a Docker image available. Check this [gist](https://gist.github.com/xenogenesi/e62d3d13dadbc164124c830e9c453668) for instructions.

## Important Legal Notice

⚠️ **This is for NON-COMMERCIAL use only**

- ✅ Research purposes
- ✅ Academic use  
- ✅ Personal projects
- ❌ Commercial applications

For commercial use, contact the authors directly at:
- rudrabha@synclabs.so
- prajwal@synclabs.so

## Quick Test

To verify your installation works:

1. Download a sample video and audio file
2. Run the basic inference command
3. Check if `results/result_voice.mp4` is generated successfully

## Additional Resources

- **Colab Notebook**: [Interactive Demo](https://colab.research.google.com/drive/1tZpDWXz49W6wDcTprANRGLo2D_EbD5J8?usp=sharing)
- **Tutorial Video**: [What Make Art Tutorial](https://www.youtube.com/watch?v=Ic0TBhfuOrA)
- **Paper**: [Original Research Paper](http://arxiv.org/abs/2008.10010)
- **Commercial Version**: [Sync.so](https://sync.so/) for higher quality results

---

**Setup Complete!** You should now be able to generate lip-synced videos using Wav2Lip.