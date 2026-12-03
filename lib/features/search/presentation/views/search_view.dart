import 'package:movify/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/search/domain/entities/search_history_entity.dart';
import 'package:movify/features/search/presentation/cubits/search_cubit/search_cubit.dart';
import 'package:movify/features/search/presentation/views/search_view_body.dart';
import 'package:movify/features/search/presentation/widgets/search_text_field.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';

/// Top-level Search screen with search bar and responsive body.
class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String query) {
    context.read<SearchCubit>().onQueryChanged(query);
  }

  void _onClear() {
    context.read<SearchCubit>().onQueryChanged('');
  }

  void _onHistoryItemTapped(SearchHistoryEntity item) {
    _textController.text = item.title;
    _textController.selection = TextSelection.fromPosition(
      TextPosition(offset: item.title.length),
    );
    context.read<SearchCubit>().onQueryChanged(item.title);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      bottom: false,
      child: Column(
        children: [
          const SizedBox(height: Space.lg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.lg),
            child: Row(
              children: [
                if (Navigator.of(context).canPop()) ...[
                  HeaderCircleAction(
                    icon: Icons.arrow_back_ios_new_rounded,
                    label: AppLocalizations.of(context)!.back,
                    onTap: () => context.pop(),
                  ),
                  const SizedBox(width: Space.md),
                ],
                Expanded(
                  child: SearchTextField(
                    controller: _textController,
                    onChanged: _onQueryChanged,
                    onClear: _onClear,
                    onSubmitted: (_) => FocusScope.of(context).unfocus(),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SearchViewBody(onHistoryItemTap: _onHistoryItemTapped),
          ),
        ],
      ),
    ),
  );
}
