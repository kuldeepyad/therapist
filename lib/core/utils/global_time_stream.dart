class GlobalTimeStream {
  static final Stream<DateTime> instance = Stream<DateTime>.periodic(
    const Duration(minutes: 1),
        (_) => DateTime.now(),
  ).asBroadcastStream();
}
