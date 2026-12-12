import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:isar_community_generator/isar_generator.dart';
import 'package:test/test.dart';

void main() {
  test('stores enums by name on an overridden getter', () async {
    final readerWriter = TestReaderWriter(
      rootPackage: 'isar_community_generator',
    );
    await readerWriter.testing.loadIsolateSources();

    await testBuilder(
      getIsarGenerator(BuilderOptions.empty),
      {
        'a|lib/item.dart': '''
import 'package:isar_community/isar.dart';

part 'item.g.dart';

enum Status { active, archived }

class Item {
  Item({required this.status});
  final Status status;
}

@collection
class LocalItem extends Item {
  LocalItem({required super.status});

  Id id = Isar.autoIncrement;

  @override
  @Enumerated(EnumType.name)
  Status get status => super.status;
}
''',
      },
      readerWriter: readerWriter,
      outputs: {
        'a|lib/item.isar_generator.g.part': decodedMatches(
          contains('writer.writeString(offsets[0], object.status.name);'),
        ),
      },
    );
  });
}
