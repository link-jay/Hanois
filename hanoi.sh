hanoi() {
    local source=$1
    local target=$2
    local mid=$3
    local layers=$4
    if [[ $((layers)) -eq 1 ]]; then
	printf "move %s to %s.\n" $source $target
    else
	hanoi $source $mid $target $((layers - 1))
	printf "move %s to %s.\n" $source $target
	hanoi $mid $target $source $((layers - 1))
    fi
}

hanoi "A" "C" "B" 5
