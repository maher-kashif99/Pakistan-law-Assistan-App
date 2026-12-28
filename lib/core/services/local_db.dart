import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// A simple offline, file-based database that stores each collection as a JSON
/// file in the app's documents directory.
///
/// The files are not encrypted, so never store passwords or tokens here.
class LocalDatabase {
  static final LocalDatabase _instance = LocalDatabase._internal();
  factory LocalDatabase() => _instance;
  LocalDatabase._internal();

  Directory? _appDir;
  final Map<String, List<Map<String, dynamic>>> _cache = {};

  /// The last queued operation. Operations run one at a time.
  Future<void> _queue = Future<void>.value();

  /// Initialize the database (must be called before any other operation).
  Future<void> init() async {
    _appDir = await getApplicationDocumentsDirectory();
  }

  Directory get appDir {
    final dir = _appDir;
    if (dir == null) {
      throw StateError('LocalDatabase not initialized. Call init() first.');
    }
    return dir;
  }

  File _file(String collection) => File('${appDir.path}/$collection.json');

  Future<T> _locked<T>(Future<T> Function() action) {
    final result = _queue.then((_) => action());
    // A failed operation must not block the ones after it.
    _queue = result.then<void>((_) {}, onError: (_) {});
    return result;
  }

  List<Map<String, dynamic>> _decode(String content) {
    final data = jsonDecode(content) as List<dynamic>;
    return data.map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }

  /// Returns a deep copy so callers cannot change the cache by accident.
  List<Map<String, dynamic>> _copy(List<Map<String, dynamic>> data) {
    return _decode(jsonEncode(data));
  }

  /// Read a collection from cache or disk.
  Future<List<Map<String, dynamic>>> _read(String collection) async {
    final cached = _cache[collection];
    if (cached != null) return _copy(cached);

    final file = _file(collection);
    if (!await file.exists()) return [];

    try {
      final content = await file.readAsString();
      if (content.trim().isEmpty) return [];
      final result = _decode(content);
      _cache[collection] = result;
      return _copy(result);
    } catch (e) {
      // Only damaged content is moved aside. File system errors are rethrown.
      if (e is FileSystemException) rethrow;
      if (kDebugMode) debugPrint('Damaged collection $collection: $e');
      await file.rename('${file.path}.corrupt');
      return [];
    }
  }

  /// Write a collection to disk, then update the cache.
  Future<void> _write(
    String collection,
    List<Map<String, dynamic>> data,
  ) async {
    final content = jsonEncode(data);
    final file = _file(collection);
    final temp = File('${file.path}.tmp');

    await temp.writeAsString(content, flush: true);
    await temp.rename(file.path);
    _cache[collection] = _decode(content);
  }

  // -------------------------------------------------------------------------
  // Generic CRUD
  // -------------------------------------------------------------------------

  Future<List<Map<String, dynamic>>> select(String collection) {
    return _locked(() => _read(collection));
  }

  Future<void> insert(String collection, Map<String, dynamic> record) {
    return _locked(() async {
      final data = await _read(collection);
      data.add(Map<String, dynamic>.from(record));
      await _write(collection, data);
    });
  }

  Future<void> upsert(String collection, Map<String, dynamic> record) {
    return _locked(() async {
      final data = await _read(collection);
      final index = data.indexWhere((r) => r['id'] == record['id']);
      if (index != -1) {
        data[index] = Map<String, dynamic>.from(record);
      } else {
        data.add(Map<String, dynamic>.from(record));
      }
      await _write(collection, data);
    });
  }

  Future<void> update(
    String collection,
    String id,
    Map<String, dynamic> updates,
  ) {
    return _locked(() async {
      final data = await _read(collection);
      final index = data.indexWhere((r) => r['id'] == id);
      if (index != -1) {
        data[index] = {...data[index], ...updates};
        await _write(collection, data);
      }
    });
  }

  Future<void> delete(String collection, String id) {
    return _locked(() async {
      final data = await _read(collection);
      data.removeWhere((r) => r['id'] == id);
      await _write(collection, data);
    });
  }

  // -------------------------------------------------------------------------
  // Query helpers
  // -------------------------------------------------------------------------

  Future<List<Map<String, dynamic>>> where(
    String collection,
    String key,
    dynamic value,
  ) async {
    final data = await select(collection);
    return data.where((r) => r[key] == value).toList();
  }

  Future<Map<String, dynamic>?> whereSingle(
    String collection,
    String key,
    dynamic value,
  ) async {
    final data = await select(collection);
    for (final record in data) {
      if (record[key] == value) return record;
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> whereContains(
    String collection,
    String key,
    dynamic value,
  ) async {
    final data = await select(collection);
    return data.where((r) {
      final v = r[key];
      if (v == null) return false;
      if (v is List) return v.contains(value);
      return v == value;
    }).toList();
  }

  Future<void> clearCollection(String collection) {
    return _locked(() async {
      _cache.remove(collection);
      final file = _file(collection);
      if (await file.exists()) await file.delete();
    });
  }

  // -------------------------------------------------------------------------
  // Collection name constants
  // -------------------------------------------------------------------------

  static const users = 'users';
  static const lawyers = 'lawyers';
  static const cases = 'cases';
  static const appointments = 'appointments';
  static const documents = 'documents';
  static const conversations = 'conversations';
  static const chatMessages = 'chat_messages';
  static const notifications = 'notifications';
  static const lawyerReviews = 'lawyer_reviews';
  static const session = 'session';
}
