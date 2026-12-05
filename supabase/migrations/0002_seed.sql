-- 0002_seed.sql
-- Starting content built from Mada Kanaka Harini's resume. Edit it later in /admin.
-- Run after 0001_schema.sql.

insert into public.profile (id, name, designation, headline, intro, summary, career_interests, email)
values (
  1,
  'Mada Kanaka Harini',
  'Computer Science Engineer | AI/ML Enthusiast | IEEE-Published Researcher',
  'Building Intelligent Systems. Securing Networks. Turning Research into Impact.',
  'I''m Mada Kanaka Harini, a Computer Science undergraduate with strong analytical skills, focused on deep learning, cybersecurity and building reliable, scalable solutions.',
  array[
    'I''m a B.Tech Computer Science and Engineering student at Vellore Institute of Technology, Amaravati (CGPA 8.51), with hands-on experience in Python, Java, SQL and cloud fundamentals on AWS.',
    'My work spans applied deep learning and network security. I published research on AI-driven space debris detection and trajectory prediction in IEEE Xplore (November 2025), built a hybrid deep learning framework for marine waste detection, and designed a custom intrusion detection and prevention system for DoS attacks.',
    'Beyond technical work, I served as Secretary of the Computer Society of India chapter, leading a community of 800+ members and helping the chapter earn Best Chapter of the Year 2024-25. I''m now seeking an entry-level role where I can contribute, learn and grow within a high-performance team.'
  ],
  'Artificial Intelligence and Machine Learning, Deep Learning and Computer Vision, Natural Language Processing and Generative AI, Cybersecurity and Network Security, Cloud Computing, and Software Engineering.',
  'harimk.venu@gmail.com'
);

insert into public.site_settings (id, resume_path) values (1, null);

-- Verify these two URLs match the links in your resume before publishing.
insert into public.social_links (platform, label, url, sort_order) values
  ('github', 'GitHub', 'https://github.com/hari5500', 1),
  ('linkedin', 'LinkedIn', 'https://www.linkedin.com/in/harini-mada/', 2);

-- Experience section: leadership roles (no professional roles listed on the resume).
insert into public.experiences
  (company, role, start_date, end_date, responsibilities, technologies, sort_order, is_published)
values
(
  'Computer Society of India (CSI Chapter)', 'Secretary', '2024', '2025',
  array[
    'Led a community of 800+ members, overseeing events, mentorship programs and technical workshops.',
    'Managed day-to-day operations for 840+ members, organizing hackathons and tech talks.',
    'Spearheaded the chapter''s Best Chapter of the Year 2024-25 achievement.'
  ],
  array['Leadership','Event Management','Mentorship','Team Collaboration'],
  1, true
),
(
  'Computer Society of India (CSI Chapter)', 'Event Organiser, 24-Hour Hackathon', '2024', '2024',
  array[
    'Planned and managed a large-scale 24-hour hackathon with over 800 participants.',
    'Coordinated teams and logistics to ensure smooth execution, high participation and participant satisfaction.'
  ],
  array['Event Management','Coordination','Communication'],
  2, true
);

insert into public.education
  (degree, specialization, institution, graduation_year, notes, sort_order, is_published)
values
  ('Bachelor of Technology (B.Tech)', 'Computer Science and Engineering',
   'Vellore Institute of Technology, Amaravati', 2026, '2022 - Present | CGPA: 8.51', 1, true),
  ('Intermediate (Class XII)', 'TSBIE',
   'NSR Impulse Junior College', 2022, '2020 - 2022 | 95.7%', 2, true),
  ('Secondary School (Class X)', 'CBSE',
   'Kendriya Vidyalaya', 2020, '84.6%', 3, true);

insert into public.skill_categories (slug, title, icon, sort_order) values
  ('languages', 'Programming Languages', 'code', 1),
  ('web', 'Web Development', 'layout', 2),
  ('databases', 'Databases', 'database', 3),
  ('ai-ml', 'AI, ML & Data', 'brain', 4),
  ('security', 'Cybersecurity & Networking', 'server', 5),
  ('tools', 'Tools & Cloud', 'wrench', 6);

insert into public.skills (category_id, name, level, sort_order)
select c.id, s.name, s.level, s.ord
from (values
  ('languages','Python','project',1), ('languages','Java','project',2),
  ('languages','SQL','project',3),
  ('web','HTML','project',1), ('web','CSS','project',2),
  ('web','MERN Stack','familiar',3), ('web','REST APIs','familiar',4),
  ('databases','MySQL','project',1), ('databases','Oracle','familiar',2),
  ('ai-ml','Machine Learning','project',1), ('ai-ml','Deep Learning','project',2),
  ('ai-ml','Computer Vision','project',3), ('ai-ml','Natural Language Processing','familiar',4),
  ('ai-ml','Generative AI','familiar',5), ('ai-ml','Pandas','project',6),
  ('ai-ml','NumPy','project',7),
  ('security','Wireshark','project',1), ('security','Nmap','project',2),
  ('security','Scapy','project',3), ('security','Cyber Security Fundamentals','familiar',4),
  ('tools','Git','project',1), ('tools','GitHub','project',2),
  ('tools','Linux','project',3), ('tools','AWS','familiar',4)
) as s(cat, name, level, ord)
join public.skill_categories c on c.slug = s.cat;

insert into public.projects
  (slug, title, short_description, overview, problem, features, stack, contribution,
   implementation, status, sort_order, is_published)
values
(
  'space-debris-detection-trajectory-prediction',
  'Nanoparticle Space Debris Detection and Trajectory Prediction',
  'A 1D CNN system that predicts nanoscale space debris trajectories from NEO datasets, reaching 99% directional accuracy. Published in IEEE Xplore.',
  'A deep learning system that detects and predicts the trajectories of nanoscale space debris using Near-Earth Object (NEO) datasets. The research was published in IEEE Xplore in November 2025 as "AI-Driven Space Debris Detection and Trajectory Prediction".',
  'Nanoscale debris is extremely hard to track, yet it poses a growing risk to spacecraft. Accurate trajectory prediction is needed to support safer space operations.',
  array[
    '1D CNN model for nanoscale debris trajectory prediction.',
    'Orbital-physics aligned preprocessing to improve directional accuracy.',
    '99% directional accuracy achieved on NEO datasets.',
    'Peer-reviewed publication in IEEE Xplore (Nov 2025).'
  ],
  array['Python','1D CNN','Deep Learning','NumPy','Pandas'],
  'Built the 1D CNN model and the orbital-mechanics preprocessing pipeline, evaluated its accuracy, and co-authored the published paper.',
  array[
    'Integrated orbital mechanics into the preprocessing stage so the model learns from physically meaningful features.',
    'Trained and evaluated a 1D CNN to predict debris trajectories and measured directional accuracy.',
    'Documented the method and results for publication in IEEE Xplore.'
  ],
  'completed', 1, true
),
(
  'marine-waste-detection-remediation',
  'Hybrid Deep Learning Framework for Marine Waste Detection, Toxicity Assessment and Priority-Based Remediation',
  'A hybrid deep learning pipeline that detects and classifies marine waste, estimates its toxicity and prioritizes cleanup, with 99.28% precision and 98.91% classification accuracy.',
  'A hybrid deep learning framework that combines RT-DETR for marine waste detection with EfficientNet-B0 and Multi-Head Self-Attention (MHSA) for waste classification, extended with an environmental risk and remediation module.',
  'Marine pollution monitoring needs more than detection. Cleanup teams also need to know how harmful the waste is and what to clear first.',
  array[
    'RT-DETR based marine waste detection.',
    'EfficientNet-B0 with MHSA for waste classification.',
    '99.28% precision, 99.24% recall, 98.74% mAP@0.5 and 98.91% classification accuracy.',
    'Toxicity estimation, cleanup prioritization and actionable insights for marine pollution monitoring.'
  ],
  array['Python','RT-DETR','EfficientNet-B0','Multi-Head Self-Attention','Computer Vision','Deep Learning'],
  'Developed the hybrid detection and classification framework and implemented the risk assessment and remediation module.',
  array[
    'Combined an RT-DETR detector with an EfficientNet-B0 + MHSA classifier in one pipeline.',
    'Implemented an environmental risk assessment module that estimates waste toxicity.',
    'Added priority-based remediation that assigns cleanup priorities and generates actionable insights.'
  ],
  'completed', 2, true
),
(
  'custom-idps-dos-attacks',
  'Custom Intrusion Detection and Prevention System (IDPS) for DoS',
  'A Python-based IDPS that detects ICMP, SYN and UDP flood attacks using flow-based and rate-based traffic features, with high accuracy and minimal false positives.',
  'A custom intrusion detection and prevention system built in Python with Scapy and Pcapy to detect Denial-of-Service attacks in network traffic.',
  'DoS floods can overwhelm services quickly. Detection needs to be accurate enough to block attacks without flagging legitimate traffic.',
  array[
    'Detection of ICMP flood, SYN flood and UDP flood attacks.',
    'Flow-based and rate-based traffic feature analysis.',
    'Validated on simulated attack traffic with high detection accuracy and minimal false positives.'
  ],
  array['Python','Scapy','Pcapy','Wireshark','Nmap'],
  'Designed and implemented the IDPS end to end, and validated it against simulated attack traffic.',
  array[
    'Captured and analysed packets with Scapy and Pcapy.',
    'Extracted flow-based and rate-based features to separate attack traffic from normal traffic.',
    'Tested detection performance on simulated ICMP, SYN and UDP flood scenarios.'
  ],
  'completed', 3, true
);

insert into public.certifications
  (title, issuer, issued_on, sort_order, is_published)
values
  ('Oracle Cloud Infrastructure Generative AI', 'Oracle', 'July 2025', 1, true),
  ('Cloud Foundations (AWS Academy Graduate)', 'AWS Academy', 'October 2024', 2, true),
  ('MERN Full Stack Certification', 'Ethnus', 'August 2024', 3, true);
