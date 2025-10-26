import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List items = [
    'Chat Gpt',
    'Chat Gpt',
  ];
  final GlobalKey <AnimatedListState>_listKey = GlobalKey<AnimatedListState>();
  int displayCount =3;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
             SizedBox(
              height: 50,
              width: 300,

              child: TextFormField(
      decoration: InputDecoration(
        hintText: 'Search AI Tool',
        border: const OutlineInputBorder(),
        suffixIcon: Icon(Icons.search_rounded)
      ),
              ),
            ),
            SizedBox(height: 20,),
            SizedBox(
              width: 300,
              height: 400,

              child: GridView.count(
                crossAxisCount: 2, // 2 boxes per row → 2x2 = 4 boxes
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  Container(
                    color: Colors.deepOrange,
                    child: Center(child: TextButton(child: Text("Developer ", style: TextStyle(color: Colors.white,fontSize: 20)),
                    onPressed: ()async{
                      int iValue = 2;
                      for(int i =  0; i<iValue ; i++){
                        await Future.delayed(const Duration(microseconds: 10));
                        if(displayCount < items.length){
                          _listKey.currentState!.insertItem(
                            displayCount
                          );

                        }

                      }

                    },
                    )),
                  ),
                  Container(
                    // decoration: BoxDecoration(
                    //   border: Border.all()
                    //
                    // ),
                    color: Colors.deepOrange,
                    child: Center(child: Text("Designer", style: TextStyle(color: Colors.white,fontSize: 20))),
                  ),
                  Container(
                    color: Colors.deepOrange,
                    child: Center(child: Text("Writer",  style: TextStyle(color: Colors.white,fontSize: 20))),
                  ),
                  Container(
                    color: Colors.deepOrange,
                    child: Center(child: Text("Business",  style: TextStyle(color: Colors.white,fontSize: 20))),
                  ),
                ],
              ),
            ),
            git remote add origin https://github.com/sumit-jatiya/TaskOra.git

            Flexible(
                child:AnimatedList(
                    key: _listKey,
                    shrinkWrap: true,
                    initialItemCount: displayCount,

                    itemBuilder: (context,index,animation){
                      return ScaleTransition(scale: animation,
                      child: Text('${ items },${index}',
                      ),
                      );
                    }

            )
            ),
          ],
        ),
      ),
    );
  }
}
