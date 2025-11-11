process processC {
    input:
    path scores

    output:
    path 'output.json'

    script:
    """
    jq -s '.' ${scores} > output.json
    """
}