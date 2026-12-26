# Drops client-sent X-Forwarded-For, adds browser security headers,
# and hides server version headers.
when HTTP_REQUEST {
    while { [HTTP::header exists "X-Forwarded-For"] } {
        HTTP::header remove "X-Forwarded-For"
    }
}

when HTTP_RESPONSE {
    foreach name { "Server" "X-Powered-By" "X-AspNet-Version" "X-AspNetMvc-Version" } {
        while { [HTTP::header exists $name] } {
            HTTP::header remove $name
        }
    }

    HTTP::header replace "X-Content-Type-Options" "nosniff"
    HTTP::header replace "Referrer-Policy" "strict-origin-when-cross-origin"
    HTTP::header replace "Permissions-Policy" "camera=(), geolocation=(), microphone=()"

    if { not [HTTP::header exists "Content-Security-Policy"] } {
        HTTP::header insert "Content-Security-Policy" "frame-ancestors 'self'; object-src 'none'; base-uri 'self'"
    }
}
