if [ $(hostname) = "mlizg-pim" ] || [ $(hostname) = "mlres-pim" ]; then
    ZSH_DOTFILE_PATH="/Users/pbongaerts/Github/workflow/dotfiles/zsh"
elif [ $(hostname) = "deepkat" ] || [ $(hostname) = "shipcontainer" ] ; then
	ZSH_DOTFILE_PATH="/home/pbongaerts/Github/workflow/dotfiles/zsh"
elif [ $USERNAME = "deepcat" ]; then
    ZSH_DOTFILE_PATH="/home/deepcat/workflow/dotfiles/zsh"
elif { [ "$(hostname)" = "deepsquid" ] || [ "$(hostname)" = "deepsheep" ]; } && [ "$USERNAME" = "pbongaerts" ]; then
    ZSH_DOTFILE_PATH="/home/pbongaerts/workflow/dotfiles/zsh"
fi

# Make new files group-writable on lab servers (shared reefscapegenomics folders)
if [ $(hostname) = "deepsheep" ] || [ $(hostname) = "deepsquid" ]; then
    umask 002
fi

# Environmental variables
echo "# ENVIRONMENTAL VARIABLES"
source $ZSH_DOTFILE_PATH/.env

# Oh My Zsh
echo "# OH MY ZSH"
source $ZSH/oh-my-zsh.sh

# Antigen
echo "# ANTIGEN"
source ~/.antigen/antigen.zsh
source $ZSH_DOTFILE_PATH/.antigen_settings

# Aliases
echo "# ALIASES"
source $ZSH_DOTFILE_PATH/.aliases

# Functions
echo "# FUNCTIONS"
source $ZSH_DOTFILE_PATH/.functions

# Load Conda (manual)
if [[ $- == *i* ]]; then
  source "$ZSH_DOTFILE_PATH/.conda_init"
fi
export PATH="$HOME/.local/bin:$PATH"
