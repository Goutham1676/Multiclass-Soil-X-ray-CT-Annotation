---
title: 'Multiclass Soil X-ray CT annotation'
authors:
  - name: Goutham Thotakuri
    affiliation: '1'
affiliations:
  - name: Michigan State University
    index: 1
bibliography: paper.bib
---

# Summary

X-ray micro-computed tomography (X-ray µCT) allows researchers to visualize the internal structure of soil in 3D without disturbing the sample. The composition and spatial arrangement of soil features influence how plants interact with soil. To study these interactions, researchers first need to identify and label these features in the images.

This project provides a Python workflow that prepares soil X-ray µCT images for manual annotation in napari, an open source image viewer. The workflow uses grayscale intensity thresholding to create an initial soil matrix mask on the middle slice of each 3D stack. Because grayscale intensities can vary between imaging sessions, users can adjust the threshold range for each scan and refine the resulting mask in napari. Users can label other soil features and save the annoatatinos as a separate TIFF stack for review and further editing. Applying this workflow to samples from different soil types, vegetation, and land uses could help build a training dataset for an nnU-Net model that can potentially work across a wider range of soils.

# Statement of need

Soil structure affects the root growth preference either through soil matrix or existing pores. Growing roots can also change the soil around them [@lucas2019]. Researchers have used X-ray µCT images of intact soil cores to compare pore structure under different soil management practices and to examine how porosity and pore connectivity changed [@pires2017]. However, to obtain these measurements, researchers first need to identify the features of interest in the scanned images of soil. For example, studying whether roots grow either in existing pores, including biopores or through soil matrix requires identifying these features in the same 3D scan.

Labeling these features takes time and requires manual review, especially when working with 3D images from multiple soil cores. Soil features like matrix (mineral component), stones/rocks, pores, roots, and organic matter can differ in grayscale intensities, but their intensity ranges can also overlap. For example, if the soil core has water/moisture at the time scanning makes it extremely difficult to segment organic matter as the grayscale intensity values highly overlap [@elyeznasni2012]. @phalempin2025 showed that nnU-Net [@isensee2021] could segment several soil features and highlighted the need for more annotations from a wider range of samples to develop models that work across different soils.

This workflow is intended for soil researchers looking to prepare and review annotations across multiple scans. It gives users a common set of labels while allowing them to adjust the starting soil matrix mask for each scan. Researchers can reopen the saved labels alongside the original images to check and revise them. Using the same label classes for samples from sites with different soil types, vegetation, and land uses would make it easier to combine those annotations into a dataset for future nnU-Net training.

# State of the field

Fiji and napari provide tools for working with 3D images. Labkit, a Fiji plugin, allows users to draw and edit labels directly on images and supports automated segementation using a random forest classifier [@arzt2022]. But this project uses napari [@napari2019] because it can be opened directly from the Python notebook that is used to prepare the soil X-ray µCT images. The same notebook creates the initial soil matrix mask, opens the scan and labels for editing, and saves the edited labels as a TIFF stack that can be reopened.

Howevere, there are other tools that focus on segmenting specific features in soil scans. For example, Rootine uses grayscale intensity and root shape to identify roots in 3D X-ray CT images [@phalempin2021]. @phalempin2025 used nnU-Net to segment several soil constituents and showed how annotated images can support automated segmentation. The annotation approach used in this project was adopted from their [nnUNet4SoilXrayCT repository](https://github.com/MaxPhal/nnUNet4SoilXrayCT). Here, the focus is on preparing and reviewing labels for six soil classes, so researchers can build a set of annotated scans for future nnU-Net model training.

# Software design

This workflow uses a Jupyter notebook for interactive steps and Python functions for loading TIFF stacks, normalizing grayscale intensities, and creating the initial soil matrix mask. The notebook allows users to inspect the scan and see how their threshold choices affect the initial soil matrix mask. Keeping the processing functions in Python modules makes them easier to reuse and test independently.

Users can inspect the middle slice of the 3D stack and the grayscale intensity distribution before selecting thresholds. The notebook uses a global Otsu's method [@otsu1979] to suggest a default lower threshold from the nonzero intensities on the normalized stack. A slider lets users adjust both the lower and upper thresholds and compare the resulting mask with the original grayscale image side by side. Otsu's thresholding method provides users a consistent way to choose a starting threshold, and the slider allows users to account for differences in grayscale contrast between scans. Applying a initial mask to one slice keeps the threshold based labels limited to the slice the user is inspecting. However the remaining slices require manual annotation for interesting features.

In napari, users can refine the matrix mask and label other soil features. The class names, label values, and display colors are stored in a configuration file so the same labels can be used across scans. The workflow saves the annotations as a separate 3D TIFF stack. This lets researchers reopen the labels alonside the scan and continue editing over multiple sessions. When a saved annotation is reopened, the notebook checks that its dimensions match the CT stack to avoid any mislabeling to the ground truth data.

# Research impact

This repository includes a 16-slice soil X-ray µCT scan and a matching TIFF label stack. The middle slice contains the annotations for the six soil classes. This example allows researchers to open the scan and labels together in napari, compare the annotations with the grayscale image, and try editing and saving the labels. To check that annotations can be reviewed across sessions, an edited copy of the label stack was saved and reopened. The label values were preserved.

The next step is to annotate soil cores from sites with different soil types, vegetation, and land uses. Using the same label classes across these samples would make it easier to combine the annotations into a dataset for nnU-Net training. A trained model could then be tested on soil cores held out from training to see how well it segments new samples.


# AI usage disclosure

I used OpenAI ChatGPT and MSU Copilot to help me correct the Python code when I was stuck. Also, I used Grammarly to correct for the grammatical mistakes and improve while writing the draft and description.

# Acknowledgements

I thank Dr. Dirk Colbry for all the guidance and suggestions on improving the Python workflow. I also thank my colleagues for reviewing the code.

# References

