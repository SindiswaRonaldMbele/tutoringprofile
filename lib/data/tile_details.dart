class TileDetail {
  final String id;
  final String title;
  final String subtitle;
  final List<String> paragraphs;
  final List<String> highlights;

  const TileDetail({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.paragraphs,
    required this.highlights,
  });
}

class TileDetails {
  static const TileDetail nscMaths = TileDetail(
    id: 'nsc_maths',
    title: 'NSC Mathematics',
    subtitle: 'CAPS-aligned support for Grades 10–12.',
    paragraphs: [
      'When I teach NSC Mathematics, I focus on helping learners see the connections '
          'between different topics. Algebra, functions, trigonometry and calculus are not '
          'isolated chapters—they are a language we use to describe patterns in the world.',
      'A typical session starts with a quick check-in: where are you stuck, what did the teacher '
          'rush through, which exam questions are haunting you? From there we unpack concepts slowly, '
          'one idea at a time, until the “formula sheet” starts to feel like a toolbox rather than a list to memorise.',
      'I also place a lot of emphasis on exam technique: how to read questions, how to organise your working, '
          'and how to pick up method marks even when you are unsure of the final answer.',
    ],
    highlights: [
      'Algebra, functions & graphs, number patterns',
      'Finance & growth, trigonometry, analytical geometry',
      'Differential calculus, probability & statistics',
      'Exam technique and past NSC papers',
    ],
  );

  static const TileDetail nscPhysicalSciences = TileDetail(
    id: 'nsc_physics',
    title: 'NSC Physical Sciences',
    subtitle: 'Physics and Chemistry for the NSC final exam.',
    paragraphs: [
      'Physical Sciences can be intimidating because it combines two worlds: the abstract language of maths '
          'and the messy reality of experiments. My approach is to constantly move between the two: picture first, '
          'formula second.',
      'In mechanics, for example, we visualise motion with sketches and timelines before we ever touch an equation. '
          'In chemistry, we slow down and translate the story of a reaction instead of jumping straight to calculations.',
      'I share the way I personally think through questions—how I highlight information, what I ignore, and how I '
          'check if an answer is realistic. Learners get to “see inside my head”, and then practise building their own logic.',
    ],
    highlights: [
      'Mechanics, work & energy, momentum',
      'Waves, light, electricity & magnetism',
      'Organic chemistry, gases, acids & bases',
      'Structured exam preparation using past NSC papers',
    ],
  );

  static const TileDetail appliedMaths = TileDetail(
    id: 'applied_maths',
    title: 'Applied Mathematics',
    subtitle: 'For learners who want to go beyond the school syllabus.',
    paragraphs: [
      'Some learners are curious about how maths is used in real life: engineering, data science, physics or finance. '
          'Applied mathematics is where we explore that curiosity together.',
      'We might look at simple differential equations, basic modelling of populations or motion, or numerical methods. '
          'The point is not to rush into university content, but to give you a taste of what lies ahead.',
    ],
    highlights: [
      'Differential equations & basic modelling',
      'Numerical methods and approximation',
      'Bridging the gap between NSC and first-year university',
    ],
  );

  static const TileDetail statistics = TileDetail(
    id: 'statistics',
    title: 'Statistics',
    subtitle: 'Understanding data, not just calculating answers.',
    paragraphs: [
      'Statistics is the language of uncertainty. When I teach stats, I focus on interpretation: what does this mean, '
          'not just what is the number.',
      'We spend time visualising distributions, talking about what “average” really means, and how to avoid the common '
          'traps that learners fall into in exam questions.',
    ],
    highlights: [
      'Probability, distributions, regression',
      'Interpreting graphs & tables',
      'How statistics shows up in everyday life',
    ],
  );

  static const TileDetail python = TileDetail(
    id: 'python',
    title: 'Python & Data Skills',
    subtitle: 'Gentle introduction to Python for study or work.',
    paragraphs: [
      'Python was my doorway into the data and tech world. When I teach it, I keep it practical and friendly—no jargon, '
          'no pressure to “be a programmer”.',
      'We start with tiny scripts that solve real problems: renaming files, doing quick calculations, or cleaning up CSV data. '
          'Over time, learners start to see Python as a helpful assistant rather than something scary.',
    ],
    highlights: [
      'Using Python to clean data',
      'Automating repetitive tasks',
      'A soft landing for students new to coding',
    ],
  );

  static const TileDetail universityModules = TileDetail(
    id: 'university_modules',
    title: 'University Modules',
    subtitle: 'Support for first-year maths, stats and computing.',
    paragraphs: [
      'First year at university can feel like being dropped into deep water. The pace is fast, the class is big, '
          'and it is easy to feel like everyone else “gets it”.',
      'I help you slow things down. Together we unpack lecture notes, tutorials and past tests. You bring the module code, '
          'I bring structure, explanations and lots of patience.',
    ],
    highlights: [
      'First-year maths, stats & computing',
      'Assignment guidance (no writing for you)',
      'Test & exam preparation strategies',
    ],
  );

  static const TileDetail dataCleaning = TileDetail(
    id: 'data_cleaning',
    title: 'Data Cleaning (Excel / Python)',
    subtitle: 'Turning messy spreadsheets into something usable.',
    paragraphs: [
      'Most real-world data is messy. Columns are inconsistent, dates are broken, and formulas are half-broken or duplicated. '
          'I actually enjoy the process of untangling that mess.',
      'For clients and students, I offer help cleaning and restructuring data: fixing formats, removing duplicates, and creating '
          'clear tables that make analysis possible.',
    ],
    highlights: [
      'Fixing broken spreadsheets',
      'Cleaning and restructuring data',
      'Preparing data for analysis or reporting',
    ],
  );

  static const TileDetail writingSupport = TileDetail(
    id: 'writing_support',
    title: 'Resumes, Cover Letters & Academic Editing',
    subtitle: 'Helping you say what you mean, clearly and honestly.',
    paragraphs: [
      'Good writing is not about fancy words; it is about clarity and honesty. When I help with CVs or cover letters, '
          'we work together to tell your story in a way that feels true to you.',
      'For academic work, I only offer proofreading and editing—not writing on your behalf. I respect academic integrity, '
          'and I want you to feel proud of the work you submit.',
    ],
    highlights: [
      'CV and cover letter feedback',
      'Proofreading assignments and proposals',
      'Improving structure, tone and clarity',
    ],
  );

  static const TileDetail digitalDesign = TileDetail(
    id: 'digital_design',
    title: 'Logos & Posters',
    subtitle: 'Clean, simple visuals for small projects.',
    paragraphs: [
      'Sometimes learners or small businesses just need something simple: a logo for a project, or a poster for an event.',
      'I prefer minimal designs: clear fonts, simple colour palettes, and layouts that feel calm rather than crowded.',
    ],
    highlights: [
      'Simple logo design',
      'Posters for events or school projects',
      'Modern, minimal visual style',
    ],
  );

  static const TileDetail excelFixing = TileDetail(
    id: 'excel_fixing',
    title: 'Excel Fixing & Templates',
    subtitle: 'When your spreadsheet starts fighting back.',
    paragraphs: [
      'Many people inherit spreadsheets from someone else and are scared to touch them. I help debug formulas, '
          'simplify the layout and build templates that are easier to maintain.',
      'Think of it as “tidying up the house” before you move in: once the structure is clean, everything else becomes easier.',
    ],
    highlights: [
      'Debugging and fixing formulas',
      'Building reusable templates',
      'Making spreadsheets less fragile',
    ],
  );

  static const TileDetail dataAnalysis = TileDetail(
    id: 'data_analysis',
    title: 'Data Analysis for Small Businesses',
    subtitle: 'Lightweight insights without heavy dashboards.',
    paragraphs: [
      'Small businesses often collect data without really using it. I love helping turn that raw information into insight.',
      'Together we can build simple monthly reports, inventory summaries or one-page dashboards that answer the questions '
          'you actually care about.',
    ],
    highlights: [
      'Monthly sales summaries',
      'Inventory and stock analysis',
      'Simple, easy-to-read dashboards',
    ],
  );

  static final Map<String, TileDetail> all = {
    nscMaths.id: nscMaths,
    nscPhysicalSciences.id: nscPhysicalSciences,
    appliedMaths.id: appliedMaths,
    statistics.id: statistics,
    python.id: python,
    universityModules.id: universityModules,
    dataCleaning.id: dataCleaning,
    writingSupport.id: writingSupport,
    digitalDesign.id: digitalDesign,
    excelFixing.id: excelFixing,
    dataAnalysis.id: dataAnalysis,
  };
}
