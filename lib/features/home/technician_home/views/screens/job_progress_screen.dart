import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/home/technician_home/models/job_model.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_cubit.dart';
import '../widgets/job_progress_screen_body.dart';

class JobProgressScreen extends StatelessWidget {
  final JobModel job;
  final TechnicianHomeCubit cubit;
  
  const JobProgressScreen({
    super.key, 
    required this.job,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: cubit),
        BlocProvider(create: (context) => ChatCubit()),
      ],
      child: Scaffold(
        body: JobProgressScreenBody(job: job),
      ),
    );
  }
}
