import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:super_clean/Custom%20widgets/bottom_nav_bar.dart';
import 'package:super_clean/nav_tab.dart';

class MainScaffold extends StatelessWidget {

  final Widget child;
  final GoRouterState state;


  const MainScaffold({super.key, required this.child, required this.state});


  @override
  Widget build(BuildContext context) {
    int _currentIndex = NavTabs.values.indexWhere((tab)=> tab.path==state.uri.path);
    final int currentIndex= _currentIndex == -1? 0: _currentIndex;
    return Scaffold(
      body: child,
      bottomNavigationBar: MainBottomNavBar(currentIndex:currentIndex,
          onTap: (index)=>{
        context.go(NavTabs.values[index].path)
          }),
    );
  }


}