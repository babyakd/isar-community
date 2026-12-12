import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:isar_community_generator/isar_generator.dart';
import 'package:test/test.dart';

void main() {
  test(
    'passes a non-nullable getter to an optional nullable parameter',
    () async {
      final readerWriter = TestReaderWriter(
        rootPackage: 'isar_community_generator',
      );
      await readerWriter.testing.loadIsolateSources();

      await testBuilder(
        getIsarGenerator(BuilderOptions.empty),
        {
          'a|lib/swatch.dart': '''
import 'package:isar_community/isar.dart';

part 'swatch.g.dart';

@collection
class Swatch {
  Swatch({this.color, int? colorValue, int? shade = null})
      : shade = shade ?? 0 {
    color ??= colorValue;
  }

  Id id = Isar.autoIncrement;

  @ignore
  int? color;

  int get colorValue => color ?? 0;
  final int shade;
}
''',
        },
        readerWriter: readerWriter,
        outputs: {
          'a|lib/swatch.isar_generator.g.part': decodedMatches(
            allOf(
              contains('colorValue: reader.readLong(offsets[0])'),
              contains('shade: reader.readLong(offsets[1])'),
            ),
          ),
        },
      );
    },
  );
}
