// lib/isolate/challenge_2_console.dart
import 'dart:isolate';
import 'dart:math';

// Hàm worker (chạy trong background isolate) [cite: 51]
void worker(SendPort sendPort) async {
  final random = Random();
  final workerReceivePort = ReceivePort();
  sendPort.send(workerReceivePort.sendPort); // Gửi SendPort của worker về main isolate

  await for (var message in workerReceivePort) {
    if (message == 'stop') { // Nhận lệnh dừng
      print('Worker Isolate: Received stop command. Exiting gracefully.');
      Isolate.exit(); // Worker isolate exits gracefully using Isolate.exit() [cite: 55]
    }

    // Sends random numbers every second [cite: 52]
    while(true) {
      final number = random.nextInt(20) + 1; // Số ngẫu nhiên 1-20
      sendPort.send(number);
      print('Worker Isolate: Sent $number');
      await Future.delayed(Duration(seconds: 1));
    }
  }
}

void main() async {
  final mainReceivePort = ReceivePort();

  // Spawns a background isolate [cite: 51]
  final Isolate workerIsolate = await Isolate.spawn(worker, mainReceivePort.sendPort);

  SendPort? workerSendPort;
  int currentSum = 0;

  // Main isolate receives and continuously sums them [cite: 53]
  await for (var message in mainReceivePort) {
    if (message is SendPort) {
      workerSendPort = message;
    } else if (message is int) {
      currentSum += message;
      print('Main Isolate: Received $message. Current Sum: $currentSum');

      // When the sum exceeds 100 [cite: 54]
      if (currentSum > 100) {
        print('Main Isolate: Sum ($currentSum) exceeded 100. Sending stop command.');
        workerSendPort?.send('stop'); // Sends a stop command [cite: 54]

        // Cần phải hủy Isolate chính để chương trình console kết thúc
        workerIsolate.kill(priority: Isolate.immediate);
        mainReceivePort.close();
        break;
      }
    }
  }

  print('Main Isolate: Program finished.');
}