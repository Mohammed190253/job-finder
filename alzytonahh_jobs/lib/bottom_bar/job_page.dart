import 'package:alzytonahh_jobs/features/auth/screens/apllication_view_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/app_cubit/cubit.dart';
import '../core/app_cubit/states.dart';
import '../start_page/widgets/post_card.dart';

class JobPage extends StatefulWidget {
  const JobPage({super.key});

  @override
  State<JobPage> createState() => _JobPageState();
}

class _JobPageState extends State<JobPage> {
  late LogInCubit cubit;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    cubit = LogInCubit.get(context);

    _initializeUserTypeAndLoadData();
  }

  Future<void> _initializeUserTypeAndLoadData() async {
    // Load user data first
    await cubit.getUserDataAsync(); // Make sure you implemented getUserDataAsync as Future<void>
    final userType = cubit.userModel?.userType ?? 'student';

    if (userType == 'student') {
      await cubit.fetchUserInterestsAndPosts();
    } else {
      await cubit.getCompanyPosts();
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LogInCubit, LogInStates>(
      builder: (context, state) {
        if (isLoading) {
          return Scaffold(
            appBar: AppBar(title: Text("Loading...")),
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final userType = cubit.userModel?.userType ?? 'student';

        return Scaffold(
          appBar: AppBar(
            title: Text(userType == 'company'
                ? 'Your Job Posts'
                : 'Matching Jobs'),
          ),
          body: userType == 'company'
              ? _buildCompanyJobsView()
              : _buildStudentJobsView(),
        );
      },
    );
  }

  Widget _buildStudentJobsView() {
    final interests = cubit.userInterests;
    final posts = cubit.posts.where((post) {
      final title = post['title']?.toString().toLowerCase() ?? '';
      return interests.any((interest) =>
          title.contains(interest.toLowerCase()));
    }).toList();

    if (posts.isEmpty) {
      return Center(child: Text('No jobs match your interests yet.'));
    }

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return JobPostCard(post: post);
      },
    );
  }

  Widget _buildCompanyJobsView() {
    final posts = cubit.companyPosts;

    if (posts.isEmpty) {
      return Center(child: Text('You have not posted any jobs yet.'));
    }

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        final jobId = post['id'] ?? ''; // must be included when saving
        return Card(
          margin: EdgeInsets.all(10),
          child: ListTile(
            title: Text(post['title'] ?? 'No Title'),
            subtitle: Text(post['description'] ?? ''),
            trailing: IconButton(
              icon: Icon(Icons.people),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ApplicationViewScreen(
                      jobId: jobId,
                      jobTitle: post['title'] ?? 'Job',
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
