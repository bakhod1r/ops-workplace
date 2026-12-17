#!/usr/bin/env bash
# render_nginx PORT — print an nginx server block listening on PORT.
render_nginx() {
	local PORT=$1
	# CHANGE CODE BELOW THIS LINE
	cat <<EOF
server {
    listen ${PORT};
    log_format edge '$remote_addr $host';
    return 301 https://$host$request_uri;
}
EOF
	# CHANGE CODE ABOVE THIS LINE
}
