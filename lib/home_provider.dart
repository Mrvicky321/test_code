import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Homeprovider with ChangeNotifier{

  final TextEditingController textController = TextEditingController();
  var listData =[];


  addData()async{
    listData.add(textController.text);
    notifyListeners();
  }

  List getData(){
    return listData;
  }

  void deleted(int index){
    listData.removeAt(index);

    notifyListeners();
  }


  void updateData(int index){
    if(textController.text.isNotEmpty){
      listData[index]= textController.text;
      notifyListeners();
      textController.clear();
    }
  }

  void editText(int index,BuildContext context){
    textController.text =listData[index];
    showDialog(context:context, builder: (context) => AlertDialog(
      title: Text("Update Data"),
      content: TextField(
        controller: textController,
        decoration: const InputDecoration(hintText: "UpDate Data"),
      ),
      actions: [
        TextButton(onPressed: () {
          Navigator.of(context).pop();
        }, child: const Text("cancel")),
        ElevatedButton(onPressed: () {

      updateData(index);
      Navigator.of(context).pop();
        }, child: Text("Update"))
      ],

    ),);


    notifyListeners();
  }


}