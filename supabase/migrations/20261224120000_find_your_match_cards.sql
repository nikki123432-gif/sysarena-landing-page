-- "Find Your Next Match": four combined category cards with direct event-site redirects,
-- and the Freelance Project Hub copy kept as the canonical Services block.
-- Safe to run more than once.

update public.cms_content
set data = $cms${
  "label": "FREELANCE PROJECT HUB",
  "title": "Your Projects. Our People. Endless Possibilities.",
  "intro": "Whether you need a digital solution or want to work on exciting projects, we're building a space that connects clients with creative developers.",
  "groups": [
    {
      "name": "Events",
      "items": [
        { "icon": "trophy", "title": "Esports & Daily Games", "text": "Competitive tournaments and daily online gaming.", "tag": "", "href": "https://event.sys-arena.co.in/esports" },
        { "icon": "graduation-cap", "title": "Events & Hackathons", "text": "College tech fests, hackathons and student events.", "tag": "", "href": "https://event.sys-arena.co.in/events" },
        { "icon": "presentation", "title": "Workshops & Seminars", "text": "Hands-on learning sessions and technology talks.", "tag": "", "href": "https://event.sys-arena.co.in/events" },
        { "icon": "party-popper", "title": "Event Management", "text": "Planning, decoration, live coverage and hosting.", "tag": "", "href": "https://event.sys-arena.co.in/community" }
      ]
    },
    {
      "name": "Freelance & Digital Solutions",
      "items": [
        { "icon": "graduation-cap", "title": "Final Year Projects", "text": "We help students shape and build their final-year project around their academic requirements and timeline.", "tag": "", "href": "/freelance/final-year-projects" },
        { "icon": "laptop", "title": "Landing Pages", "text": "Beautiful, responsive and conversion-focused landing pages for startups, products, events and personal brands.", "tag": "", "href": "/freelance/landing-pages" },
        { "icon": "monitor-play", "title": "Web Apps", "text": "Interactive web applications, dashboards and custom digital solutions.", "tag": "COMING SOON", "href": "/freelance/web-apps" }
      ]
    }
  ]
}$cms$::jsonb,
    updated_at = now()
where key = 'services';
