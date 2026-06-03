with drug_summary as (
    select * from {{ ref('int_partd_drug_summary') }}
),

final as (
    select
        generic_name,
        brand_name,
        prescriber_specialty,
        prescriber_state,
        total_prescribers,
        total_claims,
        total_beneficiaries,
        total_drug_cost,
        cost_per_claim,
        cost_per_beneficiary,
        ge65_total_claims,
        ge65_total_drug_cost,

        -- % of spend on 65+ patients
        round(ge65_total_drug_cost /
            nullif(total_drug_cost, 0) * 100, 2) as pct_spend_ge65

    from drug_summary
)

select * from final