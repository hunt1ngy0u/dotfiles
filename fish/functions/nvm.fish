function nvm
    set -gx NVM_DIR "$HOME/.nvm"
    bass source /usr/share/nvm/nvm.sh --no-use ';' nvm $argv
end
