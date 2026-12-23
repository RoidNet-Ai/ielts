import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/access/free_tier.dart';
import '../../core/billing/billing.dart';
import '../../core/data/question_repository.dart';
import '../../core/state/app_state.dart';
import '../paywall/paywall_page.dart';
import '../../core/l10n/strings.dart';
import '../../core/models/question.dart';
import '../quiz/session.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  String _query = '';
  List<Question> _results = const [];
  bool _searching = false;

  Future<void> _run(String q) async {
    setState(() {
      _query = q;
      _searching = true;
    });
    final results =
        await ref.read(questionRepositoryProvider).search(q);
    if (mounted) {
      setState(() {
        _results = results;
        _searching = false;
      });
    }
  }

  bool _isOpen(Question q) {
    final progress = ref.read(progressProvider);
    if (ref.read(billingProvider).pro) return true;
    final bank =
        ref.read(categoryQuestionsProvider(q.categoryId)).value ?? const [];
    final index = bank.indexWhere((x) => x.id == q.id);
    if (index < 0) return false;
    return FreeTier.isOpenIndex(
      index: index,
      total: bank.length,
      categoryId: q.categoryId,
      progress: progress,
      pro: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final openResults = _results.where(_isOpen).toList();
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: InputDecoration(
            hintText: context.tr('searchHint'),
            border: InputBorder.none,
          ),
          onChanged: _run,
        ),
      ),
      body: _searching
          ? const Center(child: CircularProgressIndicator())
          : _results.isEmpty
              ? Center(
                  child: Text(_query.length < 2 ? '' : context.tr('searchEmpty')),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    FilledButton.icon(
                      icon: const Icon(Icons.play_arrow),
                      label: Text(
                          '${context.tr('practiceStart')} (${openResults.length})'),
                      onPressed: openResults.isEmpty
                          ? null
                          : () => context.push('/quiz',
                              extra: QuizConfig(
                                title: '"$_query"',
                                questions: List.of(openResults)..shuffle(),
                                mode: QuizMode.practice,
                                categoryId: 'search',
                              )),
                    ),
                    const SizedBox(height: 12),
                    for (final q in _results)
                      Card(
                        child: ListTile(
                          leading: Icon(_isOpen(q)
                              ? Icons.lock_open_outlined
                              : Icons.lock_outline),
                          title: Directionality(textDirection: TextDirection.ltr, child: Text(q.question,
                              maxLines: 2, overflow: TextOverflow.ellipsis)),
                          subtitle: Text(
                              _isOpen(q)
                                  ? q.source
                                  : context.tr('searchLocked'),
                              style: Theme.of(context).textTheme.labelSmall),
                          onTap: _isOpen(q)
                              ? null
                              : () => context.push('/paywall',
                                  extra: const PaywallArgs(
                                      source: PaywallSource.limit)),
                        ),
                      ),
                  ],
                ),
    );
  }
}
