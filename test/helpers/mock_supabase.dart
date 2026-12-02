// Supabase query-builder fakes for unit tests.
//
// PostgrestBuilder<T,S,R> implements Future<T>, so we can't stub `then()` with
// mocktail (the typed generic callback doesn't match `any()`).  Instead, we use
// Fake classes that wrap a real Future and delegate all Future methods to it.
// Only the methods actually called in production paths need implementations;
// everything else falls through noSuchMethod returning `this`.

import 'dart:async';

import 'package:mocktail/mocktail.dart';
import 'package:postgrest/postgrest.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MockSupabaseClient extends Mock implements SupabaseClient {}

class MockGoTrueClient extends Mock implements GoTrueClient {}

class MockSession extends Mock implements Session {}

class MockUser extends Mock implements User {}

class MockSupabaseQueryBuilder extends Mock implements SupabaseQueryBuilder {}

// ---------------------------------------------------------------------------
// FakeFilterBuilder — a PostgrestFilterBuilder<List<Map>> backed by a real
// Future so await, then(), and asStream() work without mocktail magic.
// All chaining methods return `this`.  Unusual methods noSuchMethod → `this`.
// ---------------------------------------------------------------------------
class FakeFilterBuilder
    implements PostgrestFilterBuilder<List<Map<String, dynamic>>> {
  final List<Map<String, dynamic>> _rows;
  final Object? _throwOn;
  late final Future<List<Map<String, dynamic>>> _future;

  FakeFilterBuilder({
    List<Map<String, dynamic>> rows = const [],
    Object? throwOn,
  })  : _rows = rows,
        _throwOn = throwOn {
    _future = throwOn != null
        ? Future.error(throwOn)
        : Future.value(List.unmodifiable(rows));
  }

  // ---- Future<List<Map>> delegation ----
  @override
  Stream<List<Map<String, dynamic>>> asStream() => _future.asStream();
  @override
  Future<List<Map<String, dynamic>>> catchError(Function onError,
          {bool Function(Object error)? test}) =>
      _future.catchError(onError, test: test);
  @override
  Future<R> then<R>(
    FutureOr<R> Function(List<Map<String, dynamic>> value) onValue, {
    Function? onError,
  }) =>
      _future.then(onValue, onError: onError);
  @override
  Future<List<Map<String, dynamic>>> timeout(Duration timeLimit,
          {FutureOr<List<Map<String, dynamic>>> Function()? onTimeout}) =>
      _future.timeout(timeLimit, onTimeout: onTimeout);
  @override
  Future<List<Map<String, dynamic>>> whenComplete(
          FutureOr<void> Function() action) =>
      _future.whenComplete(action);

  // ---- filter methods — return this ----
  @override
  FakeFilterBuilder eq(String column, Object? value) => this;
  @override
  FakeFilterBuilder neq(String column, Object value) => this;
  @override
  FakeFilterBuilder gt(String column, Object value) => this;
  @override
  FakeFilterBuilder gte(String column, Object value) => this;
  @override
  FakeFilterBuilder lt(String column, Object value) => this;
  @override
  FakeFilterBuilder lte(String column, Object value) => this;
  @override
  FakeFilterBuilder like(String column, String pattern) => this;
  @override
  FakeFilterBuilder likeAllOf(String column, List<String> patterns) => this;
  @override
  FakeFilterBuilder likeAnyOf(String column, List<String> patterns) => this;
  @override
  FakeFilterBuilder ilike(String column, String pattern) => this;
  @override
  FakeFilterBuilder ilikeAllOf(String column, List<String> patterns) => this;
  @override
  FakeFilterBuilder ilikeAnyOf(String column, List<String> patterns) => this;
  @override
  FakeFilterBuilder isFilter(String column, Object? value) => this;
  @override
  FakeFilterBuilder inFilter(String column, List<dynamic> values) => this;
  @override
  FakeFilterBuilder contains(String column, Object value) => this;
  @override
  FakeFilterBuilder containedBy(String column, Object value) => this;
  @override
  FakeFilterBuilder rangeGt(String column, String range) => this;
  @override
  FakeFilterBuilder rangeGte(String column, String range) => this;
  @override
  FakeFilterBuilder rangeLt(String column, String range) => this;
  @override
  FakeFilterBuilder rangeLte(String column, String range) => this;
  @override
  FakeFilterBuilder rangeAdjacent(String column, String range) => this;
  @override
  FakeFilterBuilder overlaps(String column, Object value) => this;
  @override
  FakeFilterBuilder textSearch(String column, String query,
          {String? config, TextSearchType? type}) =>
      this;
  @override
  FakeFilterBuilder match(Map<String, Object> query) => this;
  @override
  FakeFilterBuilder not(String column, String operator, Object? value) => this;
  @override
  FakeFilterBuilder or(String filters, {String? referencedTable}) => this;
  @override
  FakeFilterBuilder filter(String column, String operator, Object? value) =>
      this;

  // ---- transform methods — return this or FakeTransformBuilder ----
  @override
  FakeFilterBuilder order(String column,
          {bool ascending = false,
          bool nullsFirst = false,
          String? referencedTable}) =>
      this;
  @override
  FakeFilterBuilder limit(int count, {String? referencedTable}) => this;
  @override
  FakeFilterBuilder range(int from, int to, {String? referencedTable}) => this;

  @override
  FakeTransformBuilder maybeSingle() => FakeTransformBuilder(
        row: _rows.isNotEmpty ? _rows.first : null,
        throwOn: _throwOn,
      );

  // ---- noSuchMethod fallback for less-used methods ----
  @override
  dynamic noSuchMethod(Invocation invocation) => this;
}

// ---------------------------------------------------------------------------
// FakeTransformBuilder — wraps a single-row result for maybeSingle().
// ---------------------------------------------------------------------------
class FakeTransformBuilder
    implements PostgrestTransformBuilder<Map<String, dynamic>?> {
  final Map<String, dynamic>? _row;
  final Object? _throwOn;
  late final Future<Map<String, dynamic>?> _future;

  FakeTransformBuilder({Map<String, dynamic>? row, Object? throwOn})
      : _row = row,
        _throwOn = throwOn {
    _future = throwOn != null ? Future.error(throwOn) : Future.value(row);
  }

  @override
  Stream<Map<String, dynamic>?> asStream() => _future.asStream();
  @override
  Future<Map<String, dynamic>?> catchError(Function onError,
          {bool Function(Object error)? test}) =>
      _future.catchError(onError, test: test);
  @override
  Future<R> then<R>(
    FutureOr<R> Function(Map<String, dynamic>? value) onValue, {
    Function? onError,
  }) =>
      _future.then(onValue, onError: onError);
  @override
  Future<Map<String, dynamic>?> timeout(Duration timeLimit,
          {FutureOr<Map<String, dynamic>?> Function()? onTimeout}) =>
      _future.timeout(timeLimit, onTimeout: onTimeout);
  @override
  Future<Map<String, dynamic>?> whenComplete(
          FutureOr<void> Function() action) =>
      _future.whenComplete(action);

  @override
  dynamic noSuchMethod(Invocation invocation) => this;
}

// ---------------------------------------------------------------------------
// stubQueryBuilder — registers mocktail stubs so supabase.from(table) returns
// the MockSupabaseQueryBuilder, which then returns the given FakeFilterBuilder
// for any initial builder call (.select, .delete, .update, .insert).
// ---------------------------------------------------------------------------
void stubQueryBuilder(
  MockSupabaseClient supabase,
  String table,
  MockSupabaseQueryBuilder sqb,
  FakeFilterBuilder fb,
) {
  when(() => supabase.from(table)).thenAnswer((_) => sqb);
  when(() => sqb.select(any())).thenAnswer((_) => fb);
  when(() => sqb.select()).thenAnswer((_) => fb);
  when(() => sqb.delete()).thenAnswer((_) => fb);
  when(() => sqb.update(any())).thenAnswer((_) => fb);
  when(() => sqb.insert(any())).thenAnswer((_) => fb);
}

// Convenience aliases so test files don't need to change their type references.
typedef MockFilterBuilder = FakeFilterBuilder;
typedef MockTransformBuilder = FakeTransformBuilder;
typedef MockListFilterBuilder = FakeFilterBuilder;
