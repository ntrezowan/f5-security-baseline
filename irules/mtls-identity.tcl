# Passes the verified client certificate identity to the backend
# and drops any identity headers the client sent.
when HTTP_REQUEST {
    foreach name { "X-Forwarded-For" "X-Client-Cert-Subject" "X-Client-Cert-Issuer" "X-Client-Cert-Serial" } {
        while { [HTTP::header exists $name] } {
            HTTP::header remove $name
        }
    }

    if { [SSL::cert count] < 1 || [SSL::verify_result] != 0 } {
        HTTP::respond 403 content "client certificate required" "Content-Type" "text/plain" "Connection" "close"
        return
    }

    set client_cert [SSL::cert 0]
    HTTP::header insert "X-Client-Cert-Subject" [X509::subject $client_cert]
    HTTP::header insert "X-Client-Cert-Issuer" [X509::issuer $client_cert]
    HTTP::header insert "X-Client-Cert-Serial" [X509::serial_number $client_cert]
}
