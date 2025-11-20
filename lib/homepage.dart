import 'package:calor_iq/logfood.dart';
import 'package:flutter/material.dart';
import 'package:calor_iq/ai.dart';
class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Handle settings button press
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // ===== Calories Burned ====
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Calories Burned',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  Text(
                    '1,250 kcal',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            // ===== Steps Taken =====
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Steps Taken',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  Text(
                    '8,500 steps',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),

            // ===== MacroNutrients heading =====
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'MacroNutrients',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
              SizedBox(height: 14),
            // ===== Second Component: Macronutrients Summary =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withBlue(0),
                      blurRadius: 4,  
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(
                          "Protein",
                          style: TextStyle(
                              fontWeight: FontWeight.w500, color: Colors.black54),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "18 kg",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          "Fat",
                          style: TextStyle(
                              fontWeight: FontWeight.w500, color: Colors.black54),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "50 kg",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          "Carbs",
                          style: TextStyle(
                              fontWeight: FontWeight.w500, color: Colors.black54),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "50 kg",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            Center (
              child:Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 16.0),
              child: const Text('TODAY MEALS',
               style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              ),
             
            ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10.0, top: 12.0),
                  child: Row(
                    children: const [
                      Icon(Icons.breakfast_dining, size: 40, color: Colors.orange),
                      SizedBox(width: 20),
                      Text(
                        'Breakfast',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        '  350 kcal',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0, top: 12.0),
                  child: Row(
                    children: const [
                      Icon(Icons.lunch_dining, size: 40, color: Colors.orange),
                      SizedBox(width: 20),
                      Text(
                        'Lunch',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        '  350 kcal',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children:[
                Padding(
                  padding: const EdgeInsets.only(left: 10.0,top: 12.0),
                  child: Icon(Icons.dinner_dining, size: 40, color: Colors.orange,),
                ),
                SizedBox(width: 20),
                Text('Dinner',
                 style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                ),
                Text( '  350 kcal',
                 style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
                ),
              ],
            ),

        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ElevatedButton.icon(
               onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Ai()),
                        );
                      },
              icon: const Icon(Icons.smart_toy),
              label: const Text('AI ASSISTANT'),
            ),
          ],
        ),
      ],
    ),
  ),
  bottomNavigationBar: BottomNavigationBar(
    currentIndex: 0,
    onTap: (index) {
      if (index == 0) {
        Navigator.pushNamed(context, '/homepage');
      } else if (index == 1) {
        Navigator.push(context,
         MaterialPageRoute(builder: (context) => Logfood()),
        );
      } else if (index == 2) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Ai()),
        );
      } else if (index == 3) {
        Navigator.pushNamed(context, '/profile');
      }
    },
    items: const [
      BottomNavigationBarItem(
        icon: Icon(Icons.home,  size: 40, color: Colors.green),
        label: 'Home',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.add_box ,  size: 40, color: Colors.green),
        label: 'LOG FOOD',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.smart_toy,  size: 40, color: Colors.green),
        label: 'AI ASSISTANT',
        
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person ,  size: 40, color: Colors.green),
        label: 'Profile' ,
      ),
    ],
  ),
);
  }
}
