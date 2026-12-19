-- Correct the homepage section order and navigation mapping:
--   Home → About Us → Services → Events → … → Why Choose Us (now visible) → Our Team
--   (Brand Ambassadors stay inside the Team section without their own navbar link) → Contact.
-- Navbar links cover the six mapped sections only. Safe to run more than once.

update public.cms_content
set data = jsonb_set(
      data,
      '{sections}',
      (
        select jsonb_agg(
          jsonb_build_object(
            'id', section->>'id',
            'visible', (section->>'id') <> 'intro'
          )
          order by
            case section->>'id'
              when 'hero' then 1
              when 'marquee' then 2
              when 'about' then 3
              when 'intro' then 4
              when 'services' then 5
              when 'events' then 6
              when 'games' then 7
              when 'why' then 8
              when 'partners' then 9
              when 'team' then 10
              when 'faq' then 11
              when 'cta' then 12
              when 'contact' then 13
              else 14
            end,
            ord
        )
        from jsonb_array_elements(data->'sections') with ordinality as t(section, ord)
      )
    ),
    updated_at = now()
where key = 'layout';

update public.cms_content
set data = jsonb_set(
      data,
      '{links}',
      jsonb_build_array(
        jsonb_build_object('href', '#home', 'label', 'Home'),
        jsonb_build_object('href', '#about', 'label', 'About Us'),
        jsonb_build_object('href', '#services', 'label', 'Services'),
        jsonb_build_object('href', '#events', 'label', 'Events'),
        jsonb_build_object('href', '#team', 'label', 'Our Team'),
        jsonb_build_object('href', '#contact', 'label', 'Contact Us')
      )
    ),
    updated_at = now()
where key = 'nav';
