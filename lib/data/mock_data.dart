import '../models/models.dart';

final lessons = <Lesson>[
  Lesson(
    'Introduction to Genetics',
    'Meet the science of heredity.',
    'Beginner',
    8,
    1,
    'Genetics is the study of heredity: how biological information is passed from one generation to the next. Genes are units of information carried on DNA.',
  ),
  Lesson(
    'Genes, DNA, and Chromosomes',
    'See how genetic information is organized.',
    'Beginner',
    10,
    1,
    'DNA stores biological instructions. Sections of DNA are called genes, and DNA is packaged into structures called chromosomes.',
  ),
  Lesson(
    'Traits and Alleles',
    'Learn how different gene forms shape traits.',
    'Beginner',
    9,
    .7,
    'A trait is an observable characteristic. Alleles are alternate versions of a gene that can contribute to different forms of a trait.',
  ),
  Lesson(
    'Dominant and Recessive Alleles',
    'Understand how alleles interact.',
    'Beginner',
    12,
    .6,
    'A dominant allele is expressed when at least one copy is present. A recessive allele is expressed in a simple model when two recessive copies are present.',
  ),
  Lesson(
    'Homozygous and Heterozygous Genotypes',
    'Compare matching and mixed allele pairs.',
    'Beginner',
    10,
    .2,
    'Homozygous genotypes contain two matching alleles. Heterozygous genotypes contain two different alleles.',
  ),
  Lesson(
    'Genotype and Phenotype',
    'Connect genetic makeup to observable traits.',
    'Beginner',
    11,
    0,
    'Genotype describes an organism’s allele combination. Phenotype describes an observable outcome influenced by genotype and environment.',
  ),
  Lesson(
    'Monohybrid Punnett Squares',
    'Predict outcomes for one gene.',
    'Intermediate',
    14,
    0,
    'A monohybrid Punnett square combines one allele from each parent to model possible offspring genotypes.',
  ),
  Lesson(
    'Probability of Inherited Traits',
    'Turn Punnett squares into probabilities.',
    'Intermediate',
    12,
    0,
    'Each Punnett square cell represents an equally likely outcome in the simplified model.',
  ),
  Lesson(
    'ABO Blood Type Inheritance',
    'Explore IA, IB, and i alleles.',
    'Intermediate',
    15,
    0,
    'ABO blood type is influenced by three alleles. IA and IB are codominant, while i is recessive in this classroom model.',
  ),
];

const lessonDetailedSections = <String, List<LessonSection>>{
  'Introduction to Genetics': [
    LessonSection(
      'Heredity and variation',
      'Genetics examines how biological information is inherited and why individuals differ. Heredity explains continuity between generations, while variation explains differences among offspring.',
      example:
          'Two pea plants can produce offspring that share parental traits but are not identical to either parent.',
    ),
    LessonSection(
      'Genes carry instructions',
      'A gene is a segment of DNA that contributes to a functional product, such as a protein or RNA. Genes influence traits through biological processes, often together with other genes and environmental factors.',
    ),
    LessonSection(
      'From parents to offspring',
      'In sexually reproducing organisms, offspring receive genetic material from two parents. Each parent contributes one allele for many genes, creating new allele combinations.',
    ),
  ],
  'Genes, DNA, and Chromosomes': [
    LessonSection(
      'DNA stores information',
      'DNA is a long molecule built from the bases A, T, C, and G. The order of these bases stores biological instructions.',
    ),
    LessonSection(
      'Genes are regions of DNA',
      'Genes occupy specific locations on chromosomes. Many genes contain instructions used to make proteins, while others produce functional RNA molecules.',
    ),
    LessonSection(
      'Chromosomes organize DNA',
      'Chromosomes package DNA with proteins so it can fit inside cells and be copied and distributed during cell division.',
    ),
  ],
  'Traits and Alleles': [
    LessonSection(
      'Traits are characteristics',
      'A trait is a measurable or observable characteristic. Traits may be influenced by genes, the environment, or interactions between both.',
    ),
    LessonSection(
      'Alleles are gene versions',
      'Alleles are alternative versions of a gene found at the same genetic location. Different alleles can contribute to different outcomes.',
    ),
    LessonSection(
      'Models simplify inheritance',
      'Classroom allele models isolate one gene at a time. Real traits can involve many genes and environmental influences.',
    ),
  ],
  'Dominant and Recessive Alleles': [
    LessonSection(
      'Dominant does not mean common',
      'In a simple Mendelian model, a dominant allele affects the phenotype when one or two copies are present. Dominant describes expression, not frequency or strength.',
    ),
    LessonSection(
      'Recessive expression',
      'A recessive phenotype usually appears when both alleles are recessive in a single-gene model.',
    ),
    LessonSection(
      'Reading allele symbols',
      'Uppercase and lowercase letters are classroom conventions for paired dominant and recessive alleles.',
      example:
          'BB and Bb show the modeled dominant phenotype; bb shows the modeled recessive phenotype.',
    ),
  ],
  'Homozygous and Heterozygous Genotypes': [
    LessonSection(
      'Homozygous pairs',
      'A homozygous genotype contains two copies of the same allele, such as BB or bb.',
    ),
    LessonSection(
      'Heterozygous pairs',
      'A heterozygous genotype contains two different alleles, such as Bb.',
    ),
    LessonSection(
      'Why zygosity matters',
      'Zygosity helps predict which alleles a parent can contribute to offspring in a simplified cross.',
    ),
  ],
  'Genotype and Phenotype': [
    LessonSection(
      'Genotype',
      'Genotype describes the allele combination an organism carries for the gene or genes being studied.',
    ),
    LessonSection(
      'Phenotype',
      'Phenotype is an observable or measurable outcome. It can reflect genotype, environment, development, and their interactions.',
    ),
    LessonSection(
      'Connecting the two',
      'Different genotypes can sometimes produce the same phenotype, and similar genotypes can produce varied outcomes in different environments.',
    ),
  ],
  'Monohybrid Punnett Squares': [
    LessonSection(
      'One gene at a time',
      'A monohybrid Punnett square models possible allele combinations for one gene.',
    ),
    LessonSection(
      'Build the square',
      'Place one parent’s possible alleles across the top and the other parent’s alleles along the side. Combine one allele from each parent in every cell.',
    ),
    LessonSection(
      'Interpret outcomes',
      'Count matching cells to calculate modeled genotype probabilities. The square predicts proportions over many outcomes, not a guaranteed result for an individual child.',
    ),
  ],
  'Probability of Inherited Traits': [
    LessonSection(
      'Each cell is an outcome',
      'In a standard 2×2 Punnett square, each of four cells represents 25% of the modeled possibilities.',
    ),
    LessonSection(
      'Probability is not certainty',
      'A 25% probability does not mean every fourth offspring must have that outcome. Each event is a new probability trial.',
    ),
    LessonSection(
      'From genotype to phenotype',
      'First calculate genotype probabilities, then apply the inheritance model to determine phenotype probabilities.',
    ),
  ],
  'ABO Blood Type Inheritance': [
    LessonSection(
      'Three alleles',
      'The ABO classroom model uses IA, IB, and i. A person inherits two ABO alleles, one from each parent.',
    ),
    LessonSection(
      'Codominance and recessiveness',
      'IA and IB are codominant, so IAIB produces type AB. The i allele is recessive to IA and IB.',
    ),
    LessonSection(
      'Genotype and blood type',
      'Type A can be IAIA or IAi, type B can be IBIB or IBi, type AB is IAIB, and type O is ii.',
      example:
          'This educational model cannot confirm parentage or provide personal medical conclusions.',
    ),
  ],
};

final quizQuestions = <QuizQuestion>[
  QuizQuestion(
    'Which genotype is heterozygous?',
    ['BB', 'Bb', 'bb', 'B'],
    'Bb',
    'Heterozygous means the two alleles are different.',
  ),
  QuizQuestion(
    'What does a genotype describe?',
    ['Allele combination', 'Only appearance', 'Study time', 'Environment'],
    'Allele combination',
    'A genotype is an organism’s allele combination.',
  ),
  QuizQuestion(
    'Which genotype is homozygous recessive?',
    ['BB', 'Bb', 'bb', 'bB'],
    'bb',
    'Two recessive alleles make a homozygous recessive genotype.',
  ),
  QuizQuestion(
    'A Punnett square models…',
    ['Possible outcomes', 'A diagnosis', 'Exact family size', 'DNA sequencing'],
    'Possible outcomes',
    'It shows probabilities in a simplified inheritance model.',
  ),
  QuizQuestion(
    'For Bb × Bb, what fraction is bb?',
    ['0%', '25%', '50%', '100%'],
    '25%',
    'One of the four equally likely cells is bb.',
  ),
];

final quizQuestionsByDifficulty = <String, List<QuizQuestion>>{
  'Beginner': [
    QuizQuestion(
      'What does genetics study?',
      ['Heredity', 'Weather', 'Motion', 'Rocks'],
      'Heredity',
      'Genetics is the study of heredity and variation.',
    ),
    QuizQuestion(
      'Which genotype is heterozygous?',
      ['BB', 'Bb', 'bb', 'B'],
      'Bb',
      'Heterozygous means the two alleles are different.',
    ),
    QuizQuestion(
      'What does a genotype describe?',
      ['Allele combination', 'Only appearance', 'Study time', 'Environment'],
      'Allele combination',
      'A genotype is an organism’s allele combination.',
    ),
  ],
  'Intermediate': [
    QuizQuestion(
      'Which genotype is homozygous recessive?',
      ['BB', 'Bb', 'bb', 'bB'],
      'bb',
      'Two recessive alleles make a homozygous recessive genotype.',
    ),
    QuizQuestion(
      'For Bb × Bb, what fraction is bb?',
      ['0%', '25%', '50%', '100%'],
      '25%',
      'One of four equally likely cells is bb.',
    ),
    QuizQuestion(
      'A monohybrid cross follows…',
      ['One gene', 'Two genes', 'All genes', 'No genes'],
      'One gene',
      'A monohybrid model follows one gene.',
    ),
  ],
  'Advanced': [
    QuizQuestion(
      'For BB × Bb, what percentage is BB?',
      ['0%', '25%', '50%', '100%'],
      '50%',
      'Two of the four modeled outcomes are BB.',
    ),
    QuizQuestion(
      'Which ABO genotype produces type O in the classroom model?',
      ['IAIB', 'IAi', 'IBi', 'ii'],
      'ii',
      'Type O is represented by the homozygous ii genotype.',
    ),
    QuizQuestion(
      'IA and IB demonstrate…',
      ['Codominance', 'Complete recessiveness', 'No inheritance', 'Mutation'],
      'Codominance',
      'IA and IB can both be expressed in type AB.',
    ),
  ],
};

final quizActivitiesByDifficulty = <String, List<QuizActivity>>{
  for (final entry in quizQuestionsByDifficulty.entries)
    entry.key: List.generate(
      3,
      (index) => QuizActivity(
        title: 'Set ${String.fromCharCode(65 + index)}',
        questions: [entry.value[index % entry.value.length]],
      ),
    ),
};

final lessonQuizQuestions = <String, List<QuizQuestion>>{
  'Introduction to Genetics': [
    QuizQuestion(
      'What does genetics study?',
      ['Heredity', 'Weather', 'Rocks', 'Motion'],
      'Heredity',
      'Genetics studies heredity and biological variation.',
    ),
  ],
  'Genes, DNA, and Chromosomes': [
    QuizQuestion(
      'Genes are sections of…',
      ['DNA', 'Protein only', 'Blood', 'Bone'],
      'DNA',
      'Genes are sections of DNA containing biological information.',
    ),
  ],
  'Traits and Alleles': [
    QuizQuestion(
      'What is an allele?',
      ['A version of a gene', 'A chromosome pair', 'A cell', 'A protein meal'],
      'A version of a gene',
      'Alleles are alternate versions of a gene.',
    ),
  ],
  'Dominant and Recessive Alleles': [
    QuizQuestion(
      'In a simple model, which can show a dominant trait?',
      ['Bb', 'bb only', 'No genotype', 'b only'],
      'Bb',
      'One dominant allele can be enough for the dominant trait to appear.',
    ),
  ],
  'Homozygous and Heterozygous Genotypes': [
    QuizQuestion(
      'Which genotype is heterozygous?',
      ['BB', 'Bb', 'bb', 'B'],
      'Bb',
      'A heterozygous genotype contains two different alleles.',
    ),
  ],
  'Genotype and Phenotype': [
    QuizQuestion(
      'What does phenotype describe?',
      ['Observable outcome', 'Allele letters only', 'DNA length', 'Study time'],
      'Observable outcome',
      'Phenotype describes an observable characteristic or outcome.',
    ),
  ],
  'Monohybrid Punnett Squares': [
    QuizQuestion(
      'A monohybrid cross follows how many genes?',
      ['One', 'Two', 'Three', 'All genes'],
      'One',
      'A monohybrid model follows one gene.',
    ),
  ],
  'Probability of Inherited Traits': [
    QuizQuestion(
      'One of four equal cells represents…',
      ['25%', '10%', '50%', '100%'],
      '25%',
      'Each of four equally likely cells represents 25%.',
    ),
  ],
  'ABO Blood Type Inheritance': [
    QuizQuestion(
      'Which ABO alleles are codominant?',
      ['IA and IB', 'IA and i', 'IB and i', 'i and i'],
      'IA and IB',
      'IA and IB are codominant in the classroom ABO model.',
    ),
  ],
};
