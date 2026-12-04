# Multiclass Annotation of Soil X-ray CT Images

By Goutham Thotakuri


## Summary

X-ray computed tomography (CT) makes it possible to examine the internal structure of soil in three dimensions without physically disturbing the sample. However, separating different soil components from CT images can be difficult because several materials may have similar grayscale intensities.

This project will develop a reproducible workflow for annotating 3D soil X-ray CT images. The workflow will use intensity thresholding to create an initial soil matrix mask and napari to manually label soil matrix, stones, organic matter, roots, biopores, and other pores. The annotations will be saved as editable TIFF stacks that can be reopened for review and further editing.

Preparing the annotated data for nnU-Net, training a model, and evaluating predictions on unseen samples are planned as future work.


## Overview

Soil X-ray CT images contain valuable information about both soil and pore components, as well as biological features such as roots and other organic material. Identifying these components is important for studying how roots interact with soil structure and how different physical and biological features are distributed within the soil. The main question is how intensity thresholding and manual editing in napari can be combined to create and review multiclass labels for 3D soil X-ray CT images.


## Software or Project Description

The project will use a Jupyter notebook to load, inspect, and normalize 3D soil X-ray CT stacks. For a new annotation, the user will adjust the intensity thresholds to create an initial soil matrix mask on the middle slice.

In napari, the user will view the CT image and label layer together, correct the initial matrix mask, and manually label other soil features. The labels will be saved as a separate 3D TIFF stack. When a saved annotation is reopened, the notebook will check that its dimensions match the CT image before editing continues.


## Project Goals and Timeline

The goal is to develop a reproducible workflow for annotating soil CT images.

September

\- Set up the GitHub repository and Python environment.
\- Built the first working annotation workflow in napari.

October

\- Ran automated tests and checked that saved annotations reopened correctly.
\- Revised the Python scripts and documentation after peer review.

November

\- Updated the notebook with an interactive threshold slider.
\- Verified the workflow and clarified the setup and testing instructions.

December

\- Finalize the project documentation for submission.
\- Complete the final report and presentation.



## Methods and Workflow

The project will use soil X-ray µµCT images as the input data. Ground truth labels will be created in napari for soil matrix, stones, organic matter, roots, biopores, and other pores. The annotations will be manually reviewed against CT images and saved as TIFF stacks.

The basic workflow will be:

CT images → preprocessing → initial soil matrix mask → annotation in napari → manual annotation review → save and reopen TIFF labels

I will use Python for data preparation and to check that the dimensions of the saved labels match the CT stack when reopened.

GitHub will be used for version control, and the repository will include documentation and environment information for the workflow.


## Anticipated Challenges

A major challenge is that some soil components may have similar grayscale values, which can make manual annotation difficult. Another challenge is assigning labels consistently where the boundaries between soil components are unclear.

The 3D CT images are also large, so manual annotation may take considerable time. To keep the project manageable, the initial work will focus on a small subset of the available CT images.


## Expected Outcomes

By the end of the semester, I expect to have a working workflow for preparing soil X-ray µCT images, creating multiclass annotations in napari, and saving the labels as TIFF stacks.

I will consider the workflow successful if a user can follow the notebook with the example CT stack, edit and save the labels, and confirm that the edits are still there when the labels are reopened.
