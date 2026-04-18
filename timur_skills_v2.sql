-- ============================================
-- TIMUR GULYI — COMPLETE SKILLS + COURSEWORK DB
-- For n8n job-matching automation
-- Version 2: Added CSULA coursework and math
-- ============================================

-- Clean slate
DROP TABLE IF EXISTS my_coursework CASCADE;
DROP TABLE IF EXISTS my_skills CASCADE;

-- ============================================
-- SKILLS TABLE (same as before)
-- ============================================
CREATE TABLE my_skills (
  id SERIAL PRIMARY KEY,
  skill_name TEXT NOT NULL,
  category TEXT NOT NULL,
  proficiency INT CHECK (proficiency BETWEEN 1 AND 10),
  evidence TEXT,
  years_exp DECIMAL(3,1),
  keywords TEXT[],
  is_featured BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_skills_category ON my_skills(category);
CREATE INDEX idx_skills_proficiency ON my_skills(proficiency DESC);
CREATE INDEX idx_skills_keywords ON my_skills USING GIN(keywords);

-- ============================================
-- COURSEWORK TABLE (NEW)
-- ============================================
CREATE TABLE my_coursework (
  id SERIAL PRIMARY KEY,
  course_code TEXT NOT NULL,
  course_name TEXT NOT NULL,
  category TEXT, -- 'cs_core', 'cs_elective', 'math', 'general_ed'
  credits INT DEFAULT 3,
  completed BOOLEAN DEFAULT TRUE,
  semester_taken TEXT,
  grade TEXT,
  skills_learned TEXT[],
  relevance_keywords TEXT[]
);

CREATE INDEX idx_coursework_category ON my_coursework(category);

-- ============================================
-- INSERT SKILLS (carry over from v1)
-- ============================================

-- PROGRAMMING LANGUAGES
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('TypeScript', 'languages', 9, 'Production apps with strict mode', 2.0, 
  ARRAY['TS', 'typed javascript'], TRUE),
('JavaScript', 'languages', 9, 'Years of daily use, ES6+', 3.0, 
  ARRAY['JS', 'ES6', 'ES2022', 'ECMAScript'], TRUE),
('Python', 'languages', 6, 'CS coursework, scripting, automation', 2.0, 
  ARRAY['python3', 'py'], TRUE),
('SQL', 'languages', 7, 'Production queries, joins, optimization', 2.0, 
  ARRAY['Postgres SQL', 'database queries'], FALSE),
('C', 'languages', 6, 'CSULA CS 3035 coursework', 1.0, 
  ARRAY['C language', 'C programming'], FALSE),
('C++', 'languages', 6, 'CSULA coursework', 1.5, 
  ARRAY['C plus plus', 'CPP'], FALSE),
('Java', 'languages', 6, 'CSULA coursework', 1.5, 
  ARRAY['Java 8', 'JVM', 'OOP'], FALSE),
('HTML/CSS', 'languages', 8, 'Strong fundamentals, responsive', 3.0, 
  ARRAY['HTML5', 'CSS3'], FALSE);

-- FRONTEND
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('React', 'frontend', 9, 'Production apps with hooks, context', 3.0, 
  ARRAY['React.js', 'ReactJS'], TRUE),
('Next.js 14', 'frontend', 9, 'App Router, Server Components', 2.0, 
  ARRAY['Next', 'NextJS', 'SSR', 'RSC'], TRUE),
('Tailwind CSS', 'frontend', 9, 'Production UIs, responsive', 2.0, 
  ARRAY['tailwind'], TRUE),
('Responsive Design', 'frontend', 8, 'Mobile-first builds', 3.0, 
  ARRAY['mobile-first'], FALSE);

-- MOBILE
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('React Native', 'mobile', 7, 'Production cross-platform app', 1.5, 
  ARRAY['RN', 'mobile development'], TRUE),
('Expo', 'mobile', 7, 'SDK, EAS builds, TestFlight', 1.0, 
  ARRAY['Expo SDK'], FALSE),
('NativeWind', 'mobile', 7, 'Mobile styling', 0.5, 
  ARRAY['mobile CSS'], FALSE);

-- BACKEND
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('Node.js', 'backend', 7, 'API routes, serverless functions', 2.0, 
  ARRAY['node', 'nodejs'], TRUE),
('REST APIs', 'backend', 8, 'Designed production APIs', 2.0, 
  ARRAY['RESTful', 'HTTP APIs'], TRUE),
('Authentication Systems', 'backend', 7, 'OAuth, JWT, sessions, RLS', 2.0, 
  ARRAY['auth flows', 'JWT', 'OAuth'], FALSE),
('Server Components', 'backend', 7, 'React Server Components', 1.0, 
  ARRAY['RSC', 'server components'], FALSE);

-- DATABASE
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('PostgreSQL', 'database', 8, 'Production schemas, indexes, views', 2.0, 
  ARRAY['Postgres', 'psql'], TRUE),
('Supabase', 'database', 9, 'Auth, RLS, real-time, storage', 2.0, 
  ARRAY['supabase DB', 'BaaS'], TRUE),
('Row-Level Security', 'database', 8, 'Multi-tenant auth patterns', 1.5, 
  ARRAY['RLS', 'Postgres RLS'], FALSE),
('Database Design', 'database', 7, 'Schema modeling, normalization', 2.0, 
  ARRAY['schema design', 'ER modeling'], FALSE);

-- DEVOPS
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('Vercel', 'devops', 9, 'Production deploys, edge functions', 2.0, 
  ARRAY['vercel deploy', 'serverless'], TRUE),
('Git', 'devops', 8, 'Branching, PRs, rebasing', 3.0, 
  ARRAY['version control'], TRUE),
('GitHub', 'devops', 8, 'Repos, Actions, Projects', 3.0, 
  ARRAY['git hosting'], FALSE),
('CI/CD', 'devops', 6, 'GitHub Actions, Vercel pipelines', 1.0, 
  ARRAY['continuous integration'], FALSE),
('Environment Management', 'devops', 7, 'Secrets, .env, preview deploys', 2.0, 
  ARRAY['env variables'], FALSE);

-- IT SUPPORT (from X United experience)
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('Windows Administration', 'it_support', 7, 'IT support and troubleshooting', 1.0, 
  ARRAY['Windows 10', 'Windows 11', 'Microsoft Windows'], TRUE),
('Networking', 'it_support', 6, 'Network setup, troubleshooting', 1.0, 
  ARRAY['TCP/IP', 'network config'], TRUE),
('Hardware Troubleshooting', 'it_support', 7, 'PC builds, repairs, diagnostics', 2.0, 
  ARRAY['PC repair', 'hardware diagnosis'], TRUE),
('Help Desk Support', 'it_support', 7, 'Technical support for end users', 1.0, 
  ARRAY['technical support', 'IT helpdesk', 'tier 1'], TRUE),
('Customer Service', 'it_support', 8, 'Technical communication', 3.0, 
  ARRAY['user support', 'client communication'], FALSE);

-- AI / TOOLS
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('Claude API', 'ai', 9, 'Heavy prompt engineering, production use', 1.5, 
  ARRAY['Anthropic', 'LLM API'], TRUE),
('Prompt Engineering', 'ai', 8, 'Production prompts for code generation', 1.5, 
  ARRAY['LLM prompts'], TRUE),
('AI-Assisted Development', 'ai', 9, 'Daily workflow with Cursor', 1.5, 
  ARRAY['AI coding', 'pair programming'], TRUE),
('n8n', 'ai', 7, 'Workflow automation, API integrations', 1.0, 
  ARRAY['workflow automation', 'no-code'], FALSE),
('LLM Integration', 'ai', 8, 'Building AI features in apps', 1.0, 
  ARRAY['AI integration', 'OpenAI'], FALSE);

-- APIs
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('Google Maps API', 'apis', 7, 'Heatmap visualization in production', 1.0, 
  ARRAY['Google Maps'], FALSE),
('Geospatial Queries', 'apis', 6, 'Location-based data in Postgres', 1.0, 
  ARRAY['PostGIS', 'geospatial'], FALSE),
('Third-Party APIs', 'apis', 7, 'Integrating external services', 2.0, 
  ARRAY['API integration', 'webhook handling'], FALSE);

-- SOFTWARE ENGINEERING CONCEPTS
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('Full-Stack Development', 'concepts', 9, 'Ship entire products solo', 2.5, 
  ARRAY['fullstack', 'end-to-end'], TRUE),
('Two-Sided Marketplace Architecture', 'concepts', 7, 'Built one in production', 1.0, 
  ARRAY['marketplace', 'platform design'], FALSE),
('Agile Development', 'concepts', 6, 'Iterative solo development', 2.0, 
  ARRAY['Agile', 'Scrum', 'MVP'], FALSE),
('Object-Oriented Programming', 'concepts', 7, 'Java and Python OOP', 2.0, 
  ARRAY['OOP', 'classes'], FALSE),
('Data Structures & Algorithms', 'concepts', 6, 'CSULA CS 3112', 1.5, 
  ARRAY['DSA', 'algorithms', 'Big O'], FALSE),
('Software Engineering Principles', 'concepts', 6, 'CSULA CS 3337', 1.0, 
  ARRAY['SDLC', 'software design'], FALSE),
('Computer Systems', 'concepts', 6, 'CSULA coursework', 1.0, 
  ARRAY['operating systems', 'systems programming'], FALSE);

-- LANGUAGES (SPOKEN)
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('English', 'language', 10, 'Fluent', 0, ARRAY['English speaker'], FALSE),
('Russian', 'language', 10, 'Native speaker', 0, 
  ARRAY['Russian speaker', 'Russian fluent', 'Cyrillic'], TRUE),
('Spanish', 'language', 6, 'Conversational', 0, 
  ARRAY['Spanish speaker', 'español', 'bilingual'], TRUE);

-- MATH
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('Calculus', 'math', 7, 'Calc I & II coursework', 1.5, 
  ARRAY['calculus', 'derivatives', 'integrals'], FALSE),
('Linear Algebra', 'math', 6, 'CSULA math sequence', 1.0, 
  ARRAY['matrices', 'vectors', 'linear systems'], FALSE),
('Discrete Mathematics', 'math', 7, 'CSULA CS prerequisite', 1.0, 
  ARRAY['discrete math', 'logic', 'proofs', 'combinatorics'], FALSE),
('Statistics', 'math', 6, 'Applied stats coursework', 1.0, 
  ARRAY['probability', 'statistical analysis'], FALSE);

-- SOFT SKILLS
INSERT INTO my_skills (skill_name, category, proficiency, evidence, years_exp, keywords, is_featured) VALUES
('Self-Directed Learning', 'soft', 9, 'Self-taught full-stack developer', 3.0, 
  ARRAY['autodidact', 'self-taught'], FALSE),
('Entrepreneurship', 'soft', 8, 'Building startup solo', 1.5, 
  ARRAY['startup founder', 'indie hacker'], FALSE),
('Problem Solving', 'soft', 8, 'Daily production debugging', 3.0, 
  ARRAY['analytical thinking', 'debugging'], FALSE),
('Time Management', 'soft', 7, 'Balancing school + work + projects', 3.0, 
  ARRAY['multitasking', 'prioritization'], FALSE);

-- ============================================
-- INSERT CSULA COURSEWORK
-- ============================================

-- CS CORE (completed or in progress)
INSERT INTO my_coursework (course_code, course_name, category, credits, completed, skills_learned, relevance_keywords) VALUES
('CS 1222', 'Computer Programming I', 'cs_core', 3, TRUE, 
  ARRAY['Python', 'programming fundamentals', 'problem solving'], 
  ARRAY['intro programming', 'CS fundamentals']),
('CS 2011', 'Intro to Programming for Engineers & Scientists', 'cs_core', 3, TRUE, 
  ARRAY['C++', 'structured programming'], 
  ARRAY['C programming', 'engineering']),
('CS 2012', 'Data Structures', 'cs_core', 3, TRUE, 
  ARRAY['arrays', 'linked lists', 'trees', 'graphs', 'hash tables'], 
  ARRAY['data structures', 'algorithms basics']),
('CS 2013', 'Computer Organization', 'cs_core', 3, TRUE, 
  ARRAY['assembly', 'memory', 'registers', 'computer architecture'], 
  ARRAY['computer architecture', 'systems']),
('CS 3035', 'Programming Paradigms', 'cs_core', 3, TRUE, 
  ARRAY['Python', 'C', 'Java', 'JavaScript', 'OOP', 'functional programming'], 
  ARRAY['programming paradigms', 'multi-language']),
('CS 3112', 'Analysis of Algorithms', 'cs_core', 3, TRUE, 
  ARRAY['Big O', 'algorithm analysis', 'dynamic programming', 'graph algorithms'], 
  ARRAY['algorithms', 'DSA', 'complexity analysis']),
('CS 3337', 'Software Engineering', 'cs_core', 3, TRUE, 
  ARRAY['SDLC', 'Agile', 'design patterns', 'architectural views', 'MVC'], 
  ARRAY['software engineering', 'SE principles']),
('CS 3186', 'Database Theory and Design', 'cs_core', 3, TRUE, 
  ARRAY['SQL', 'relational databases', 'normalization', 'ER modeling'], 
  ARRAY['database design', 'SQL', 'RDBMS']);

-- CS ELECTIVES (common at CSULA)
INSERT INTO my_coursework (course_code, course_name, category, credits, completed, skills_learned, relevance_keywords) VALUES
('CS 3108', 'Discrete Structures', 'cs_core', 3, TRUE, 
  ARRAY['logic', 'proofs', 'set theory', 'combinatorics', 'graph theory'], 
  ARRAY['discrete math', 'formal logic']);

-- MATH
INSERT INTO my_coursework (course_code, course_name, category, credits, completed, skills_learned, relevance_keywords) VALUES
('MATH 2110', 'Calculus I', 'math', 4, TRUE, 
  ARRAY['limits', 'derivatives', 'integrals'], 
  ARRAY['calculus', 'single variable']),
('MATH 2120', 'Calculus II', 'math', 4, TRUE, 
  ARRAY['integration techniques', 'series', 'sequences'], 
  ARRAY['calculus 2', 'advanced calculus']);

-- ENGLISH / COMMUNICATION
INSERT INTO my_coursework (course_code, course_name, category, credits, completed, skills_learned, relevance_keywords) VALUES
('ENGL 2030', 'Introduction to Writing and Rhetoric', 'general_ed', 3, TRUE, 
  ARRAY['technical writing', 'audience analysis', 'documentation'], 
  ARRAY['communication', 'writing skills']);

-- ============================================
-- USEFUL VIEWS FOR n8n
-- ============================================

-- All skills as a flat keyword list (for job matching)
CREATE OR REPLACE VIEW all_keywords AS
SELECT DISTINCT unnest(
  array_append(keywords, skill_name)
) as keyword
FROM my_skills
UNION
SELECT DISTINCT unnest(skills_learned)
FROM my_coursework
UNION
SELECT DISTINCT unnest(relevance_keywords)
FROM my_coursework;

-- Featured skills by category (for resume generation)
CREATE OR REPLACE VIEW featured_skills_by_category AS
SELECT 
  category,
  array_agg(skill_name ORDER BY proficiency DESC) as top_skills
FROM my_skills
WHERE is_featured = TRUE
GROUP BY category;

-- Complete profile JSON (n8n can fetch this in one call)
CREATE OR REPLACE VIEW my_complete_profile AS
SELECT json_build_object(
  'skills', (SELECT json_agg(row_to_json(s)) FROM my_skills s),
  'coursework', (SELECT json_agg(row_to_json(c)) FROM my_coursework c),
  'featured_skills', (
    SELECT json_agg(skill_name) 
    FROM my_skills 
    WHERE is_featured = TRUE
  )
) as profile;

-- ============================================
-- VERIFY INSTALL
-- ============================================
SELECT 
  'Skills' as type, 
  COUNT(*) as count, 
  COUNT(*) FILTER (WHERE is_featured) as featured 
FROM my_skills
UNION ALL
SELECT 'Coursework', COUNT(*), NULL FROM my_coursework;
