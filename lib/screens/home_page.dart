import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_exam/api_repo/home_respository.dart';
import 'package:flutter_exam/cubit/home_cubit.dart';
import 'package:flutter_exam/model/home_model.dart';
import 'package:flutter_exam/states/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(repository: HomeRespository())..fetchUsers(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Posts"), centerTitle: true,backgroundColor: Colors.blue,),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is HomeSuccess) {
              final List<HomeModel> posts = state.users;
              return ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        15,
                      ), // Rounded corners
                    ),
                    elevation: 5, // Shadow
                    shadowColor: Colors.grey.withOpacity(0.5),
                    color: Colors.white, // Background color
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "UserId: ${post.userId}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                          Text(
                            "Id: ${post.id}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Title: ${post.title}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.deepPurple,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Body: ${post.body}",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color.fromARGB(255, 9, 9, 9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else if (state is HomeFailure) {
              return Center(child: Text("Error: ${state.error}"));
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
