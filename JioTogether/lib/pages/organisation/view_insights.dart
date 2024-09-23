import 'dart:convert';
import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class ViewInsightsPage extends StatefulWidget {
  final Map<String, dynamic> stats;
  final Map<String, dynamic> legend;
  final String wordcloud;

  const ViewInsightsPage({
    super.key,
    required this.stats,
    required this.legend,
    required this.wordcloud,
  });

  @override
  State<ViewInsightsPage> createState() {
    return _ViewInsightsPageState();
  }
}

class _ViewInsightsPageState extends State<ViewInsightsPage> {
  String currdate = "";
  Uint8List? wordcloudBytes;
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    String? userId = await getUserId();

    if (userId == null) {
      // Navigate to the LoginPage and clear the navigation stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    }

    DateFormat formatter = DateFormat('dd-MM-yyyy');
    setState(() {
      currdate = formatter.format(DateTime.now());
      // Convert wordcloud base64 to image
      wordcloudBytes = base64.decode(widget.wordcloud);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Home"),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF6F5F8), Color(0xFFD6E7EB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              textAlign: TextAlign.start,
              "View Insights - $currdate",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            // Display the stats
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.only(top: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Word cloud
                      Text(
                        "Word Cloud",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 28,
                            ),
                      ),
                      Text(
                        "Popular tags in activities",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).primaryColor,
                              fontSize: 16.0,
                              fontStyle: FontStyle.italic,
                            ),
                      ),
                      wordcloudBytes == null
                          ? const CircularProgressIndicator()
                          : Container(
                              margin: const EdgeInsets.only(top: 10.0),
                              child: Image.memory(wordcloudBytes!),
                            ),
                      const SizedBox(height: 32.0),
                      Text(
                        "Statistics",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 28,
                            ),
                      ),
                      const SizedBox(height: 16.0),
                      Text(
                        "All Activities",
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16.0),
                      DataTable(
                        headingRowHeight: 0,
                        columns: const [
                          DataColumn(
                            label: SizedBox.shrink(),
                          ),
                          DataColumn(label: SizedBox.shrink()),
                        ],
                        rows: [
                          DataRow(cells: [
                            DataCell(Text(
                              'Count',
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(
                              Text(
                                '${widget.stats['all']['count']}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Participation Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['all']['participation_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Attendance Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['all']['attendance_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'No Show Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['all']['no_show_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Volunteer Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['all']['volunteer_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Volunteer Attendance Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['all']['volunteer_attendance_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Volunteer No Show Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['all']['volunteer_no_show_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(Text(
                              'Rating',
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(
                              Text(
                                '${widget.stats['all']['rating']}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(Text(
                              'Duration',
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(
                              Text(
                                '${widget.stats['all']['duration']}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                        ],
                      ),
                      const SizedBox(height: 32.0),
                      Text(
                        "Popular Activities",
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16.0),
                      DataTable(
                        headingRowHeight: 0,
                        columns: const [
                          DataColumn(label: SizedBox.shrink()),
                          DataColumn(label: SizedBox.shrink()),
                        ],
                        rows: [
                          DataRow(cells: [
                            DataCell(Text(
                              'Count',
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(
                              Text(
                                '${widget.stats['popular']['count']}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Participation Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['popular']['participation_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Attendance Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['popular']['attendance_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'No Show Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['popular']['no_show_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Volunteer Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['popular']['volunteer_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Volunteer Attendance Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['popular']['volunteer_attendance_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Volunteer No Show Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['popular']['volunteer_no_show_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(Text(
                              'Rating',
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(
                              Text(
                                '${widget.stats['popular']['rating']}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(Text(
                              'Duration',
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(
                              Text(
                                '${widget.stats['popular']['duration']}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                        ],
                      ),
                      const SizedBox(height: 32.0),
                      Text(
                        "Top Activities",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16.0),
                      DataTable(
                        headingRowHeight: 0,
                        columns: const [
                          DataColumn(label: SizedBox.shrink()),
                          DataColumn(label: SizedBox.shrink()),
                        ],
                        rows: [
                          DataRow(cells: [
                            DataCell(Text(
                              'Count',
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(
                              Text(
                                '${widget.stats['top_rated']['count']}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Participation Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['top_rated']['participation_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Attendance Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['top_rated']['attendance_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'No Show Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['top_rated']['no_show_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Volunteer Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['top_rated']['volunteer_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Volunteer Attendance Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['top_rated']['volunteer_attendance_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(
                              Text(
                                'Volunteer No Show Rate',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            DataCell(
                              Text(
                                '${widget.stats['top_rated']['volunteer_no_show_rate']}%',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(Text(
                              'Rating',
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(
                              Text(
                                '${widget.stats['top_rated']['rating']}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                          DataRow(cells: [
                            DataCell(Text(
                              'Duration',
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(
                              Text(
                                '${widget.stats['top_rated']['duration']}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ]),
                        ],
                      ),
                      const SizedBox(height: 32.0),
                      Text(
                        "Legend",
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).primaryColor,
                              fontStyle: FontStyle.italic,
                              fontSize: 22,
                            ),
                      ),
                      const SizedBox(height: 16.0),
                      DataTable(
                        headingRowHeight: 0,
                        dataRowMinHeight: 56,
                        dataRowMaxHeight: 108,
                        columns: const [
                          DataColumn(
                            label: SizedBox.shrink(),
                          ),
                          DataColumn(label: SizedBox.shrink()),
                        ],
                        rows: widget.legend.entries.map((entry) {
                          return DataRow(cells: [
                            DataCell(Text(
                              entry.key,
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                            DataCell(Text(
                              entry.value,
                              style: Theme.of(context).textTheme.bodySmall,
                            )),
                          ]);
                        }).toList(),
                      ),
                      const SizedBox(height: 58.0),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
