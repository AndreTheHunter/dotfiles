#shellcheck source-path=..
source "$HOME/.bash_functions/strict.bash"
source "$HOME/.bash_functions/require-var.bash"

copy-ssh-id() {
	local key=$1
	shift
	require-var key
	local host
	for host in "$@"; do
		ssh-copy-id -i "$HOME/.ssh/$key.pub" "$host"
	done
}
