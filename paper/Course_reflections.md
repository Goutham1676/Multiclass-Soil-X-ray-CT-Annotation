# Project evolution and lessons learned

I started this project with the goal of training nnU-Net to segment soil X-ray µCT images. Given the complexity and number of steps involved, I focused on an earlier step during this semester. I developed a workflow for creating labels that I could save, reopen, and review before using them for training. I used the bundled example to check that edits were preserved when I saved and reopened the label stack.

## Modeling Intro

The Modeling Intro exercises showed me how to turn code from a notebook into a reusable Python functions. In class during this exercise, I moved functions into *BaTri.py* so I could import and test them from a notebook. I used the same approach in my soil CT project by organizing TIFF stack loading to *image_io.py*, grayscale normalization in *preprocessing.py*, and threshold selection in *annotation.py*. The notebook calls these functions and guides users through image inspection, preprocessing, and annotation. I also used git to track changes and ruff to check the Python code.

## Analytical Modeling

Comparing full and reduced regression models taught me to look beyond a single score and check where a model performs poorly. Especially I found it useful to look at adjusted R2 and residual plots together when deciding whether keeping more variables improved the model. I was only able to complete a part of StackGP exercise. It helped me understand how symbolic regression searches for an equation and why the results can be harder to interpret with real data. I can apply these lessons when I evaluate nnU-Net. I plan to calculate Dice scores for each soil class and inspect the predicted labels in napari to see which features the modle has trouble identifying.

## Physical Modeling

I ran examples in MFEM and used a Michigan TIFF image with BESFEM. These exercises helped me understand how features in an image can be used to define the geometry for simulation. I could run the simulations and generate output files, but I had trouble in viewing the results with the display setup on my computing system. Working through the exercises helped me follow how the input image was used to generate a mesh and how that mesh was used in the simulation. This gives me another way to think about the soil annotations. In my project, for example, labeled pore spaces from X-ray µCT images could provide geometry for future simulations of water flow through soil.

## Data-Driven Modeling

In the data-driven modeling exercises, I explored weather data from Open-Meteo and compared the classification, regression, and clustering methods using the wine dataset. TPOT showed little improvement over logistic regression on the dataset we used. That comparison showed me why it is worth checking how well a simpler model performs before spending more time searcing for a complex one. Running TPOT on the HPCC also taught me how to submit jobs with Slurm and compare runs with different random seeds. For future nnU-Net work, I can apply the same lessons by documenting the training runs and setting aside entire soil cores for testing. That will help see how well the model works on new samples.

I plan to keep using this workflow to annotate more soil cores and prepare a dataset for nnU-Net training. My goal is to develop a model that can segment images from sites with different soil types, vegetation, and land uses. If the model works well on new soil cores, I could potentially use it to identify soil features in X-ray µCT images for my thesis research.

# AI usage disclosure

I used Grammarly to correct for the grammatical mistakes and improve while writing the reflection descriptions.

# Acknowledgements

I thank Dr. Dirk Colbry for the course lectures and my classmates for working with me on the exercises.