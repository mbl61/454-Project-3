# 454-Project-3

Place the unzipped dataset folder into the project root directory.

```
454-Project-3/
├── src/
└── DataSets/
    ├── AAnts/
    ├── ...
    └── walk/
```

# How to run

```
src/test.m
```

# Generate video

1. Install ffmpeg.
2. Run (replace the path as needed):
```sh
ffmpeg -framerate 25 -start_number 1 -i "output/AAnts/out%04d.jpg" -c:v libx264 -pix_fmt yuv420p -movflags +faststart "output/AAnts.mp4"
```
