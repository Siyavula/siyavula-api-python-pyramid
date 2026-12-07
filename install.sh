#!/bin/bash
red=`tput setaf 1`
green=`tput setaf 2`
yellow=`tput setaf 3`
reset=`tput sgr0`

PYTHON=python3.13

if ! command -v $PYTHON > /dev/null; then
    echo "${red}$PYTHON is required${reset}"
    exit 1
fi

# Create the virtual environment
python_version_check="import sys; print(sys.version_info[:2])"
if [ -x "venv/bin/python" ] && [ "$(venv/bin/python -c "$python_version_check")" = "$($PYTHON -c "$python_version_check")" ]; then
    echo "${green}Virtual environment exists${reset}"
else
    echo "${yellow}Creating Virtual environment${reset}"
    rm -rf venv
    $PYTHON -m venv venv
    echo "${green}Virtual environment created${reset}"
fi

# Upgrade packaging tools
echo "${yellow}Upgrade packaging tools${reset}"
venv/bin/pip install --upgrade pip setuptools

# Install app
echo "${yellow}Installing siyavula_api_python_pyramid${reset}"
cd siyavula_api_python_pyramid
../venv/bin/pip install -e ".[testing]"
echo "${green}Completed installing siyavula_api_python_pyramid successfully${reset}"

# Install requirements
echo "${yellow}Installing requirements${reset}"
cd ../
venv/bin/pip install -r requirements.txt

echo "  ${green}Installation completed successfully${reset}"
