import 'package:http/http.dart' as http;

class LiveLessonContent {
  const LiveLessonContent({
    required this.title,
    required this.description,
    required this.extract,
    required this.sourceUrl,
    this.thumbnailUrl,
  });

  final String title;
  final String description;
  final String extract;
  final String sourceUrl;
  final String? thumbnailUrl;
}

class LessonContentService {
  const LessonContentService();

  static const _terms = <String, String>{
    'Introduction to Genetics': 'Genetics',
    'Genes, DNA, and Chromosomes': 'Chromosome',
    'Traits and Alleles': 'Allele',
    'Dominant and Recessive Alleles': 'Mendelian-Inheritance',
    'Homozygous and Heterozygous Genotypes': 'Heterozygous',
    'Genotype and Phenotype': 'Phenotype',
    'Monohybrid Punnett Squares': 'Mendelian-Inheritance',
    'Probability of Inherited Traits': 'Inherited',
    'ABO Blood Type Inheritance': 'Codominance',
  };

  Future<LiveLessonContent> fetch(String lessonTitle) async {
    final term = _terms[lessonTitle] ?? 'Genetics';
    final uri = Uri.parse('https://www.genome.gov/genetics-glossary/$term');
    final response = await http
        .get(
          uri,
          headers: const {
            'Accept': 'text/html',
            'User-Agent': 'GeneQuest/1.0 educational mobile application',
          },
        )
        .timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('NHGRI returned ${response.statusCode}.');
    }
    final description = _metaDescription(response.body);
    return LiveLessonContent(
      title: lessonTitle,
      description: 'NIH National Human Genome Research Institute',
      extract: description.isEmpty
          ? 'Explore this concept using the current NHGRI genetics education reference.'
          : description,
      sourceUrl: uri.toString(),
      thumbnailUrl: _metaImage(response.body),
    );
  }

  String _metaDescription(String html) {
    final patterns = [
      RegExp(
        '<meta[^>]+name=["\\\']description["\\\'][^>]+content=["\\\']([^"\\\']+)',
        caseSensitive: false,
      ),
      RegExp(
        '<meta[^>]+property=["\\\']og:description["\\\'][^>]+content=["\\\']([^"\\\']+)',
        caseSensitive: false,
      ),
    ];
    for (final pattern in patterns) {
      final match = pattern.firstMatch(html);
      if (match != null) return _decodeEntities(match.group(1) ?? '');
    }
    return '';
  }

  String? _metaImage(String html) {
    final patterns = [
      RegExp(
        '<meta[^>]+property=["\\\']og:image["\\\'][^>]+content=["\\\']([^"\\\']+)',
        caseSensitive: false,
      ),
      RegExp(
        '<meta[^>]+content=["\\\']([^"\\\']+)["\\\'][^>]+property=["\\\']og:image["\\\']',
        caseSensitive: false,
      ),
    ];
    for (final pattern in patterns) {
      final match = pattern.firstMatch(html);
      if (match != null) return _decodeEntities(match.group(1) ?? '');
    }
    return null;
  }

  String _decodeEntities(String value) => value
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&nbsp;', ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
