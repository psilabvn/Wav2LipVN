

--

cd /home/psilab/Wav2Lip && source venv/bin/activate 
----------
# BEST SETTINGS - Fixed blending, better quality
python inference.py --checkpoint_path checkpoints/Wav2Lip-SD-GAN.pt --face input/thl.mp4 --audio input/thl.wav --outfile output/debug_test.mp4 --face_det_batch_size 4 --wav2lip_batch_size 8 --resize_factor 1 --pads 10 15 10 10

python inference.py --checkpoint_path checkpoints/wav2lip_gan.pth --face input/thl.mp4 --audio input/thl.wav --outfile output/debug_test.mp4 
# Original with old settings (blur issue)
# python inference.py --checkpoint_path checkpoints/Wav2Lip-SD-GAN.pt --face input/thl.mp4 --audio input/thl.wav --outfile output/debug_test.mp4 --face_det_batch_size 4 --wav2lip_batch_size 32 --resize_factor 2

python inference.py --checkpoint_path checkpoints/wav2lip_gan.pth --face input/thl.mp4 --audio input/thl.wav --resize_factor 2 --outfile output/debug_test.mp4 

