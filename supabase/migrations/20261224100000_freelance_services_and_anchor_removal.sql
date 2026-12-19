update public.cms_content
set data = data || jsonb_build_object(
      'label', 'FREELANCE PROJECT HUB',
      'title', 'Your Projects. Our People. Endless Possibilities.',
      'intro', 'Whether you need a digital solution or want to work on exciting projects, we''re building a space that connects clients with creative developers.',
      'groups',
      coalesce(
        (
          select jsonb_agg(group_data order by ord)
          from jsonb_array_elements(data->'groups') with ordinality as t(group_data, ord)
          where lower(group_data->>'name') not in (
            'digital work',
            'freelance & digital solutions',
            'for clients',
            'for freelancers'
          )
        ),
        '[]'::jsonb
      ) || jsonb_build_array(
        jsonb_build_object(
          'name', 'Freelance & Digital Solutions',
          'items', jsonb_build_array(
            jsonb_build_object('icon', 'graduation-cap', 'title', 'Final Year Projects', 'text', 'We help students shape and build their final-year project around their academic requirements and timeline.', 'tag', '', 'href', '/freelance/final-year-projects'),
            jsonb_build_object('icon', 'laptop', 'title', 'Landing Pages', 'text', 'Beautiful, responsive and conversion-focused landing pages for startups, products, events and personal brands.', 'tag', '', 'href', '/freelance/landing-pages'),
            jsonb_build_object('icon', 'monitor-play', 'title', 'Web Apps', 'text', 'Interactive web applications, dashboards and custom digital solutions.', 'tag', 'COMING SOON', 'href', '/freelance/web-apps')
          )
        )
      )
    ),
    updated_at = now()
where key = 'services';

update public.cms_content
set data = jsonb_set(
      data,
      '{members}',
      (
        select coalesce(jsonb_agg(member order by ord), '[]'::jsonb)
        from jsonb_array_elements(data->'members') with ordinality as t(member, ord)
        where member->>'name' <> 'Jayashree Manna'
      )
    ),
    updated_at = now()
where key = 'team'
  and exists (
    select 1
    from jsonb_array_elements(data->'members') as member
    where member->>'name' = 'Jayashree Manna'
  );
