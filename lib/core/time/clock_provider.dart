import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Current time source. Override in tests to freeze "now".
final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);
