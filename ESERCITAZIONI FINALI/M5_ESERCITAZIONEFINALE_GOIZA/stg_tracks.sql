with source as (
    select * from {{ source('chinook', 'Track') }}
),

renamed as (
    select
        TrackId as track_id,
        Name as track_name,
        AlbumId as album_id,
        MediaTypeId as media_type_id,
        GenreId as genre_id,
        Composer as composer,
        Milliseconds as duration_ms,
        round(Milliseconds / 60000.0, 2) as duration_minutes,
        Bytes as file_size_bytes,
        cast(UnitPrice as numeric(10, 2)) as unit_price
    from source
)

select * from renamed