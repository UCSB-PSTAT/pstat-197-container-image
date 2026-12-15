FROM registry.cloud.college.ucsb.edu/ucsb/rstudio-base:latest

LABEL maintainer="LSIT Systems <lsitops@ucsb.edu>"

USER root

# R Package Installs
RUN R -e "install.packages(c( 'janitor', 'keras', 'qdapRegex', 'rvest', 'stopwords', 'tensorflow', 'textstem', 'tidymodels', 'tidytext', 'tidyverse', 'tokenizers'), repos = 'https://cloud.r-project.org/', Ncpus = parallel::detectCores())"

# Python Installs

RUN pip install \
    beautifulsoup4 \
    keras \
    nltk \
    numpy \
    pandas \
    plotnine \
    requests \
    spacy \
    stopwordsiso \
    tensorflow

RUN mamba install -y -c conda-forge \
    r-tidytext \
    && mamba clean -afy

RUN pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

# Disable downloads from JupyterHub. 
RUN jupyter labextension disable @jupyterlab/docmanager-extension:download ; \
    jupyter labextension disable @jupyterlab/filebrowser-extension:download

# Disable downloads from RStudio

RUN echo 'allow-file-downloads=0' >> /etc/rstudio/rsession.conf

USER $NB_USER

