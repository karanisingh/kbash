#!/bin/bash



#------------------------------------------------------------
# Colors
#------------------------------------------------------------


# All the color codes command
# color(){ for c; do printf '\e[48;5;%dm%03d   ' "$c" "$c"; done; printf '\e[0m \n'; }; IFS=$' \t\n'; color {0..15}; for ((i=0;i<6;i++)); do color $(seq $((i*36+16)) $((i*36+51))); done; color {232..255}

# Output colors
declare -A colors=( 
    ["lred"]=001      ["dred"]=088      ["bred"]=196      ["red"]=160
    ["lorange"]=216   ["dorange"]=130   ["borange"]=202   ["orange"]=208
    ["lyellow"]=003   ["dyellow"]=178   ["byellow"]=226   ["yellow"]=220
    ["lgreen"]=002    ["dgreen"]=022    ["bgreen"]=040    ["green"]=034
    ["lblue"]=004     ["dblue"]=019     ["bblue"]=021     ["blue"]=027
    ["lpurple"]=105   ["dpurple"]=055   ["bpurple"]=057   ["purple"]=099
    ["lpink"]=219     ["dpink"]=201     ["bpink"]=207     ["pink"]=213
    ["black"]=016     ["grey"]=008      ["white"]=007
)

# Colorized echo
#
#    Usage:
#       - Change background
#            $ out -b white "This has a white background"
#       - Change foreground
#            $ out -f white "This has a white foreground"
#       - Change both
#            $ out -b white -f black "This has a white background and black foreground"
function out () { 
    local bg=""
    local fg=""
    # Parse flags
    while [[$# -gt 0 ]]; do
        case "$1" in 
            -b)
                msg += "${colors[$2]}"
                shift 2
                ;; 
            -f)
            *)
        esac
    done 

    # Both
    if [[ $1 == "n" && $2 == "n"]]; the

    # Just background

    # Just foreground


}
