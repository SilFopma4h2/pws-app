import 'package:flutter_test/flutter_test.dart';
import 'package:market_garden/data/missions.dart';
import 'package:market_garden/data/routes.dart';
import 'package:market_garden/models/mission_model.dart';

void main() {
  test('phase 11 missions are wired into the physical routes', () {
    final a = routeById('route_a')!.missions;
    final b = routeById('route_b')!.missions;
    expect(a['oude_kerk']!.designId, 'MS02');
    expect(a['cemetery']!.designId, 'MS06');
    expect(
      routeById('route_b')!.digitalMissions['drielse_veer']!.designId,
      'MS03',
    );
    expect(b.containsKey('drielse_veer'), isFalse);
    expect(b['dreyeroord']!.designId, 'MS04');
    // Removed stops are out of the routes, their original content is kept.
    for (final id in ['mortierput', 'airborne_bridge', 'john_frostbrug']) {
      expect(a.containsKey(id), isFalse);
      expect(b.containsKey(id), isFalse);
    }
    expect(missionsA['mortierput'], isNotNull);
    expect(missionsB['airborne_bridge'], isNotNull);
    for (final m in [
      ...a.values,
      ...b.values,
    ].where((m) => m.designId != null)) {
      expect(m.clueId, isNotNull, reason: m.id);
    }
  });

  test('intro, MS05 and the digital final mission are wired per level', () {
    for (final id in ['route_a', 'route_b']) {
      final route = routeById(id)!;
      expect(route.intro, isNotEmpty);
      expect(
        route.digitalMissions['oorlogsmonument_oosterbeek']!.designId,
        'MS05',
      );
      // MS05 is required for the final mission; the physical end point is not.
      expect(route.requiredIdsForFinal, contains('oorlogsmonument_oosterbeek'));
      expect(route.requiredIdsForFinal.toSet(), {
        ...route.missionLocationIds,
        ...route.digitalMissions.keys,
      });
      expect(
        route.requiredIdsForFinal.every((m) => route.missionById(m) != null),
        isTrue,
      );
    }
    final a = routeById('route_a')!.finalMissionFor({});
    final b = routeById('route_b')!.finalMissionFor({});
    expect(a.id, 'phase11_ms07_a');
    expect(b.id, 'phase11_ms07_b');
  });

  test('final mission only uses missions that were actually done', () {
    final route = routeById('route_b')!;
    final only = route.finalMissionFor({'hartenstein'});
    final all = route.finalMissionFor(route.allMissionIds.toSet());
    String cards(Mission m) => m.tasks.expand((t) => t.infoCards).join(' ');
    expect(cards(only), isNot(contains('Oude Kerk')));
    expect(cards(all), contains('Oude Kerk'));
    expect(only.tasks.any((t) => t.id == 'ms07_b_perspective'), isFalse);
    expect(all.tasks.any((t) => t.id == 'ms07_b_perspective'), isTrue);
  });
}
