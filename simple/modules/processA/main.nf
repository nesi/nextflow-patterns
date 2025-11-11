process processA {
    input:
    tuple val(lat), val(lon), val(seed)

    output:
    tuple stdout, path('*.json')

    script:
    def id = task.index
    """
    echo ${seed}
    jq -n\
        --arg lat "${lat}" \
        --arg lon "${lon}" \
        --arg seed "${seed}" \
        '{latitude: $lat, longitude: $lon, seed: $seed}' > "${id}.json"
    """
}