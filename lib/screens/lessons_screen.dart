// screens/lessons_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../utils/constants.dart';

class LessonsScreen extends StatelessWidget {
  const LessonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
            '${provider.selectedLanguage} ${AppLanguages.getFlag(provider.selectedLanguage)} Lessons'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: provider.isLoading
          ? const Center(
          child: CircularProgressIndicator(color: AppColors.primary))
          : ListView(
        padding: const EdgeInsets.all(16),
        children: provider.categories.map((category) {
          final words = provider.getWordsByCategory(category);
          final learned = words.where((w) => w.isLearned).length;

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category header
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(category,
                          style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 13)),
                    ),
                    const Spacer(),
                    Text('$learned/${words.length}',
                        style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13)),
                  ]),
                ),

                // Words list
                ...words.map((word) => Container(
                  decoration: BoxDecoration(
                    border: Border(
                        top: BorderSide(
                            color: AppColors.border)),
                  ),
                  child: ListTile(
                    contentPadding:
                    const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    title: Text(
                      word.word,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16),
                    ),
                    subtitle: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          word.translation,
                          style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                              fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          word.example,
                          style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                              fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                    trailing: GestureDetector(
                      onTap: () => provider.toggleLearned(
                          word.id, !word.isLearned),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: word.isLearned
                              ? AppColors.success
                              : Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: word.isLearned
                                  ? AppColors.success
                                  : AppColors.border),
                        ),
                        child: Icon(
                          Icons.check,
                          size: 16,
                          color: word.isLearned
                              ? Colors.white
                              : AppColors.border,
                        ),
                      ),
                    ),
                  ),
                )),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

