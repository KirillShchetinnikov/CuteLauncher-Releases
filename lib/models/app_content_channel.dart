import 'package:flutter/foundation.dart';

import 'watch_next_program.dart';

class AppContentChannel {
  static const _programLimit = 50;

  final int id;
  final String packageName;
  final String name;
  final String appName;
  final bool hidden;
  final List<WatchNextProgram> programs;
  String get key => '$packageName:$id';
  AppContentChannel._(
    this.id,
    this.packageName,
    this.name,
    this.appName,
    this.hidden,
    this.programs,
  );

  factory AppContentChannel.fromMap(
    Map<dynamic, dynamic> map, {
    AppContentChannel? previous,
  }) {
    final packageName = map['packageName'] as String;
    final old = {
      for (final program in previous?.programs ?? <WatchNextProgram>[])
        program.id: program,
    };
    final programs = ((map['programs'] as List?) ?? const [])
        .whereType<Map>()
        .take(_programLimit)
        .map((value) {
          final next = WatchNextProgram.fromMap(
            value,
            feedSubtitle: _feedSubtitle(value, packageName),
          );
          final existing = old[next.id];
          return existing != null && _sameProgram(existing, next)
              ? existing
              : next;
        })
        .toList();
    final next = AppContentChannel._(
      map['id'] as int,
      packageName,
      map['name'] as String,
      map['appName'] as String? ?? packageName,
      map['hidden'] == true,
      List.unmodifiable(programs),
    );
    if (previous != null &&
        next.id == previous.id &&
        next.packageName == previous.packageName &&
        next.name == previous.name &&
        next.appName == previous.appName &&
        next.hidden == previous.hidden &&
        listEquals(next.programs, previous.programs)) {
      return previous;
    }
    return next;
  }

  static final _releaseYear = RegExp(r'^(\d{4})(?:$|-)');
  static final _ratingValue = RegExp(
    r'^(\d+(?:[.,]\d+)?)\s*(?:%|/\s*(5|10))?$',
  );
  static final _voteCounts = RegExp(r'^(\d+)\s*,\s*(\d+)$');
  static final _genreCode = RegExp(r'^[A-Z]+(?:_[A-Z]+)*$');

  static FeedSubtitle? _feedSubtitle(
    Map<dynamic, dynamic> map,
    String packageName,
  ) {
    final date = (map['releaseDate'] as String?)?.trim() ?? '';
    final releaseYear = _releaseYear.firstMatch(date)?.group(1);
    final year = releaseYear == '0000' ? null : releaseYear;
    final (ratingOutOfTen, ratingLabel) = _feedRating(
      (map['reviewRating'] as String?)?.trim() ?? '',
      map['reviewRatingStyle'],
      packageName,
    );
    final genre = _feedGenre(map, packageName, ratingOutOfTen);
    if (year != null ||
        ratingOutOfTen != null ||
        ratingLabel != null ||
        genre != null) {
      return (
        year: year,
        ratingOutOfTen: ratingOutOfTen,
        ratingLabel: ratingLabel,
        genre: genre,
        details: null,
      );
    }

    final seconds = ((map['duration'] as int?) ?? 0) ~/ 1000;
    final author = (map['author'] as String?)?.trim() ?? '';
    final description = (map['description'] as String?)?.trim() ?? '';
    final title = (map['title'] as String?)?.trim() ?? '';
    final secondary = author.isEmpty ? description : author;
    final videoDetails = [
      if (seconds > 0) _videoTime(seconds),
      if (secondary.isNotEmpty &&
          secondary.toLowerCase() != title.toLowerCase())
        secondary,
    ];
    return videoDetails.isEmpty
        ? null
        : (
            year: null,
            ratingOutOfTen: null,
            ratingLabel: null,
            genre: null,
            details: videoDetails.join(' · '),
          );
  }

  static (double?, String?) _feedRating(
    String raw,
    Object? style,
    String packageName,
  ) {
    if (style == 1) {
      final votes = _voteCounts.firstMatch(raw);
      if (votes == null) return (null, null);
      final up = double.parse(votes[1]!);
      final down = double.parse(votes[2]!);
      final total = up + down;
      return total.isFinite && total > 0
          ? (null, '${(up / total * 100).round()}%')
          : (null, null);
    }

    final match = _ratingValue.firstMatch(raw);
    if (match == null) return (null, null);
    final number = match[1]!;
    final rating = double.parse(number.replaceAll(',', '.'));
    final scale = match[2];
    if (raw.endsWith('%') || style == 2) {
      return scale == null && rating <= 100
          ? (null, '$number%')
          : (null, null);
    }
    if (scale == '10') return rating <= 10 ? (rating, null) : (null, null);
    // Both apps publish half of their ten-point score without a TvContract style.
    final knownHalfScore = style == null &&
        (packageName == 'ru.yourok.num' || packageName == 'ru.tiardev.kinotrend');
    if (scale == '5' || style == 0 || knownHalfScore) {
      return rating <= 5 ? (rating * 2, null) : (null, null);
    }
    return style == null && rating <= 100 ? (null, number) : (null, null);
  }

  static String? _feedGenre(
    Map<dynamic, dynamic> map,
    String packageName,
    double? ratingOutOfTen,
  ) {
    final canonical = (map['genre'] as String?)?.trim() ?? '';
    if (canonical.isNotEmpty) {
      return _genreCode.hasMatch(canonical)
          ? canonical[0] +
                canonical.substring(1).toLowerCase().replaceAll('_', ' ')
          : canonical;
    }
    var genre = (map['providerGenre'] as String?)?.trim() ?? '';
    final separator = genre.indexOf('·');
    final prefix = separator < 0 ? genre : genre.substring(0, separator);
    final embeddedRating = double.tryParse(prefix.trim().replaceAll(',', '.'));
    // NUM includes the rounded ten-point rating in its genre text.
    final repeatsRating =
        ratingOutOfTen != null &&
        embeddedRating != null &&
        embeddedRating >= 0 &&
        embeddedRating <= 10 &&
        (embeddedRating * 10).round() == (ratingOutOfTen * 10).round();
    final startsWithCountries =
        packageName == 'ru.tiardev.kinotrend' && separator >= 0;
    if (repeatsRating || startsWithCountries) {
      genre = separator < 0 ? '' : genre.substring(separator + 1).trim();
    }
    return genre.isEmpty ? null : genre;
  }

  static String _videoTime(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = seconds ~/ 60 % 60;
    final rest = (seconds % 60).toString().padLeft(2, '0');
    return hours == 0
        ? '$minutes:$rest'
        : '$hours:${minutes.toString().padLeft(2, '0')}:$rest';
  }

  static bool _sameProgram(WatchNextProgram a, WatchNextProgram b) =>
      a.id == b.id &&
      a.packageName == b.packageName &&
      a.title == b.title &&
      a.description == b.description &&
      a.feedSubtitle == b.feedSubtitle &&
      a.watchNextType == b.watchNextType &&
      a.lastEngagementTime == b.lastEngagementTime &&
      a.playbackPosition == b.playbackPosition &&
      a.duration == b.duration &&
      a.intentUri == b.intentUri &&
      a.posterArtUri == b.posterArtUri &&
      a.thumbnailUri == b.thumbnailUri &&
      a.posterAspectRatio == b.posterAspectRatio;
}
