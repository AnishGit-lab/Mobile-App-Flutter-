
import 'package:material_ui/material_ui.dart';
import '../models/category.dart';
import '../services/meal_api.dart';
import 'meal_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Category> categories = [];

  bool isLoading = true;

  String errorMessage = '';

  Future<void> loadCategories() async {
  try {
    final result = await MealApi.fetchCategories();

    setState(() {
      categories = result;
      isLoading = false;
    });
  } catch (error) {
    debugPrint('API Error: $error');
    setState(() {
      errorMessage = error.toString();
      isLoading = false;
    });
  }
}

@override
void initState() {
  super.initState();
  loadCategories();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 98, 100, 121),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Recipe Explorer',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to My Kitchen',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Find your favorite meals and explore new tastes!',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            Expanded(
              child:isLoading 
              ? const Center(
                child: CircularProgressIndicator(),
              )
              : errorMessage.isNotEmpty
              ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(errorMessage),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: (){
                        setState(() {
                          isLoading = true;
                          errorMessage = '';
                        });
                        loadCategories();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              )
               : GridView.builder(
              itemCount: categories.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.3,
                ),
                itemBuilder: (context, index) {
                  final category = categories[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                    builder: (context) => MealListScreen(
                      categoryName: category.name,
                      ), ),
                      );
                    },
                   
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          category.image,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const ColoredBox(
                              color: Colors.orange,
                              child: Icon(
                                Icons.restaurant, 
                                size: 40),
                            );
                          },
                        ),
                        Container(
                          color: Colors.black.withValues(alpha: 0.5),
                        ),
                        Center(
                          child: Text(
                            category.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
