with prescribers as (
    select * from {{ ref('stg_partd_prescribers') }}
),

final as (
    select
        prescriber_npi,
        prescriber_last_name,
        prescriber_first_name,
        prescriber_city,
        prescriber_state,
        prescriber_specialty,
        count(distinct generic_name)            as unique_drugs_prescribed,
        sum(total_claims)                       as total_claims,
        sum(total_beneficiaries)                as total_beneficiaries,
        sum(total_drug_cost)                    as total_drug_cost,
        round(sum(total_drug_cost) /
            nullif(sum(total_claims), 0), 2)    as cost_per_claim

    from prescribers
    group by 1, 2, 3, 4, 5, 6
)

select * from final