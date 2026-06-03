with prescribers as (
    select * from {{ ref('stg_partd_prescribers') }}
),

drug_summary as (
    select
        generic_name,
        brand_name,
        prescriber_specialty,
        prescriber_state,

        -- utilization aggregates
        count(distinct prescriber_npi)          as total_prescribers,
        sum(total_claims)                       as total_claims,
        sum(total_beneficiaries)                as total_beneficiaries,
        sum(total_drug_cost)                    as total_drug_cost,
        sum(total_day_supply)                   as total_day_supply,

        -- cost efficiency metrics
        round(sum(total_drug_cost) /
            nullif(sum(total_claims), 0), 2)    as cost_per_claim,
        round(sum(total_drug_cost) /
            nullif(sum(total_beneficiaries), 0), 2) as cost_per_beneficiary,

        -- 65+ utilization
        sum(ge65_total_claims)                  as ge65_total_claims,
        sum(ge65_total_drug_cost)               as ge65_total_drug_cost

    from prescribers
    group by 1, 2, 3, 4
)

select * from drug_summary