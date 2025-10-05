import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_theme.dart';
import '../core/providers/ai_chat_provider.dart';
import '../core/providers/farm_provider.dart';

class TerritorySelector extends StatelessWidget {
  const TerritorySelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<FarmProvider, AiChatProvider>(
      builder: (context, farmProvider, chatProvider, child) {
        if (farmProvider.fields.isEmpty) {
          return const SizedBox.shrink();
        }

        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: AppTheme.glassCard,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AppTheme.primaryColor,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Select Territory for Context',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: chatProvider.selectedTerritoryId,
                decoration: const InputDecoration(
                  hintText: 'No territory selected - general advice',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem<String>(
                    value: null,
                    child: Text('None - General Advice'),
                  ),
                  ...farmProvider.fields.map((field) {
                    return DropdownMenuItem<String>(
                      value: field.id,
                      child: Text('${field.crop} - ${field.name}'),
                    );
                  }),
                ],
                onChanged: (value) {
                  chatProvider.setSelectedTerritory(value);
                },
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.lightbulb_outline_rounded,
                    color: AppTheme.warningColor,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Select a territory to get personalized AI advice based on your field data',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
              if (chatProvider.selectedTerritoryId != null) ...[
                const SizedBox(height: 12),
                _buildSelectedTerritoryInfo(context, farmProvider, chatProvider),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildSelectedTerritoryInfo(
    BuildContext context,
    FarmProvider farmProvider,
    AiChatProvider chatProvider,
  ) {
    final selectedField = farmProvider.fields.firstWhere(
      (field) => field.id == chatProvider.selectedTerritoryId,
    );

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withOpacity(0.1),
            AppTheme.secondaryColor.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: AppTheme.primaryColor,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                'Active Context',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildContextInfo(
            context,
            Icons.location_on_rounded,
            selectedField.name,
          ),
          _buildContextInfo(
            context,
            Icons.agriculture_rounded,
            selectedField.crop,
          ),
          _buildContextInfo(
            context,
            Icons.straighten_rounded,
            '${selectedField.area} hectares',
          ),
          _buildContextInfo(
            context,
            Icons.calendar_today_rounded,
            'Planted: ${_formatDate(selectedField.plantingDate)}',
          ),
          _buildContextInfo(
            context,
            Icons.water_drop_rounded,
            selectedField.irrigationSchedule,
          ),
        ],
      ),
    );
  }

  Widget _buildContextInfo(BuildContext context, IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(
            icon,
            size: 14,
            color: AppTheme.textSecondary,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
