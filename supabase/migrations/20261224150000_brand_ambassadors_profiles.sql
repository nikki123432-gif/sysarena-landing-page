-- Add the three Brand Ambassador profiles between Tech and Media without altering any other member.
-- Designations and bios remain empty until confirmed. Safe to run more than once.

update public.cms_content
set data = jsonb_set(
      data,
      '{members}',
      (
        select coalesce(jsonb_agg(item order by ord, sub), '[]'::jsonb)
        from (
          select ord, 0 as sub, member as item
          from jsonb_array_elements(data->'members') with ordinality as t(member, ord)
          where not (member->>'name' in ('Alisha Sahoo', 'Disha Palai', 'Sneha Pal'))
          union all
          select
            coalesce(
              (select max(ord) from jsonb_array_elements(data->'members') with ordinality as t(member, ord) where member->>'group' = 'Tech'),
              0
            ) as ord,
            s.sub,
            s.member as item
          from (values
            (1, '{"name":"Alisha Sahoo","role":"","group":"Brand Ambassadors","photo":"/profile-picture/alisha-sahoo.jpg","link":"https://www.instagram.com/alissshhhaa.aa/","bio":"","visible":true}'::jsonb),
            (2, '{"name":"Disha Palai","role":"","group":"Brand Ambassadors","photo":"/profile-picture/disha-palai.jpg","link":"https://www.instagram.com/donnaa.__/","bio":"","visible":true}'::jsonb),
            (3, '{"name":"Sneha Pal","role":"","group":"Brand Ambassadors","photo":"/profile-picture/sneha-pal.jpg","link":"https://www.instagram.com/_.sugar_plumm/","bio":"","visible":true}'::jsonb)
          ) as s(sub, member)
        ) merged
      )
    ),
    updated_at = now()
where key = 'team';
