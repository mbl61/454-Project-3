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
cd src/
test
```

# Generate video

1. Install ffmpeg.
2. Run (replace the path as needed):
```sh
ffmpeg -framerate 25 -start_number 1 -i "output/AAnts/out%04d.jpg" -c:v libx264 -pix_fmt yuv420p -movflags +faststart "output/AAnts.mp4"
```

# Best Fit Parameters

## Ants
$$
\lambda = 30\\
\alpha = 0.05\\
\gamma = 30
$$

## Deer
$$
\lambda = 30\\
\alpha = 0.05\\
\gamma = 15
$$

## Ship
$$
\lambda = 50\\
\alpha = 0.05\\
\gamma = 30
$$

## Virat
$$
\lambda = 30\\
\alpha = 0.01\\
\gamma = 30
$$

# Report

See [project3_report.pdf](project3_report.pdf) for the report.

# videos

See [videos/](videos/) for the generated videos.