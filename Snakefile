# ==============================================================================
# Snakemake workflow template for CatOpt (Updated)
# ==============================================================================

rule all:
    input:
        "results/catopt_predictions.csv"

rule run_catopt:
    input:
        sequences="data/input_sequences.csv",
        script="CatOpt/code/catopt.py" 
    output:
        results="results/catopt_predictions.csv"
    log:
        "logs/run_catopt.log"
    params:
        out_prefix="results/catopt_predictions"
    shell:
        """
        cd CatOpt/code && \
        python catopt.py --task pHopt \
            --input ../../{input.sequences} \
            --output ../../{params.out_prefix} \
            > ../../{log} 2>&1
        """