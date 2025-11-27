import 'dart:async';

import 'package:todo_bloc/features/todo/presentation/bloc/todo_event.dart';
import 'package:todo_bloc/features/todo/presentation/bloc/todo_state.dart';

class RemoteBloc {
  var state = RemoteState(
      70); //init giá trị khởi tạo của RemoteState. Giả sử ban đầu có âm lượng 70

  // Tạo 2 controller để quản lý event

  // 1 cái quản lý event, đảm nhận nhiệm vụ nhận event từ UI
  final eventController = StreamController<RemoteEvent>();

  // 1 cái để quản lý state
  final stateController = StreamController<RemoteState>();

  RemoteBloc() {
    //lắng nghe khi eventController push event mới
    eventController.stream.listen((RemoteEvent event) {
      //ngta thg tách hàm  này ra 1 hàm riêng và đặt tên là: mapEventToState
      //hàm này nhận event xử lý và cho ra output là state

      if(event is IncrementEvent){
        // nếu eventController vừa add vào là một IncrementEvent thì chúng ta xử lý tăng âm lượng
        state = RemoteState(state.volume + event.increment);
      }else if(event is DecrementEvent){
        state = RemoteState(state.volume - event.decrement);
      }else{
        state = RemoteState(0);
      }

      //add state mới vào stateController để UI nhận được
      stateController.sink.add(state);
    });
  }
  void dispose() {
    stateController.close();
    eventController.close();
  }
}