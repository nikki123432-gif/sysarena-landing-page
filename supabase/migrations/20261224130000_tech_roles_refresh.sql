-- Refresh the Tech Team designations shown on the cards and the compact Tech panel.
-- Safe to run more than once.

update public.cms_content
set data = jsonb_set(
      data,
      '{members}',
      (
        select coalesce(
          jsonb_agg(
            case
              when member->>'name' = 'Pratikhya Sahoo'
                then jsonb_set(member, '{role}', '"Backend Developer"'::jsonb)
              when member->>'name' = 'Subham Choudhury'
                then jsonb_set(member, '{role}', '"UI/UX & Database Manager"'::jsonb)
              when member->>'name' = 'Nikita Maharana'
                then jsonb_set(member, '{role}', '"Frontend & Backend Manager"'::jsonb)
              else member
            end
            order by ord
          ),
          '[]'::jsonb
        )
        from jsonb_array_elements(data->'members') with ordinality as t(member, ord)
      )
    ),
    updated_at = now()
where key = 'team';
