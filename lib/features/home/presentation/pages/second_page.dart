import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  int _selectedTab = 0;
  bool _isSourceSelected = true;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          '2nd Page',
          style: GoogleFonts.inter(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Image.asset('assets/bell.png', width: 24, height: 24),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00C0E8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '1st Page Navigate',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 14,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                width: 312,
                height: 537,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                ),
                child: Column(
                  children: [
                    // Custom Tab Bar
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        border: Border(
                          bottom: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                      child: Row(
                        children: [
                          _buildTabItem('Summery', 0),
                          _buildTabItem('SLD', 1),
                          _buildTabItem('Data', 2),
                        ],
                      ),
                    ),

                    // Electricity Section
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 2.0),
                      child: Text(
                        'Electricity',
                        style: GoogleFonts.inter(
                          color: Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Container(
                      width: 296,
                      height: 1,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Circular Chart
                    SizedBox(
                      height: 160,
                      width: 160,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 140,
                            height: 140,
                            child: CircularProgressIndicator(
                              value: 0.75,
                              strokeWidth: 20,
                              backgroundColor: const Color(0xFFE0F2F1),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF0096FF),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Total Power',
                                style: GoogleFonts.inter(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  height: 1.0,
                                  letterSpacing: 0.0,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '5.53 kw',
                                style: GoogleFonts.inter(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Source/Load Toggle
                    Container(
                      width: 254,
                      height: 32,
                      margin: const EdgeInsets.symmetric(horizontal: 32),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => _isSourceSelected = true),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: _isSourceSelected
                                      ? const Color(0xFF0096FF)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Text(
                                  'Source',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    color: _isSourceSelected
                                        ? Colors.white
                                        : Colors.grey,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => _isSourceSelected = false),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: !_isSourceSelected
                                      ? const Color(0xFF0096FF)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Text(
                                  'Load',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    color: !_isSourceSelected
                                        ? Colors.white
                                        : Colors.grey,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 296,
                      height: 1,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    // Data List
                    Expanded(
                      child: RawScrollbar(
                        thumbVisibility: true,
                        trackVisibility: true,
                        trackColor: const Color(0xFFE0E0E0),
                        trackRadius: const Radius.circular(10),
                        controller: _scrollController,
                        thumbColor: const Color(0xFF0057FF),
                        thickness: 6,
                        radius: const Radius.circular(10),
                        minThumbLength: 30,
                        mainAxisMargin: 100,
                        padding: const EdgeInsets.only(left: 10),
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(8, 8, 10, 8),
                            child: Column(
                              children: [
                                _buildDataCard(
                                  imagePath: 'assets/solar-cell_5575136 1.png',
                                  title: 'Data View',
                                  status: 'Active',
                                  statusColor: Colors.blue,
                                  data1: '55505.63',
                                  data2: '58805.63',
                                  iconBgColor: Colors.blue.shade100,
                                  iconColor: Colors.blue,
                                ),
                                const SizedBox(height: 8),
                                _buildDataCard(
                                  imagePath: 'assets/Asset 2@4x-8 3.png',
                                  title: 'Data Type 2',
                                  status: 'Active',
                                  statusColor: Colors.blue,
                                  data1: '55505.63',
                                  data2: '58805.63',
                                  iconBgColor: Colors.orange.shade100,
                                  iconColor: Colors.orange,
                                ),
                                const SizedBox(height: 8),
                                _buildDataCard(
                                  imagePath: 'assets/power_15679163 1.png',
                                  title: 'Data Type 3',
                                  status: 'Inactive',
                                  statusColor: Colors.red,
                                  data1: '55505.63',
                                  data2: '58805.63',
                                  iconBgColor: Colors.blue.shade100,
                                  iconColor: Colors.blue,
                                ),
                                const SizedBox(height: 8),
                                _buildDataCard(
                                  imagePath: 'assets/power_15679163 1.png',
                                  title: 'Data Type 3',
                                  status: 'Inactive',
                                  statusColor: Colors.red,
                                  data1: '55505.63',
                                  data2: '58805.63',
                                  iconBgColor: Colors.blue.shade100,
                                  iconColor: Colors.blue,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Action Grid
            Padding(
              padding: const EdgeInsets.fromLTRB(24.0, 0, 24.0, 16.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 3,
                children: [
                  _buildActionBtn(
                    'Analysis Pro',
                    'assets/chart_490605.png',
                    Colors.orange,
                  ),
                  _buildActionBtn(
                    'G. Generator',
                    'assets/generator_8789846.png',
                    Colors.yellow.shade700,
                  ),
                  _buildActionBtn(
                    'Plant Summery',
                    'assets/charge_7345374 1.png',
                    Colors.orange,
                  ),
                  _buildActionBtn(
                    'Natural Gas',
                    'assets/fire_3900509 1.png',
                    Colors.red,
                  ),
                  _buildActionBtn(
                    'D. Generator',
                    'assets/generator_8789846.png',
                    Colors.brown,
                  ),
                  _buildActionBtn(
                    'Water Process',
                    'assets/faucet_1078798.png',
                    Colors.blue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(String title, int index) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF0096FF) : Colors.transparent,
            borderRadius: isSelected
                ? BorderRadius.only(
                    topLeft: index == 0
                        ? const Radius.circular(15)
                        : Radius.zero,
                    topRight: index == 2
                        ? const Radius.circular(15)
                        : Radius.zero,
                  )
                : null,
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: isSelected ? Colors.white : Colors.grey,
              fontWeight: FontWeight.w400,
              fontSize: 14, // Reduced font size
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDataCard({
    required String imagePath,
    required String title,
    required String status,
    required Color statusColor,
    required String data1,
    required String data2,
    required Color iconBgColor,
    required Color iconColor,
  }) {
    return Container(
      width: 288,
      height: 71,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE5F4FE),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            child: Image.asset(
              imagePath,
              width: 24,
              height: 24,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 6.0,
                vertical: 2.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: iconColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          title,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '($status)',
                        style: GoogleFonts.inter(
                          color: statusColor,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Data 1    : $data1',
                    style: GoogleFonts.inter(color: Colors.grey, fontSize: 12),
                  ),
                  Text(
                    'Data 2    : $data2',
                    style: GoogleFonts.inter(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 15),
        ],
      ),
    );
  }

  Widget _buildActionBtn(String title, String imagePath, Color iconColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Image.asset(imagePath, width: 24, height: 24, fit: BoxFit.contain),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
