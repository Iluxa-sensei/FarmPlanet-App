import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/weather_card.dart';
import '../../widgets/stats_card.dart';
import '../../widgets/field_card.dart';
import '../../widgets/temperature_chart.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
    });
    
    // Simulate data loading
    await Future.delayed(const Duration(seconds: 1));
    
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 24),
                _buildStatsGrid(),
                const SizedBox(height: 24),
                _buildWeatherSection(),
                const SizedBox(height: 24),
                _buildTemperatureChart(),
                const SizedBox(height: 24),
                _buildFieldsSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassMorphismDecoration(),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(15),
              boxShadow: AppTheme.glowShadow,
            ),
            child: const Icon(
              Icons.agriculture_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'FarmPlanet Dashboard',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Monitor your farm',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.successColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.wifi_rounded,
              color: AppTheme.successColor,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Statistics',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.5,
          children: [
            StatsCard(
              title: 'Total Area',
              value: '125.5',
              unit: 'ha',
              subtitle: 'Total lands',
              icon: Icons.agriculture_rounded,
              color: AppTheme.primaryColor,
            ),
            StatsCard(
              title: 'Active Fields',
              value: '8',
              unit: 'fields',
              subtitle: 'In processing',
              icon: Icons.crop_free_rounded,
              color: AppTheme.infoColor,
            ),
            StatsCard(
              title: 'Active Crops',
              value: '5',
              unit: 'types',
              subtitle: 'Plants',
              icon: Icons.eco_rounded,
              color: AppTheme.successColor,
            ),
            StatsCard(
              title: 'Irrigation',
              value: '75',
              unit: '%',
              subtitle: 'Moisture',
              icon: Icons.water_drop_rounded,
              color: AppTheme.warningColor,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWeatherSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Weather',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            TextButton.icon(
              onPressed: _loadData,
              icon: const Icon(Icons.refresh_rounded, size: 16),
              label: const Text('Refresh'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        WeatherCard(
          temperature: 22.5,
          humidity: 65.0,
          windSpeed: 12.3,
          condition: 'Partly cloudy',
          icon: 'partly_cloudy',
        ),
      ],
    );
  }

  Widget _buildTemperatureChart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Temperature Analysis',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          decoration: AppTheme.glassMorphismDecoration(),
          child: const TemperatureChart(),
        ),
      ],
    );
  }

  Widget _buildFieldsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Fields',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            TextButton.icon(
              onPressed: () {
                // Navigate to fields management
              },
              icon: const Icon(Icons.add_rounded, size: 16),
              label: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            FieldCard(
              name: 'Field A1',
              area: 15.5,
              crop: 'Wheat',
              status: 'Active',
              onTap: () {
                // Navigate to field details
              },
              onDelete: () {
                // Delete field
              },
            ),
            const SizedBox(height: 12),
            FieldCard(
              name: 'Field B2',
              area: 22.3,
              crop: 'Corn',
              status: 'Planting',
              onTap: () {
                // Navigate to field details
              },
              onDelete: () {
                // Delete field
              },
            ),
            const SizedBox(height: 12),
            FieldCard(
              name: 'Field C3',
              area: 18.7,
              crop: 'Sunflower',
              status: 'Harvest',
              onTap: () {
                // Navigate to field details
              },
              onDelete: () {
                // Delete field
              },
            ),
          ],
        ),
      ],
    );
  }
}