/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 28/12/2026 11:11 AM
 ==================================================================
*/
// 1. Create a stream that emits numbers 1 through 5, one per second.
Stream<int> countStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(const Duration(seconds: 2));
    yield i; // Emits a value into the stream
  }
}

// 2. Listen to the stream using 'await for' inside an async function.
Future<void> main() async {
  print('Starting to listen...');

  await for (final number in countStream()) {
    print('Received: $number');
  }

  print('Stream finished!');
}
