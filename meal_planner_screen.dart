import 'package:flutter/material.dart';
import '../models/recipe.dart';

class MealPlannerScreen extends StatefulWidget {
  @override
  _MealPlannerScreenState createState() => _MealPlannerScreenState();
}

class _MealPlannerScreenState extends State<MealPlannerScreen> {
  // Each day has 5 meals now: Breakfast, Lunch, Dinner, Snacks, Dessert
  Map<String, Map<String, Recipe?>> weekPlan = {
    'Monday': {
      'Breakfast': null,
      'Lunch': null,
      'Dinner': null,
      'Snacks': null,
      'Dessert': null
    },
    'Tuesday': {
      'Breakfast': null,
      'Lunch': null,
      'Dinner': null,
      'Snacks': null,
      'Dessert': null
    },
    'Wednesday': {
      'Breakfast': null,
      'Lunch': null,
      'Dinner': null,
      'Snacks': null,
      'Dessert': null
    },
    'Thursday': {
      'Breakfast': null,
      'Lunch': null,
      'Dinner': null,
      'Snacks': null,
      'Dessert': null
    },
    'Friday': {
      'Breakfast': null,
      'Lunch': null,
      'Dinner': null,
      'Snacks': null,
      'Dessert': null
    },
    'Saturday': {
      'Breakfast': null,
      'Lunch': null,
      'Dinner': null,
      'Snacks': null,
      'Dessert': null
    },
    'Sunday': {
      'Breakfast': null,
      'Lunch': null,
      'Dinner': null,
      'Snacks': null,
      'Dessert': null
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly Meal Planner'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: weekPlan.keys.length,
        itemBuilder: (context, dayIndex) {
          String day = weekPlan.keys.elementAt(dayIndex);
          Map<String, Recipe?> meals = weekPlan[day]!;

          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ExpansionTile(
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              collapsedBackgroundColor: Colors.teal.shade50,
              backgroundColor: Colors.teal.shade50,
              leading: const Icon(Icons.calendar_today, color: Colors.teal),
              title: Text(
                day,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              children: meals.keys.map((mealType) {
                final recipe = meals[mealType];
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(10),
                      leading: recipe != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                recipe.imageUrl,
                                width: 55,
                                height: 55,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Container(
                              width: 55,
                              height: 55,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.fastfood,
                                  color: Colors.grey),
                            ),
                      title: Text(
                        mealType,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        recipe?.title ?? 'No recipe selected',
                        style: TextStyle(
                          color: recipe == null
                              ? Colors.grey
                              : Colors.black87,
                        ),
                      ),
                      trailing: ElevatedButton.icon(
                        icon: const Icon(Icons.edit, size: 18),
                        label: Text(recipe == null ? 'Add' : 'Change'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: recipe == null
                              ? Colors.teal
                              : Colors.orangeAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () =>
                            _selectRecipeForMeal(context, day, mealType),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }

  Future<void> _selectRecipeForMeal(
      BuildContext context, String day, String mealType) async {
    final chosen = await showModalBottomSheet<Recipe>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        height: MediaQuery.of(context).size.height * 0.65,
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const Text(
              'Select a Recipe',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: sampleRecipes.length,
                itemBuilder: (context, index) {
                  final r = sampleRecipes[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.symmetric(
                        vertical: 6, horizontal: 8),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          r.imageUrl,
                          width: 55,
                          height: 55,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        r.title,
                        style:
                            const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(r.category),
                      trailing: const Icon(Icons.add_circle_outline,
                          color: Colors.teal),
                      onTap: () => Navigator.pop(context, r),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );

    if (chosen != null) {
      setState(() {
        weekPlan[day]![mealType] = chosen;
      });
    }
  }
}
