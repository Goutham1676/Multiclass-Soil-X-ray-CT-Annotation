# Multiclass Annotation of Soil X-ray CT images

I developed a workflow to prepare 3D soil X-ray CT images and manually label soil features in napari. The workflow starts with an initial soil mask and end with an editable TIFF label stack that can be saved and reopened. This serves as the ground-truth data for nnU-Net segmentation

## Project Workflow

The current workflow focuses on preparing soil X-ray CT images and creating multiclass annotations.

1. Load, inspect, and normalize the CT stack.
2. Use Otsu thresholding and an interactive slider to select the initial soil matrix.
3. Open the image in Napari for manual annotation and refinement.
4. Save the annotations as a 3D TIFF stack for continued editing.

Existing annotations are loaded directly without repeating the threshold selection.


## Repository Structure

- `paper/` – original project proposal, course paper, and class reflections
    - [JOSS style paper](paper/paper.md) and [bibliography](paper/paper.bib)
    - [Original project proposal](paper/proposal.md)
    - [Course reflections](paper/Coures_reflections.md)
- `soilct_segmentation/` – Python code for the project
- `environment.yml` – software environment information
- `pyproject.toml` – Python project configuration
- `01_soilct_annotation.ipynb` – current preprocessing and Napari annotation workflow
- `Makefile` – commands for environment setup and automated testing



## Setup, Testing and Validation

### 1. Clone the repository

Clone the project from GitHub and navigate to the repository directory.

```bash
git clone https://github.com/Goutham1676/Multiclass-Soil-X-ray-CT-Annotation.git
cd Multiclass-Soil-X-ray-CT-Annotation
```

### 2. Create the Conda environment

Make sure Conda is installed. If not, download and install [Miniforge3](https://github.com/conda-forge/miniforge), which provides a lightweight Conda installation.
Create the environment using the provided `environment.yml` file.

```bash
conda env create --prefix=./.envs -f environment.yml
conda activate .\.envs
```

The environment includes the Python dependencies required for preprocessing, annotation, and testing.

#### Update an existing Conda environment

If new dependencies are added to `environment.yml` or if you encounter any dependency related issues, update the existing Conda environment from the repository root.

```bash
conda env update --prefix=./.envs -f environment.yml
```

Restart the Jupyter kernel after updating the environment.

### 3. Check the environment

From the repository root, run:

```bash
make help
make test
```

`make help` displays the available automation commands, and `make test` runs the automated tests.

The expected result is 11 passing tests. Some warnings may appear from Napari-related dependencies, but the UI works fine.

### 4. Start JupyterLab

With the `soilct` environment activated, run:

```bash
jupyter lab
```

Open `01_soilct_annotation.ipynb`.

This notebook provides the workflow for preprocessing soil CT images, selecting initial thresholds, and manually refining annotations in Napari. A graphical desktop environment is required for Napari.

### 5. Run the annotation workflow

1. Place a 3D TIFF stack (`.tif` or `.tiff`) in `soilct_segmentation/Input data/`, or change `input_dir` to use a folder on your local disk.
2. Open `01_soilct_annotation.ipynb` and run the cells in order.
3. Inspect the image, adjust the threshold slider, and click **Accept**.
4. Open Napari to inspect the initial segmentation and make manual edits if needed.
5. Press `Ctrl+S` or close the Napari window to save.

Annotations are saved as 3D TIFF files in `soilct_segmentation/Annotations/` and can be reopened for further editing.


### Assumptions and Limitations

- Zero-valued voxels are treated as background during normalization and Otsu threshold calculation.

- Initial matrix labels are based on intensity thresholds and require manual review.

- The bundled example is a 16-slice CT stack with annotations on one slice.


## Current Status

The project provides a working workflow for preprocessing 3D soil X-ray CT images, selecting initial soil matrix thresholds, and manually annotating multiple soil features in Napari. The annotations can be saved and reopened for continued editing.

The workflow is organized into reusable Python modules and a Jupyter notebook, with documented setup instructions and automated testing. During validation, all 11 tests passed, Ruff reported no issues, and manual annotation edits were successfully saved and reopened. Automated testing was also performed through GitHub Actions.


## Next Steps

The next step is to annotate and review more representative soil CT samples.
Future work will convert the CT images and their labels to nnU-Net format,
train a multiclass segmentation model, and evaluate its performance on
soil CT samples held out from training.

## Related Work

The [nnUNet4SoilXrayCT repository](https://github.com/MaxPhal/nnUNet4SoilXrayCT)
provides an example of using nnU-Net for soil X-ray CT segmentation and will be used as a reference during this project.

The goal here is not to completely reproduce that work, but to apply and evaluate the workflow using the current dataset with a different set of segmentation classes.