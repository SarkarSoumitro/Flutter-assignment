import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scube_technologies/features/home/presentation/pages/second_page.dart';
import 'package:scube_technologies/features/home/presentation/widgets/custom_thermostat.dart';

class WeatherData {
  final String timeRange;
  final double temperature;
  final String assetPath;

  WeatherData({
    required this.timeRange,
    required this.temperature,
    required this.assetPath,
  });
}

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  int _currentIndex = 0;
  late Timer _timer;

  final List<WeatherData> _weatherStates = [
    WeatherData(
      timeRange: '11:00 am - 12:00 pm',
      temperature: 17,
      assetPath: 'assets/Asset 2 (1).png',
    ),
    WeatherData(
      timeRange: '12:00 pm - 01:00 pm',
      temperature: 25,
      assetPath: 'assets/Group (1).png',
    ),
    WeatherData(
      timeRange: '02:30 pm - 03:30 pm',
      temperature: 40,
      assetPath: 'assets/Group (2).png',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      setState(() {
        _currentIndex = (_currentIndex + 1) % _weatherStates.length;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget _buildAssetImage(String path, {double? width, double? height}) {
    return Image.asset(path, width: width, height: height);
  }

  @override
  Widget build(BuildContext context) {
    final currentState = _weatherStates[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFD9E4F1),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '1st Page',
          style: GoogleFonts.inter(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SecondPage()),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00BCD4),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '2nd Page Navigate',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 2.3,
                children: [
                  _buildMetricCard(
                    assetPath: 'assets/Live AC Power.png',
                    value: '10000 kW',
                    label: 'Live AC Power',
                  ),
                  _buildMetricCard(
                    assetPath: 'assets/Plant Generation.png',
                    value: '82.58 %',
                    label: 'Plant Generation',
                  ),
                  _buildMetricCard(
                    assetPath: 'assets/Live PR.png',
                    value: '85.61 %',
                    label: 'Live PR',
                  ),
                  _buildMetricCard(
                    assetPath: 'assets/Cumulative PR.png',
                    value: '27.58 %',
                    label: 'Cumulative PR',
                  ),
                  _buildMetricCard(
                    assetPath: 'assets/Return PV(Till Today).png',
                    value: '10000 ৳',
                    label: 'Return PV(Till Today)',
                  ),
                  _buildMetricCard(
                    assetPath: 'assets/Total Energy.png',
                    value: '10000 kWh',
                    label: 'Total Energy',
                  ),
                ],
              ),
              const SizedBox(height: 16),

              SizedBox(
                height: 80,
                child: Stack(
                  children: [
                    // Base Layer (Gradient)
                    Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2E63F7), Color(0xFFB982D9)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Spacer to push content to the right
                          const Spacer(flex: 2),
                          // Right Side Content
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                                vertical: 8.0,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        currentState.timeRange,
                                        style: GoogleFonts.inter(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        'Time',
                                        style: GoogleFonts.inter(
                                          color: Colors.white70,
                                          fontSize: 8,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '15.20 w/m²',
                                        style: GoogleFonts.inter(
                                          color: Colors.white,
                                          fontSize: 12, // Reduced font size
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        'Effective Irradiation',
                                        style: GoogleFonts.inter(
                                          color: Colors.white70,
                                          fontSize: 8,
                                        ),
                                      ),
                                    ],
                                  ),
                                  _buildAssetImage(
                                    currentState.assetPath,
                                    width: 50,
                                    height: 50,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Overlay Layer (White)
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      width: MediaQuery.of(context).size.width * 0.38,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(2, 0),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '${currentState.temperature.toInt()}°C',
                                    style: GoogleFonts.inter(
                                      color: Colors.blue,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 0),
                                  Text(
                                    'Module\nTemperature',
                                    style: GoogleFonts.inter(
                                      color: Colors.grey,
                                      fontSize: 10,
                                      height: 1.0,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.visible,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 4),
                            CustomThermostat(
                              temperature: currentState.temperature,
                              width: 35,
                              height: 70,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildTableHeader(),
                    const Divider(height: 1),
                    _buildTableRow('AC Max Power', '1636.50 kW', '2121.88 kW'),
                    _buildTableRow(
                      'Net Energy',
                      '6439.16 kWh',
                      '4875.77 kWh',
                      backgroundColor: const Color(0xFFEEF3F9),
                    ),
                    _buildTableRow(
                      'Specific Yield',
                      '1.25 kWh/kWp',
                      '0.94 kWh/kWp',
                    ),
                    _buildTableRow(
                      'Net Energy',
                      '6439.16 kWh',
                      '4875.77 kWh',
                      backgroundColor: const Color(0xFFEEF3F9),
                    ),
                    _buildTableRow(
                      'Specific Yield',
                      '1.25 kWh/kWp',
                      '0.94 kWh/kWp',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    _buildAssetImage(
                      'assets/Total Num of PV Module.png',
                      width: 24,
                      height: 24,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Total Num of PV Module : ',
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.normal,
                                fontSize: 10,
                              ),
                            ),
                            TextSpan(
                              text: '  6372 pcs. (585 Wp each)',
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 4,
                children: [
                  _buildInfoCard(
                    'assets/Group 1000011062.png',
                    'Total AC Capacity',
                    '3000 KW',
                  ),
                  _buildInfoCard(
                    'assets/Total DC Capacity.png',
                    'Total DC Capacity',
                    '3.727 MWp',
                  ),
                  _buildInfoCard(
                    'assets/Date of Commissioning.png',
                    'Date of Commissioning',
                    '17/07/2024',
                  ),
                  _buildInfoCard(
                    'assets/Number of Inverter.png',
                    'Number of Inverter',
                    '30',
                  ),
                  _buildInfoCard(
                    'assets/Group 1000011062.png',
                    'Total AC Capacity',
                    '3000 KW',
                  ),
                  _buildInfoCard(
                    'assets/Total DC Capacity.png',
                    'Total DC Capacity',
                    '3.727 MWp',
                  ),
                ],
              ),
              const SizedBox(height: 16),

              _buildUnitCard('LT_01'),
              const SizedBox(height: 8),
              _buildUnitCard('LT_01'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard({
    required String assetPath,
    required String value,
    required String label,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildAssetImage(assetPath, width: 24, height: 24),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                Text(
                  label,
                  style: GoogleFonts.inter(color: Colors.grey, fontSize: 9),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          Expanded(child: SizedBox()),
          Expanded(
            child: Text(
              'Yesterday\'s Data',
              textAlign: TextAlign.right,
              style: GoogleFonts.inter(
                color: Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Today\'s Data',
              textAlign: TextAlign.right,
              style: GoogleFonts.inter(
                color: Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableRow(
    String label,
    String val1,
    String val2, {
    Color? backgroundColor,
  }) {
    return Container(
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: GoogleFonts.inter(color: Colors.black, fontSize: 12),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              val1,
              textAlign: TextAlign.right,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              val2,
              textAlign: TextAlign.right,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String assetPath, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: _buildAssetImage(assetPath, width: 20, height: 20),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(color: Colors.grey, fontSize: 10),
                ),
                Text(
                  value,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnitCard(String title) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Row(
                children: [
                  _buildAssetImage(
                    'assets/Asset 1 5.png',
                    width: 16,
                    height: 16,
                  ),
                  Text(
                    '495.505 kWp / 440 kW',
                    style: GoogleFonts.inter(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Divider(),
          Row(
            children: [
              Expanded(
                child: _buildUnitStat(
                  'assets/Group 1000011086.png',
                  'Lifetime Energy',
                  '352.96 MWh',
                  Colors.cyan,
                ),
              ),
              Expanded(
                child: _buildUnitStat(
                  'assets/Group 1000011031.png',
                  'Today Energy',
                  '273.69 kWh',
                  Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildUnitStat(
                  'assets/Group 1000010988.png',
                  'Prev. Meter Energy',
                  '0.00 MWh',
                  Colors.orangeAccent,
                ),
              ),
              Expanded(
                child: _buildUnitStat(
                  'assets/Group 1000010987.png',
                  'Live Power',
                  '352.96 MWh',
                  Colors.purple,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUnitStat(
    String assetPath,
    String label,
    String value,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: _buildAssetImage(assetPath, width: 20, height: 20),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(color: Colors.grey, fontSize: 10),
            ),
            Text(
              value,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
