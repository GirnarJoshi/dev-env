# Welcome to my Development Container Image

The idea here is to make a repo with some  basic tools for scientific computing projects.
It is like the base set up which will get specialized for whatever the project is. Also, this lets me work on a familiar config on any computer. Now my basic set up can be git cloned and boom I am in famililar territory on any computer. 

This Repo supports 

## Containerized Development  
a. ubuntu linux distribution
b. Python ( 3.12 : numpy, pandas, scikit-learn, matplotlib, jupyternotebook with browser server)
c. C++ (g++, CMake, OpenMPI, OpenMP, Armadillo, gdb, clangd)
d. Rust (rustup, cargo, rustfmt, clippy, rust-analyzer)
e. NeoVim (lazy wim with language support and my favorite colorschemes)


### To Set Up 
1. install git 
a. on a mac this is done with [xcode--select --install]
b. on a windows it is [winget install Git.Git]
c. on a linux machine [sudo apt install git]


2. install docker
a. on a mac [brew install --cask docker] or download from the website 
b. on a windows [winget install Docker.DockerDesktop]
c. on a linux machine get from docker.com

3. Recomended install a Nerd Font and a nicer terminal like ghostty

4. navigate to the location you want the environment to be.

5. run the command [git clone https://github.com/GirnarJoshi/dev-env.git

6. build the image with [./build_i.sh] you may need to chmod +x these files 

7. enter the container with [./run_int.sh]

8a. run the jupyter notebook server with ./jnb.sh and copying one of the urls into your browser 

8b. open neovim and get working with [nvim .]
