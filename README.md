# VESO Findings

This repository keeps reproducible results from VESO work on local inference, ternary models, and AMD Radeon hardware.

The goal is simple: another person can read one directory, run the command, and compare the result.

## Status labels

- `preliminary`: one run or one machine. Independent reproduction is still open.
- `replicated`: two or more independent runs agree.
- `negative`: the test ran, and the result did not support the claim or did not improve the metric.
- `retracted`: a later result corrects or withdraws an earlier claim.

## Directory layout

```
findings/
  YYYY-MM-DD-short-name/
    README.md
    commands.sh
    data/
```

Each finding directory must include a `README.md` with the claim, status, environment, exact commands, measurements, limits, and raw log files.

## Evidence rules

Do not infer a model format from its name. Check the file header, tensor types, metadata, and license.

Record the model file, size, license, and SHA-256 when available. Record the engine commit, GPU, backend, driver, context size, batch size, and exact command.

Do not commit model weights. Do not commit secrets, private host names, or personal file paths.

## Contribute

Use the organization issue forms for a reproduction attempt, a new finding, or a hardware report. Read the organization [CONTRIBUTING.md](https://github.com/veso-labs/.github/blob/main/CONTRIBUTING.md).

## License

Findings text, commands, and measurements are licensed under CC-BY-4.0 unless a directory states a different license. Model weights keep their own license.
