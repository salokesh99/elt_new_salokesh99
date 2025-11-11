with films_with_ratings AS (
    select 
        film_id,
        title,
        release_date,
        price,
        rating,
        user_rating,
        CASE 
            when user_rating >= 4.5 then 'Excellent'
            when user_rating >= 4.0 then 'Good'
            when user_rating >= 3.0 then 'Average'
            else 'Poor'
        END as rating_category
    from {{ ref('films') }}
),

films_with_actors AS (
    select 
        f.film_id,
        f.title,
        string_agg(a.actor_name, ',') as actors
    from {{ ref('films')}} as f
    left join {{ ref('film_actors') }} fa on f.film_id = fa.film_id
    left join {{ ref('actors') }} a on fa.actor_id = a.actor_id
    group by f.film_id, f.title
)

select 
    fwr.*,
    fwa.actors
from films_with_ratings as fwr
left join films_with_actors as fwa on fwr.film_id = fwa.film_id
