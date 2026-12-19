-- Align the CMS-managed team, about and intro blocks with the built-in content:
--   * Brand Ambassadors group sits right after Tech, with pending placeholder slots
--     (no fabricated names, roles or photographs until the supplied assets arrive).
--   * Who We Are copy and the Developers / Creators / Anchors cards use the exact copy once.
--   * The About statistics box keeps the published values (16 members, 5 teams, founded 2026).
-- Safe to run more than once.

update public.cms_content
set data = $cms${
  "label": "Our Team",
  "title": "Meet the people behind *SYS-Arena*",
  "intro": "{count} developers, creators, editors and anchors who plan, build, film and host every SYS-Arena event.",
  "groups": [
    { "name": "Founders", "blurb": "Build the platform and lead the organisation", "featured": true, "pendingSlots": 0 },
    { "name": "Tech", "blurb": "Test, fix and build new features", "featured": false, "pendingSlots": 0 },
    { "name": "Brand Ambassadors", "blurb": "", "featured": false, "pendingSlots": 3 },
    { "name": "Media", "blurb": "Photos, videos, reels and promotion", "featured": false, "pendingSlots": 0 },
    { "name": "Editor", "blurb": "Logos, posters and video edits", "featured": false, "pendingSlots": 0 },
    { "name": "Anchors", "blurb": "On stage, on stream and on voice-over", "featured": false, "pendingSlots": 0 }
  ],
  "members": [
    { "name": "Abhijit Dehury", "role": "Founder & CEO", "group": "Founders", "photo": "", "link": "", "visible": true },
    { "name": "Abhijit Sahoo", "role": "Co-founder & COO", "group": "Founders", "photo": "", "link": "", "visible": true },
    { "name": "Abhishek Das", "role": "Co-founder & CFO", "group": "Founders", "photo": "", "link": "", "visible": true },
    { "name": "Pratikhya Sahoo", "role": "Developer", "group": "Tech", "photo": "", "link": "", "bio": "Builds and improves SYS-Arena platform features, supporting reliable interfaces and user experiences.", "visible": true },
    { "name": "Subham Choudhury", "role": "Developer", "group": "Tech", "photo": "/profile-picture/shubham-choudhury.jpeg", "link": "", "bio": "Works on website features and platform development, with a focus on dependable interfaces and practical user experiences.", "visible": true },
    { "name": "Nikita Maharana", "role": "Developer", "group": "Tech", "photo": "/nikita-maharana.jpeg", "link": "", "bio": "Develops and maintains SYS-Arena digital experiences across the web, contributing to feature implementation and platform improvements.", "visible": true },
    { "name": "Shreya Samanta", "role": "QA Tester", "group": "Tech", "photo": "", "link": "", "bio": "Tests platform features and end-to-end flows, reports defects, and helps ensure reliable event and community experiences.", "visible": true },
    { "name": "Dibyakant Pradhan", "role": "QA Tester", "group": "Tech", "photo": "/profile-picture/divyakant-pradhan.jpeg", "link": "", "bio": "Reviews features and end-to-end flows, validates bug fixes, and supports quality checks before releases.", "visible": true },
    { "name": "Shreya Prakash", "role": "Content Creator & Social Media", "group": "Media", "photo": "", "link": "", "visible": true },
    { "name": "Subhaprakash Das", "role": "Content Creator", "group": "Media", "photo": "", "link": "", "visible": true },
    { "name": "Shantanu Das", "role": "Content Creator", "group": "Media", "photo": "", "link": "", "visible": true },
    { "name": "P. Sonali Patra", "role": "Photographer", "group": "Media", "photo": "", "link": "", "visible": true },
    { "name": "Priyanshu Rath", "role": "Designer & Video Editor", "group": "Editor", "photo": "", "link": "", "visible": true },
    { "name": "Kshitiz Kumar", "role": "Anchor & Voice Artist", "group": "Anchors", "photo": "", "link": "", "visible": true },
    { "name": "Priya Mohapatra", "role": "Anchor & Voice Artist", "group": "Anchors", "photo": "", "link": "", "visible": true }
  ]
}$cms$::jsonb,
    updated_at = now()
where key = 'team';

update public.cms_content
set data = $cms${
  "label": "ABOUT SYS-ARENA",
  "title": "Where *Technology Meets Competitive Gaming*",
  "body": "SYS-Arena is a gaming and technology organisation from Odisha, bringing together developers, creators, anchors, students and gamers. We organise esports tournaments, daily online games, hackathons, tech fests, workshops, seminars and webinars, giving students one place to play, build and learn.",
  "pillars": [
    { "icon": "code", "title": "Developers", "text": "Build the event site, websites and apps." },
    { "icon": "clapperboard", "title": "Creators", "text": "Shoot, edit and post photos, videos and reels." },
    { "icon": "mic", "title": "Anchors", "text": "Host the stage, the stream and the voice-overs." }
  ],
  "imageAlt": "SYS-Arena logo: where technology meets competitive gaming, since 2026",
  "founded": "2026",
  "statMembers": 16,
  "statTeams": 5
}$cms$::jsonb,
    updated_at = now()
where key = 'about';

update public.cms_content
set data = $cms${
  "label": "ABOUT SYS-ARENA",
  "title": "Where *Technology Meets Competitive Gaming*",
  "intro": "SYS-Arena is a gaming and technology organisation from Odisha, bringing together developers, creators, anchors, students and gamers. We organise esports tournaments, daily online games, hackathons, tech fests, workshops, seminars and webinars, giving students one place to play, build and learn.",
  "points": [
    { "icon": "eye", "title": "Our Vision", "text": "To build Odisha's home for student gaming and technology, where a tournament, a hackathon and a workshop all live in the same arena." },
    { "icon": "target", "title": "Our Purpose", "text": "To bring together students who love gaming, technology, innovation and creativity, and give them well-organised events to compete, create and grow." },
    { "icon": "users", "title": "Community & Collaboration", "text": "Meet other players and builders, form squads and teams, share ideas, develop new skills and participate in events that excite you." },
    { "icon": "trophy", "title": "Esports Tournaments", "text": "Online and on-ground competitions with brackets, rules, teams and results." },
    { "icon": "gamepad", "title": "Online Gaming", "text": "Play COD Mobile, BGMI, Free Fire and Valorant." },
    { "icon": "code", "title": "Hackathons", "text": "Collaborate, compete and build solutions with other students." },
    { "icon": "graduation-cap", "title": "Technology Fests", "text": "Campus technology festivals designed for student communities." },
    { "icon": "wrench", "title": "Workshops", "text": "Hands-on learning in technology, gaming and creative skills." },
    { "icon": "presentation", "title": "Seminars & Webinars", "text": "Talks and online sessions to share knowledge and ideas." },
    { "icon": "wifi", "title": "Online & On-Ground", "text": "Participate in events online or at campus venues." }
  ],
  "cta": { "label": "See Upcoming Events", "href": "https://event.sys-arena.co.in/" }
}$cms$::jsonb,
    updated_at = now()
where key = 'intro';
