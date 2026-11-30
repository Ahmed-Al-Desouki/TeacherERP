import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_card.dart';
import 'groups_students_cubit.dart';

class GroupActionError extends StatelessWidget {
  const GroupActionError({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
        buildWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage,
        builder: (context, state) {
          final message = state.errorMessage;
          if (message == null) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(top: 10),
            child: AppCard(
              child: Text(
                message,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          );
        },
      );
}
