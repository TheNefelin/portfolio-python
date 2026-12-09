-- ============================================================
-- Seed regenerado desde BDPorfolio.xlsx (reflejo de producción)
-- ============================================================

BEGIN;

-- Project statuses (ciclo de vida; is_enabled es otra cosa)
INSERT INTO pf_project_status (id_project_status, name, description) VALUES
  (1, 'Development', 'In development'),
  (2, 'Production', 'In production'),
  (3, 'Redesign', 'In redesign'),
  (4, 'Archived', 'Archived')
ON CONFLICT (name) DO NOTHING;

-- Languages
INSERT INTO pf_languages (name, img_url, is_enabled) VALUES
  (E'C#', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775410722/language/nr8vdnjridkymdt61kgh.webp', TRUE),
  (E'CSS3', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775410869/language/efa0g6dd8rvb3qhzp49z.webp', TRUE),
  (E'HTML5', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775410885/language/vihxjjp82otesd36lfai.webp', TRUE),
  (E'Java', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775410898/language/qct8fbtc4ntqck0gdulx.webp', TRUE),
  (E'JavaScript', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775410950/language/laovezt7xoxgzafc1krc.webp', TRUE),
  (E'TypeScript', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775410965/language/ojrfirqqlvp225yunbyg.webp', TRUE),
  (E'Visual Basic', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775410979/language/inygef09q4de372nbng0.webp', TRUE),
  (E'Python', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781718673/language/c3ayzfn5ad6pvpnshn9h.webp', TRUE)
ON CONFLICT (name) DO NOTHING;

-- Technologies
INSERT INTO pf_technologies (name, img_url, is_enabled) VALUES
  (E'Angular', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411010/technology/gzwq8wesqa6briy6xtbm.webp', TRUE),
  (E'Bootstrap', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411025/technology/skj0ta8jkt886nt0np8q.webp', TRUE),
  (E'.NET', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411053/technology/wyngbcme2adf5ghd2nra.webp', TRUE),
  (E'Git', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411068/technology/rxuzuqcodtx78liajzpu.webp', TRUE),
  (E'GitHub', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411082/technology/ryy6f1jdrriqwloczvde.webp', TRUE),
  (E'SQL Server', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411104/technology/pcqc6q9xctncxywqagza.webp', TRUE),
  (E'MySQL', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411118/technology/f6sushzc9qskjjlacbbd.webp', TRUE),
  (E'NextJS', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411135/technology/pxwdu3fwegqs7l7fkxcq.webp', TRUE),
  (E'NodeJS', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411153/technology/lvf9s5pd1ifsfr0dw23i.webp', TRUE),
  (E'PostgreSQL', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411175/technology/duroyqtlr35vdop7whpp.webp', TRUE),
  (E'React', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411227/technology/hbqnbm1gywh1l53givwa.webp', TRUE),
  (E'TailwindCSS', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411250/technology/htebevsyvtvjgdt2wfg5.webp', TRUE),
  (E'Unity', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411265/technology/axo4xgc18eaga08b7qmw.webp', TRUE),
  (E'Visual Studio', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411279/technology/qxgrwvzrxhiufepgppl6.webp', TRUE),
  (E'VSCode', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411293/technology/wgaf48s5ie2hbvhlxphd.webp', TRUE),
  (E'VueJS', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411311/technology/g80skjveoixlkcmmuovr.webp', TRUE),
  (E'AstroJS', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1775411324/technology/yqgbpo0vs7abn0dbdscg.webp', TRUE),
  (E'FastAPI', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781718926/technology/cveysioo7pe6hjpl7kkw.webp', TRUE),
  (E'DaisyUI', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781719264/technology/rc22nnoa0s2ktj1nd5ld.webp', TRUE)
ON CONFLICT (name) DO NOTHING;

-- Projects
INSERT INTO pf_projects (name, description, img_url, repo_url, app_url, is_enabled, sort, year, role, duration, project_status_id) VALUES
  (E'Transbank POS Integration', E'VB.NET module that integrates a physical Transbank POS terminal into a cafeteria system over a serial COM port.\n\nProblem: the point-of-sale had to charge cards, print vouchers, cancel sales and close the terminal, but the POS exposes a low-level serial protocol instead of an SDK for the legacy desktop system.\n\nSolution:\n- Builds the protocol frames (STX + command + payload + ETX + XOR LRC) and parses the pipe-separated responses.\n- Covers polling, new sale, last sale, cancellation, closure, totals, key loading and voucher printing.\n- Maps POS response codes to user-facing messages.\n- Known limits: synchronous blocking loops, no automated tests and hardcoded protocol constants: a redesign is pending.\n\nStack:\n- Language: VB.NET (legacy WinForms-era desktop)\n- Hardware: Transbank POS over serial port (115200 baud)', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781630970/project/ii9arpgiiyck0zzgdblj.webp', E'https://github.com/TheNefelin/Transbank_POS_v1', NULL, TRUE, 1, NULL, NULL, NULL, 3),
  (E'Arduino DHT Temperature Monitoring by Network', E'Temperature and humidity monitoring for a server room, with an Arduino sensor node and a VB.NET desktop app.\n\nProblem: the server room cooling stopped at night and the servers shut down or rebooted from overheating; there was no record of when the air conditioners stopped cooling, so the failures could not be investigated by hour.\n\nSolution:\n- Arduino Nano + DHT11 + ENC28J60 Ethernet shield exposing the readings over HTTP (C/F and humidity).\n- VB.NET WinForms app that reads the node over TCP (client/server mode, multiple clients) or a serial port.\n- Configurable min/max temperature thresholds to flag out-of-range readings.\n- Console view of the traffic for diagnosis.\n\nStack:\n- Firmware: Arduino (C++), DHT11 sensor library, UIPEthernet\n- Desktop: VB.NET, WinForms (TCP sockets + SerialPort)', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781632839/project/yvhyxoa2p53m6x8apnev.webp', E'https://github.com/TheNefelin/DHT', NULL, TRUE, 2, NULL, NULL, NULL, 2),
  (E'El Cubo v2.0 (Unity)', NULL, E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781630654/project/qflqe0ms4gzyaqycmvup.webp', NULL, NULL, TRUE, 3, NULL, NULL, NULL, 4),
  (E'Guides for Games (NextJS)', NULL, E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781630298/project/wvffkwuvmi9xbqg0eqjh.webp', E'https://github.com/TheNefelin/game-guides-nextjs', NULL, TRUE, 4, NULL, NULL, NULL, 2),
  (E'Bier Heart Page (VueJS)', E'Client site for Bier Heart: home, history, media and store, built with Vue 3.\n\nProblem: the brand needed a web presence to show its events calendar, history, photos and videos, and to sell merchandise without depending on social networks.\n\nSolution:\n- Single-page app with routes for home, history, media and store.\n- Content driven by JSON data (events, gallery, history, store, YouTube).\n- Custom visual identity with its own fonts, banner and social links.\n\nStack:\n- Frontend: Vue 3, Vite, TypeScript, vue-router\n- Styles: Tailwind 3, DaisyUI 4', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781630362/project/jdnmojtuztwovegux8r2.webp', E'https://github.com/TheNefelin/BierHeart_Vue', E'https://www.bierheart.cl', TRUE, 6, NULL, NULL, NULL, 3),
  (E'CéspedPro Chile (Astro)', E'Corporate site for CéspedPro Chile, a grass and landscaping company.\n\nProblem: the company needed a fast, SEO-friendly online presence with its services, a gallery and a contact channel for quotes, without maintaining a backend.\n\nSolution:\n- Server-rendered pages: home, services, gallery, about and contact.\n- Contact and quote forms sent by email from a serverless endpoint with Resend.\n- Deployed on Vercel.\n\nStack:\n- Frontend: Astro 5 (SSR), Tailwind 4, DaisyUI 5\n- Email: Resend\n- Deploy: Vercel', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781630113/project/tdjqz0pbld4ykqqv7htp.webp', E'https://github.com/TheNefelin/cespedprochile-astro', E'https://www.cespedprochile.cl', TRUE, 7, NULL, NULL, NULL, 3),
  (E'WebP Converter (.NET)', E'Image to WebP converter: an ASP.NET Core MVC utility with .NET Aspire orchestration.\n\nProblem: converting and resizing images to WebP by hand is slow and error-prone, and not every file that claims to be an image really is one.\n\nSolution:\n- Upload validation by real content (JPEG/PNG magic bytes), not by extension.\n- Conversion to WebP with configurable quality using SkiaSharp.\n- Optional resize and center crop that preserve the aspect ratio, reporting the resulting dimensions and ratio.\n\nStack:\n- Web: ASP.NET Core MVC\n- Images: SkiaSharp\n- Orchestration: .NET Aspire', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781633241/project/daczw3xvvplxqzjptq1v.webp', E'https://github.com/TheNefelin/WebPConverter_.NETCore', NULL, TRUE, 5, NULL, NULL, NULL, 4),
  (E'Password Manager (.NET Android)', E'Cross-platform secrets vault for Android, iOS, macOS and Windows, built with .NET MAUI.\n\nProblem: most password managers decrypt on the server, so a breach exposes every secret.\n\nSolution:\n- Secrets are encrypted and decrypted only on the device, with a master key the server never stores.\n- Register/login, biometric unlock and a password generator.\n- Search, export and manage secrets, with local session timeout.\n- User guide rendered from Markdown inside the app.\n\nStack:\n- Client: .NET MAUI 10, MVVM (CommunityToolkit.Mvvm)\n- Crypto: AES-256-CBC with a client-derived master key\n- Secure storage: device SecureStorage for the cached login\n- Tests: xUnit v3 (64 tests)', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781631621/project/k5skudxso73kh4mg3g1h.webp', E'https://github.com/TheNefelin/PasswordManager_.NET10', NULL, TRUE, 11, 2025, E'Full-stack developer', E'~3-4 months', 2),
  (E'Biblioteca Wallmapu (Angular)', E'Library management frontend: catalog, loans, reservations and in-app notifications.\n\nProblem: inventory and loans were tracked by hand, with no online catalog and no budget for commercial solutions.\n\nSolution:\n- Catalog search with accent-insensitive matching.\n- Loan and reservation flow with two-step verification.\n- Real-time notifications over WebSocket.\n- Google login.\n\nStack:\n- Frontend: Angular 21 (Signals, Standalone, rxResource), TailwindCSS, DaisyUI\n- Auth: Google OAuth', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781630179/project/xbkdbizilylywe5ehn40.webp', E'https://github.com/TheNefelin/biblioteca-wallmapu-angular', E'https://biblioteca-wallmapu-angular.vercel.app', TRUE, 13, 2026, E'Full-stack developer', E'~5 months', 2),
  (E'Portafolio (Angular)', E'Portfolio platform: public site and admin dashboard for projects, stack and links.\n\nProblem: presenting my work without depending on static templates or third-party platforms, with content editable without redeploy and a site that is fast and SEO-friendly.\n\nSolution:\n- Public site with Angular SSR and a prerendered home page.\n- Admin dashboard with CRUD for projects, languages, technologies, links and URL groups.\n- Session handled by a BFF with HttpOnly cookies, CSRF protection and rate limiting.\n- REST API in FastAPI with PostgreSQL, JWT rotation and image uploads to Cloudinary.\n\nStack:\n- Frontend: Angular 22 (SSR), TailwindCSS, DaisyUI\n- Backend: Python 3.12, FastAPI, SQLAlchemy 2 async\n- Database: PostgreSQL\n- Auth: JWT with refresh rotation, Google/GitHub OAuth, HttpOnly cookies via BFF\n- Images: Cloudinary', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781629778/project/e05ymaji6ekbvfglxqfd.webp', E'https://github.com/TheNefelin/portfolio-astro', E'https://www.francisco-dev.cl', TRUE, 9, 2026, E'Full-stack developer', E'~1 month + continuous improvement', 2),
  (E'Transportes Drakkar (Angular)', E'Corporate landing and price estimator for a freight, moving and debris-removal company.\n\nProblem: a small transport business needs a public site that also captures leads and gives visitors an estimated quote, without exposing email credentials to the browser.\n\nSolution:\n- Angular landing with hero, services and contact form.\n- Quote calculator with a frontend estimate, preview and client/server validation before sending.\n- Express BFF that relays contact and quote emails through Zoho Mail (OAuth 2.0 refresh token), keeping secrets server-side.\n- Visitor confirmation email with a reference code and a QR back to the site.\n- SSR with prerendered pages, a proxy restricted to /health and a Vercel WAF on the email endpoints.\n\nStack:\n- Frontend: Angular 22 (signals, SSR), Tailwind 4, DaisyUI 5\n- Server: Express (BFF inside the Angular SSR server)\n- Email: Zoho Mail API (OAuth 2.0)\n- Deploy: Vercel (SSR + WAF)\n- Tests: Vitest', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1794419767/project/mniomv7ajhtzqnzvfmzr.webp', E'https://github.com/TheNefelin/drakkar-angular', E'https://transportesdrakkar.cl', TRUE, 18, NULL, NULL, NULL, 2),
  (E'Navaja Suiza (.NET Android)', E'Digital Swiss army knife: a .NET MAUI app that packs everyday tools into one place.\n\nProblem: small utilities (flashlight, tuner, metronome, compass, notes, document reader) usually mean a dozen separate apps, each with its own ads, permissions and inconsistent UX.\n\nSolution:\n- Toolbox of independent tools sharing navigation, theme and localization (es/en/sv).\n- Musical tools: tuner with reference notes for guitar, bass, ukulele, violin and charango, plus a metronome and a lap stopwatch.\n- Offline-first: notes, task lists and reminders in local SQLite; no backend and no account.\n- Document reader (PDF, Office, CSV), a hand-drawn board exportable as an image and on-demand compass position.\n- Core class library with every ViewModel and service testable without MAUI dependencies.\n\nStack:\n- UI: .NET MAUI 10 (Android, iOS, macOS, Windows), CommunityToolkit.Mvvm\n- Local data: SQLite (sqlite-net-pcl)\n- Documents: Syncfusion PDF viewer + DocIO/XlsIO, Markdig\n- Graphics: SkiaSharp\n- Tests: xUnit v3 + Moq (378 tests)\n- CI: GitHub Actions', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781632294/project/xowohirc0dm9kiuzsw0h.webp', E'https://github.com/TheNefelin/NavajaSuiza_.NET10', E'https://play.google.com/store/apps/details?id=com.nefelin.navajasuiza', TRUE, 17, NULL, NULL, NULL, 2),
  (E'Biblioteca Wallmapu (Python)', E'API for the Wallmapu digital library: catalog, loans, reservations and real-time notifications.\n\nProblem: manual inventory and loan tracking, no catalog accessible from outside the library, and no budget for commercial software.\n\nSolution:\n- REST API for books, editions, users, loans and reservations.\n- Accent-insensitive search with PostgreSQL unaccent.\n- WebSocket notifications with a custom connection manager.\n- Google OAuth and JWT.\n\nStack:\n- Backend: Python 3.12, FastAPI\n- ORM: SQLAlchemy\n- Database: PostgreSQL with unaccent\n- WebSocket: websockets + ConnectionManager\n- Images: Cloudinary\n- Email: Resend\n- Auth: JWT (python-jose), Google OAuth', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1796074590/project/s3wtqrtl5otjh2s5izjw.webp', E'https://github.com/TheNefelin/biblioteca-wallmapu-python', E'https://biblioteca-wallmapu-python.vercel.app/docs', TRUE, 14, 2026, E'Full-stack developer', E'~5 months', 2),
  (E'Password Manager (.NET WebApi)', E'API for the encrypted secrets vault, built with ASP.NET Core 10 and Clean Architecture.\n\nProblem: storing per-user encrypted secrets and issuing sessions without ever holding plaintext or the keys to decrypt them.\n\nSolution:\n- Clean Architecture: Domain, Application, Infrastructure and API layers.\n- Double authentication: API key header plus JWT Bearer; the session token travels in a header and is stored only as SHA-256.\n- PBKDF2 password hashing (600k iterations), per-IP lockout and rate limiting.\n- RFC 9457 ProblemDetails for every error, with Swagger documentation.\n- Dapper over SQL Server with explicit, parameterized SQL.\n\nStack:\n- Backend: ASP.NET Core 10, Clean Architecture\n- Data: Dapper, SQL Server\n- Security: PBKDF2, JWT, API key with constant-time comparison, per-IP lockout\n- Tests: xUnit v3 + WebApplicationFactory (96 tests)\n- Deploy: freeasphosting.net API + remote SQL Server', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1796074455/project/fimxtxiglpocguxxo0a3.webp', E'https://github.com/TheNefelin/Projects_.NET9', E'https://dragonra.bsite.net/index.html', TRUE, 12, 2026, E'Full-stack developer', E'~3 weeks', 2),
  (E'Portafolio (python)', E'REST API that powers the portfolio site and its admin dashboard.\n\nProblem: centralizing projects, languages, technologies and links behind one authenticated API, with session cookies handled by the BFF and no secrets in the browser bundle.\n\nSolution:\n- REST API with full CRUD for the portfolio catalogs.\n- JWT auth with rotating refresh tokens and reuse detection.\n- Google and GitHub OAuth.\n- Image uploads to Cloudinary.\n- Rate limiting and RFC 9457 error responses.\n\nStack:\n- Backend: Python 3.12, FastAPI\n- ORM: SQLAlchemy 2.0 async\n- Database: PostgreSQL\n- Auth: JWT with refresh rotation, Google/GitHub OAuth, API key for the BFF\n- Images: Cloudinary\n- Infra: Vercel, Neon', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1796075008/project/miezre2gehhl1goczfks.webp', E'https://github.com/TheNefelin/portfolio-python', E'https://portfolio-python-orcin.vercel.app/docs', TRUE, 10, 2026, E'Full-stack developer', E'~1 month + continuous improvement', 2),
  (E'Trueke (.NET Android)', E'Barter app prototype: a mobile client and an API to publish items and exchange them.\n\nProblem: swapping goods or services between people lacks a shared catalog and a clear flow to publish, find and agree on a trade.\n\nSolution:\n- MAUI client with login, menu, explorer, barter, favorites, notifications and profile.\n- ASP.NET Core Web API with layered class libraries (client, models, server).\n- SQL Server database.\n- Status: incomplete prototype, pending redesign as Trueke.\n\nStack:\n- Mobile: .NET MAUI\n- API: ASP.NET Core Web API\n- Data: SQL Server', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1781632070/project/xsrvdublh4z9nxviths6.webp', E'https://github.com/TheNefelin/Kambio_.NetCore', NULL, TRUE, 8, NULL, NULL, NULL, 1),
  (E'Game Guides (python)', E'API of a full-stack platform for video game guides.\n\nProblem: guides are scattered and unstructured, with no shared progress tracking.\n\nSolution:\n- REST API for guides, users and progress.\n- Google OAuth and JWT with refresh token rotation.\n- Transactional email through Brevo.\n- Image management with Cloudinary.\n\nStack:\n- Backend: Python 3.12, FastAPI\n- ORM: SQLAlchemy 2.0\n- Database: PostgreSQL 16\n- Auth: Google OAuth, JWT with refresh rotation\n- Images: Cloudinary\n- Email: Brevo\n- Infra: Vercel, Neon', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1786989857/project/n4awikkjbkwdsdy59dcq.webp', E'https://github.com/TheNefelin/game_guides_python', E'https://game-guides-python.vercel.app/docs', TRUE, 16, 2026, E'Full-stack developer', E'~5 months', 2),
  (E'Game Guides (Astro)', E'Game guides platform frontend: browse structured guides and track your progress.\n\nProblem: game guides are scattered across forums, wikis and blogs with inconsistent formats, and there is no way to resume progress across devices.\n\nSolution:\n- Structured guide pages with a progress timeline.\n- Social login with Google.\n- Responsive UI with a game-oriented visual identity.\n\nStack:\n- Frontend: Astro 7 (SSR), Tailwind 4, DaisyUI 5\n- Auth: Google OAuth\n- Infra: Vercel', E'https://res.cloudinary.com/dsvkbe0mc/image/upload/v1786989000/project/v05wxyqlpdrov1mnyxxk.webp', E'https://github.com/TheNefelin/game_guides_astro', E'https://game-guides-astro.vercel.app', TRUE, 15, 2026, E'Full-stack developer', E'~5 months', 2)
ON CONFLICT (name) DO NOTHING;

-- Project - Language
INSERT INTO pf_pro_lang (id_project, id_language)
SELECT p.id_project, l.id_language
FROM pf_projects p CROSS JOIN pf_languages l
WHERE (p.name, l.name) IN (
  (E'Arduino DHT Temperature Monitoring by Network', E'Visual Basic'),
  (E'Biblioteca Wallmapu (Angular)', E'CSS3'),
  (E'Biblioteca Wallmapu (Angular)', E'HTML5'),
  (E'Biblioteca Wallmapu (Angular)', E'TypeScript'),
  (E'Biblioteca Wallmapu (Python)', E'Python'),
  (E'Bier Heart Page (VueJS)', E'CSS3'),
  (E'Bier Heart Page (VueJS)', E'HTML5'),
  (E'Bier Heart Page (VueJS)', E'JavaScript'),
  (E'CéspedPro Chile (Astro)', E'CSS3'),
  (E'CéspedPro Chile (Astro)', E'HTML5'),
  (E'CéspedPro Chile (Astro)', E'TypeScript'),
  (E'El Cubo v2.0 (Unity)', E'C#'),
  (E'Game Guides (Astro)', E'CSS3'),
  (E'Game Guides (Astro)', E'HTML5'),
  (E'Game Guides (Astro)', E'TypeScript'),
  (E'Game Guides (python)', E'Python'),
  (E'Guides for Games (NextJS)', E'CSS3'),
  (E'Guides for Games (NextJS)', E'HTML5'),
  (E'Guides for Games (NextJS)', E'TypeScript'),
  (E'Navaja Suiza (.NET Android)', E'C#'),
  (E'Password Manager (.NET Android)', E'C#'),
  (E'Password Manager (.NET WebApi)', E'C#'),
  (E'Portafolio (Angular)', E'CSS3'),
  (E'Portafolio (Angular)', E'HTML5'),
  (E'Portafolio (Angular)', E'TypeScript'),
  (E'Portafolio (python)', E'Python'),
  (E'Transbank POS Integration', E'Visual Basic'),
  (E'Transportes Drakkar (Angular)', E'CSS3'),
  (E'Transportes Drakkar (Angular)', E'HTML5'),
  (E'Transportes Drakkar (Angular)', E'TypeScript'),
  (E'Trueke (.NET Android)', E'C#'),
  (E'WebP Converter (.NET)', E'C#')
)
ON CONFLICT (id_project, id_language) DO NOTHING;

-- Project - Technology
INSERT INTO pf_pro_tech (id_project, id_technology)
SELECT p.id_project, t.id_technology
FROM pf_projects p CROSS JOIN pf_technologies t
WHERE (p.name, t.name) IN (
  (E'Arduino DHT Temperature Monitoring by Network', E'.NET'),
  (E'Arduino DHT Temperature Monitoring by Network', E'Visual Studio'),
  (E'Biblioteca Wallmapu (Angular)', E'Angular'),
  (E'Biblioteca Wallmapu (Angular)', E'DaisyUI'),
  (E'Biblioteca Wallmapu (Angular)', E'TailwindCSS'),
  (E'Biblioteca Wallmapu (Python)', E'FastAPI'),
  (E'Biblioteca Wallmapu (Python)', E'PostgreSQL'),
  (E'Bier Heart Page (VueJS)', E'DaisyUI'),
  (E'Bier Heart Page (VueJS)', E'TailwindCSS'),
  (E'Bier Heart Page (VueJS)', E'VueJS'),
  (E'CéspedPro Chile (Astro)', E'AstroJS'),
  (E'CéspedPro Chile (Astro)', E'DaisyUI'),
  (E'CéspedPro Chile (Astro)', E'TailwindCSS'),
  (E'El Cubo v2.0 (Unity)', E'Unity'),
  (E'El Cubo v2.0 (Unity)', E'Visual Studio'),
  (E'Game Guides (Astro)', E'AstroJS'),
  (E'Game Guides (Astro)', E'DaisyUI'),
  (E'Game Guides (Astro)', E'TailwindCSS'),
  (E'Game Guides (python)', E'FastAPI'),
  (E'Game Guides (python)', E'PostgreSQL'),
  (E'Guides for Games (NextJS)', E'DaisyUI'),
  (E'Guides for Games (NextJS)', E'NextJS'),
  (E'Guides for Games (NextJS)', E'TailwindCSS'),
  (E'Navaja Suiza (.NET Android)', E'.NET'),
  (E'Navaja Suiza (.NET Android)', E'Visual Studio'),
  (E'Password Manager (.NET Android)', E'.NET'),
  (E'Password Manager (.NET Android)', E'Visual Studio'),
  (E'Password Manager (.NET WebApi)', E'.NET'),
  (E'Password Manager (.NET WebApi)', E'SQL Server'),
  (E'Password Manager (.NET WebApi)', E'Visual Studio'),
  (E'Portafolio (Angular)', E'Angular'),
  (E'Portafolio (Angular)', E'DaisyUI'),
  (E'Portafolio (Angular)', E'TailwindCSS'),
  (E'Portafolio (python)', E'FastAPI'),
  (E'Portafolio (python)', E'PostgreSQL'),
  (E'Transbank POS Integration', E'.NET'),
  (E'Transbank POS Integration', E'Visual Studio'),
  (E'Transportes Drakkar (Angular)', E'Angular'),
  (E'Transportes Drakkar (Angular)', E'DaisyUI'),
  (E'Transportes Drakkar (Angular)', E'TailwindCSS'),
  (E'Trueke (.NET Android)', E'.NET'),
  (E'Trueke (.NET Android)', E'SQL Server'),
  (E'Trueke (.NET Android)', E'Visual Studio'),
  (E'WebP Converter (.NET)', E'.NET'),
  (E'WebP Converter (.NET)', E'Bootstrap'),
  (E'WebP Converter (.NET)', E'Visual Studio')
)
ON CONFLICT (id_project, id_technology) DO NOTHING;

-- Project - Related (pares normalizados; la API consulta ambas direcciones)
INSERT INTO pf_pro_related (id_project, id_related)
SELECT LEAST(a.id_project, b.id_project), GREATEST(a.id_project, b.id_project)
FROM pf_projects a CROSS JOIN pf_projects b
WHERE (a.name, b.name) IN (
  (E'Portafolio (Angular)', E'Portafolio (python)'),
  (E'Game Guides (Astro)', E'Game Guides (python)'),
  (E'Biblioteca Wallmapu (Angular)', E'Biblioteca Wallmapu (Python)'),
  (E'Password Manager (.NET Android)', E'Password Manager (.NET WebApi)')
)
ON CONFLICT DO NOTHING;

-- URL groups
INSERT INTO pf_urlgrp (name, is_enabled) VALUES
  (E'Development Platforms', TRUE),
  (E'Frontend', TRUE),
  (E'Backend', TRUE),
  (E'AI / LLM Tools', TRUE),
  (E'Learning & Documentation', TRUE),
  (E'Infrastructure / Hosting', TRUE),
  (E'Design & Assets', TRUE),
  (E'Productivity & Collaboration', TRUE),
  (E'Personal Links', TRUE),
  (E'VPNs', TRUE)
ON CONFLICT (name) DO NOTHING;

-- URLs
INSERT INTO pf_url (name, link, is_enabled, id_urlgrp) VALUES
  (E'GitHub', E'https://github.com/TheNefelin', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'.NET', E'https://dotnet.microsoft.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'Visual Studio Community', E'https://visualstudio.microsoft.com/downloads/', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'NextAuth', E'https://next-auth.js.org', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'PlayCode', E'https://playcode.io', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'CodePen', E'https://codepen.io', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'DbDiagram', E'https://dbdiagram.io/home', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'Draw.io', E'https://app.diagrams.net', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'Excalidraw', E'https://excalidraw.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'MapBox', E'https://www.mapbox.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'PublicAPI', E'https://publicapi.dev', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Development Platforms')),
  (E'Songsterr', E'https://www.songsterr.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Personal Links')),
  (E'VueJS', E'https://vuejs.org', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'VueUse', E'https://vueuse.org', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'NextJS', E'https://nextjs.org', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'Tailwind CSS', E'https://tailwindcss.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'DaisyUI', E'https://daisyui.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'Flowbite', E'https://flowbite.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'MUI', E'https://mui.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'NextUI', E'https://nextui.org', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'Heroicons', E'https://heroicons.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'Tremor', E'https://www.tremor.so', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'ApexCharts', E'https://apexcharts.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'SwiperJS', E'https://swiperjs.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'FastAPI', E'https://fastapi.tiangolo.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Backend')),
  (E'Strapi', E'https://strapi.io', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Backend')),
  (E'Java JDK', E'https://www.oracle.com/cl/java/technologies/downloads', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Backend')),
  (E'ChatGPT', E'https://chat.openai.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'Claude', E'https://claude.ai', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'Google Gemini', E'https://gemini.google.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'Leonardo AI', E'https://leonardo.ai', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'ElevenLabs', E'https://elevenlabs.io', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'Adobe Podcast', E'https://podcast.adobe.com/enhance', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'AgentGPT', E'https://agentgpt.reworkd.ai', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'Manus', E'https://manus.im/', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'Stitch', E'https://stitch.withgoogle.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'AI Studio', E'https://aistudio.google.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'OpenRouter', E'https://openrouter.ai/', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'DevDocs', E'https://devdocs.io', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Learning & Documentation')),
  (E'Web.dev', E'https://web.dev', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Learning & Documentation')),
  (E'W3Schools', E'https://www.w3schools.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Learning & Documentation')),
  (E'Scrimba', E'https://scrimba.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Learning & Documentation')),
  (E'CodeDex', E'https://www.codedex.io', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Learning & Documentation')),
  (E'CodelyTV', E'https://www.youtube.com/@CodelyTV', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Learning & Documentation')),
  (E'VS Dev Essentials', E'https://visualstudio.microsoft.com/dev-essentials/', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Learning & Documentation')),
  (E'Uiverse', E'https://uiverse.io/all', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'Animate.css', E'https://animate.style', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'Vercel', E'https://vercel.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'Netlify', E'https://www.netlify.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'Cloudflare', E'https://www.cloudflare.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'DigitalOcean', E'https://www.digitalocean.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'Railway', E'https://railway.app', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'Fly.io', E'https://fly.io', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'Free ASP hosting', E'https://freeasphosting.net', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'Figma', E'https://www.figma.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Design & Assets')),
  (E'Canva', E'https://www.canva.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Design & Assets')),
  (E'Unsplash', E'https://unsplash.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Design & Assets')),
  (E'Freepik', E'https://www.freepik.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Design & Assets')),
  (E'Pixabay', E'https://pixabay.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Design & Assets')),
  (E'Iconify', E'https://iconify.design', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Design & Assets')),
  (E'SVGRepo', E'https://www.svgrepo.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Design & Assets')),
  (E'Notion', E'https://www.notion.so', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Productivity & Collaboration')),
  (E'Trello', E'https://trello.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Productivity & Collaboration')),
  (E'Jira', E'https://www.atlassian.com/software/jira', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Productivity & Collaboration')),
  (E'ClickUp', E'https://clickup.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Productivity & Collaboration')),
  (E'Asana', E'https://asana.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Productivity & Collaboration')),
  (E'AnimeFLV', E'https://www3.animeflv.net', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Personal Links')),
  (E'GetOnbrd', E'https://www.getonbrd.com/misempleos', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Personal Links')),
  (E'ChileBT', E'https://chilebt.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Personal Links')),
  (E'Proton VPN', E'https://protonvpn.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'VPNs')),
  (E'Mullvad VPN', E'https://mullvad.net/es', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'VPNs')),
  (E'Futbol Libre', E'https://futbollibre.mx', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Personal Links')),
  (E'YarrList', E'https://yarrlist.net', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Personal Links')),
  (E'Mixboard', E'https://mixboard.google.com/projects', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'Pixilart', E'https://www.pixilart.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Design & Assets')),
  (E'Softicons', E'https://www.softicons.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Design & Assets')),
  (E'Tailwind Animations', E'https://tailwind-animations.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Frontend')),
  (E'Linode', E'https://www.linode.com/', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'Azure DevOps', E'https://azure.microsoft.com/en-us/products/devops', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'Oracle Cloud', E'https://www.oracle.com/cloud/free', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'AWS', E'https://www.awsacademy.com/vforcesite/LMS_Login', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'UpWork', E'https://www.upwork.com/', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Personal Links')),
  (E'BlackBox AI', E'https://www.blackbox.ai', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'Pixler', E'https://pixler.dev', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'AI / LLM Tools')),
  (E'Cloudinary', E'https://cloudinary.com/', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'WeLib', E'https://welib.org/', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Personal Links')),
  (E'Free For Students', E'https://freeforstudents.org/row', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Learning & Documentation')),
  (E'Zoho Mail', E'https://www.zoho.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Infrastructure / Hosting')),
  (E'Brevo', E'https://www.brevo.com', TRUE, (SELECT id_urlgrp FROM pf_urlgrp WHERE name = E'Backend'))
ON CONFLICT (name) DO NOTHING;

-- Sequences
SELECT setval('pf_projects_id_project_seq', (SELECT COALESCE(MAX(id_project), 0) FROM pf_projects));
SELECT setval('pf_project_status_id_project_status_seq', (SELECT COALESCE(MAX(id_project_status), 0) FROM pf_project_status));
SELECT setval('pf_languages_id_language_seq', (SELECT COALESCE(MAX(id_language), 0) FROM pf_languages));
SELECT setval('pf_technologies_id_technology_seq', (SELECT COALESCE(MAX(id_technology), 0) FROM pf_technologies));
SELECT setval('pf_urlgrp_id_urlgrp_seq', (SELECT COALESCE(MAX(id_urlgrp), 0) FROM pf_urlgrp));
SELECT setval('pf_url_id_url_seq', (SELECT COALESCE(MAX(id_url), 0) FROM pf_url));

COMMIT;
