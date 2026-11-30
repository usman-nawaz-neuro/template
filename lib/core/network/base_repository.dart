import 'package:template/core/error/error_mapper.dart';
import 'package:template/core/error/failure.dart';
import 'package:template/core/error/result.dart';
import 'package:template/core/utils/app_logger.dart';

/// Mix into every repository implementation. [guard] is the only try/catch
/// the data layer needs.
mixin BaseRepository {
  Future<Result<T>> guard<T>(Future<T> Function() body) async {
    try {
      return Success<T>(await body());
    } catch (error, stackTrace) {
      return Err<T>(_toFailure(error, stackTrace));
    }
  }

  /// [guard] for a body that already returns a [Result].
  Future<Result<T>> guardResult<T>(Future<Result<T>> Function() body) async {
    try {
      return await body();
    } catch (error, stackTrace) {
      return Err<T>(_toFailure(error, stackTrace));
    }
  }

  Failure _toFailure(Object error, StackTrace stackTrace) {
    final failure = ErrorMapper.from(error, stackTrace);
    if (failure is! CancelledFailure) {
      AppLogger.e('$runtimeType failed: ${failure.message}', error, stackTrace);
    }
    return failure;
  }
}
