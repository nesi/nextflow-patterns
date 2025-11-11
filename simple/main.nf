include {processA} from './modules/processA'
include {processC} from './modules/processC'

workflow {
    main:
    lats = channel.fromPath(params.lat_path)
            .splitText()
    lons = channel.fromPath(params.lon_path)
            .splitText()
    seeds = channel.fromPath(params.seed_path)
            .splitText()

    ch_inputs = lats
                .combine(lons)
                .combine(seeds)
                .randomSample(params.max_models, 234)

    processA(ch_inputs)

    A = processA.out

    filtered = A
    .collect({it[1]})

    C = processC(filtered)

    publish:
    c = C
}

output {
    c {
        path 'output'
    }
}