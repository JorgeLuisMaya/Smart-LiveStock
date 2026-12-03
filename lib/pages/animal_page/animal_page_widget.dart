import 'package:flutter/rendering.dart';
import 'package:smart_livestock/backend/supabase/database/database.dart';
import 'package:smart_livestock/pages/home_page/home_page_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'animal_page_model.dart';
export 'animal_page_model.dart';
import 'package:to_csv/to_csv.dart' as exportCSV;
import '/auth/base_auth_user_provider.dart';

class AnimalPageWidget extends StatefulWidget {
  const AnimalPageWidget({super.key});

  static String routeName = 'AnimalPage';
  static String routePath = '/animalPage';

  @override
  State<AnimalPageWidget> createState() => _AnimalPageWidgetState();
}

class _AnimalPageWidgetState extends State<AnimalPageWidget> {
  late AnimalPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final _future = SupaFlow.client
      .from('measurement_history')
      .select('*, stations(*)')
      .eq('station_id', station_num);

  List<List<String>> listOfLists = [];

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AnimalPageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.white,
        drawer: Container(      // Drawer that holds buttons that lead to other pages
          width: MediaQuery.sizeOf(context).width * 1.0,
          child: Drawer(
            elevation: 16.0,
            child: Container(
              width: 100.0,
              height: 100.0,
              decoration: BoxDecoration(
                color: Color(0xFF181818),
                borderRadius: BorderRadius.circular(0.0),
              ),
              child: ListView(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                children: [
                  Container(
                    width: 100.0,
                    height: 103.0,
                    decoration: BoxDecoration(
                      color: Color(0xFF181818),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              20.0, 0.0, 0.0, 0.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'assets/images/Logo5.png',
                              width: 200.0,
                              height: 200.0,
                              fit: BoxFit.scaleDown,
                              alignment: Alignment(0.0, 1.0),
                            ),
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(0.0, 1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 20.0, 0.0),
                            child: FlutterFlowIconButton(
                              borderRadius: 24.0,
                              buttonSize: 40.0,
                              fillColor: Color(0xFF181818),
                              hoverColor: Colors.white,
                              hoverIconColor: Colors.black,
                              icon: Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 24.0,
                              ),
                              onPressed: () async {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(      // Buttons inside drawer that go to a different page
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 40.0, 0.0, 0.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        Navigator.pop(context);

                        context.pushNamed(HomePageWidget.routeName);
                      },
                      child: Material(
                        color: Colors.transparent,
                        child: ListTile(
                          leading: Icon(
                            Icons.home_filled,
                            color: Colors.white,
                          ),
                          title: Text(
                            FFLocalizations.of(context).getText(
                              '5icp6od7' /* Home */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: 'Inter Tight',
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          trailing: Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.white,
                            size: 24.0,
                          ),
                          tileColor: Color(0xFF181818),
                          dense: false,
                          contentPadding: EdgeInsetsDirectional.fromSTEB(
                              12.0, 0.0, 12.0, 0.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0.0),
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      Navigator.pop(context);
                      
                      context.pushNamed(WormTestWidget.routeName);
                    },
                    child: Material(
                      color: Colors.transparent,
                      child: ListTile(
                        leading: Icon(
                          Icons.task,
                          color: Colors.white,
                        ),
                        title: Text(
                          FFLocalizations.of(context).getText(
                            'suinlmb5' /* Worm Test */,
                          ),
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    fontFamily: 'Inter Tight',
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                          size: 24.0,
                        ),
                        tileColor: Color(0xFF181818),
                        dense: false,
                        contentPadding: EdgeInsetsDirectional.fromSTEB(
                            12.0, 0.0, 12.0, 0.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      Navigator.pop(context);
                      
                      context.pushNamed(HomePageWidget.routeName);
                    },
                    child: Material(
                      color: Colors.transparent,
                      child: ListTile(
                        leading: Icon(
                          Icons.healing_rounded,
                          color: Colors.white,
                        ),
                        title: Text(
                          FFLocalizations.of(context).getText(
                            '3rzhis5k' /* Treatment */,
                          ),
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    fontFamily: 'Inter Tight',
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                          size: 24.0,
                        ),
                        tileColor: Color(0xFF181818),
                        dense: false,
                        contentPadding: EdgeInsetsDirectional.fromSTEB(
                            12.0, 0.0, 12.0, 0.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      Navigator.pop(context);
                      
                      context.pushNamed(FeedingWidget.routeName);
                    },
                    child: Material(
                      color: const Color.fromRGBO(0, 0, 0, 0),
                      child: ListTile(
                        leading: Icon(
                          Icons.food_bank,
                          color: Colors.white,
                        ),
                        title: Text(
                          FFLocalizations.of(context).getText(
                            'k9kzaizf' /* Feeding */,
                          ),
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    fontFamily: 'Inter Tight',
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                          size: 24.0,
                        ),
                        tileColor: Color(0xFF181818),
                        dense: false,
                        contentPadding: EdgeInsetsDirectional.fromSTEB(
                            12.0, 0.0, 12.0, 0.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      Navigator.pop(context);
                      
                      context.pushNamed(HomePageWidget.routeName);
                    },
                    child: Material(
                      color: Colors.transparent,
                      child: ListTile(
                        leading: Icon(
                          Icons.manage_search,
                          color: Colors.white,
                        ),
                        title: Text(
                          FFLocalizations.of(context).getText(
                            'v5bq0spj' /* Manage */,
                          ),
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    fontFamily: 'Inter Tight',
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                          size: 24.0,
                        ),
                        tileColor: Color(0xFF181818),
                        dense: false,
                        contentPadding: EdgeInsetsDirectional.fromSTEB(
                            12.0, 0.0, 12.0, 0.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      Navigator.pop(context);

                      if (!loggedIn) {
                        context.pushNamed(LoginPageWidget.routeName);
                      } else {
                        context.pushNamed(AccountPageWidget.routeName);
                      }
                    },
                    child: Material(
                      color: const Color.fromRGBO(0, 0, 0, 0),
                      child: ListTile(
                        leading: Icon(
                          loggedIn
                            ? Icons.person
                            : Icons.login,
                          color: Colors.white,
                        ),
                        title: Text(
                          loggedIn
                            ? 'Account'
                            : FFLocalizations.of(context).getText(
                                'n2slwazh' /* Sign In */,
                              ),
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    fontFamily: 'Inter Tight',
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                          size: 24.0,
                        ),
                        tileColor: Color(0xFF181818),
                        dense: false,
                        contentPadding: EdgeInsetsDirectional.fromSTEB(
                            12.0, 0.0, 12.0, 0.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      Navigator.pop(context);
                      
                      context.pushNamed(HomePageWidget.routeName);
                    },
                    child: Material(
                      color: Colors.transparent,
                      child: ListTile(
                        leading: Icon(
                          Icons.contact_page,
                          color: Colors.white,
                        ),
                        title: Text(
                          FFLocalizations.of(context).getText(
                            'dzl9kmdw' /* Contact Us */,
                          ),
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    fontFamily: 'Inter Tight',
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                          size: 24.0,
                        ),
                        tileColor: Color(0xFF181818),
                        dense: false,
                        contentPadding: EdgeInsetsDirectional.fromSTEB(
                            12.0, 0.0, 12.0, 0.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          title: Image.asset(
            'assets/images/Logo5.png',
            width: 200.0,
            height: 200.0,
            fit: BoxFit.scaleDown,
            alignment: Alignment.center,
            // alignment: Alignment(0.0, 1.0),
          ),
          centerTitle: true,
          actions: [
            IconButton(     // Download CSV button
              icon: Image.asset(
                'assets/images/downloadCsv.png',
                width: 200.0,
                height: 200.0,
                fit: BoxFit.scaleDown,
                alignment: Alignment.center,
              ),
              onPressed: () {
                List<String> header = [];
                header.add('Measurement ID');
                header.add('Station ID');
                header.add('Measurement (lb)');
                header.add('Weight Change (lb)');
                header.add('Battery %');
                header.add('Possible Drinking Event');
                header.add('Possible Refill Event');
                header.add('Time');

                // if (loggedIn) {
                  exportCSV.myCSV(
                    header, 
                    listOfLists,
                    setHeadersInFirstRow:true,
                    includeNoRow: true, 
                    sharing: false,
                    fileName: "measurementsCSV",
                  );
                // }
              },
              iconSize: 45,
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Search Bar
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: TextField(
                    controller: _model.searchController,
                    focusNode: _model.searchFocusNode,
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: Icon(Icons.search),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 15),
                    ),
                    onSubmitted: (value) {
                      // TODO: Implement search logic
                      print("Searching for $value");
                    },
                  ),
                ),

                SizedBox(height: 30),

                /// ///////////////////////////////////////
                ///
                /// Table for the stations
                ///
                /// ///////////////////////////////////////
                Expanded(
                  child: FutureBuilder(
                    future: _future,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Center(child: Text('Error loading measurements: ${snapshot.error}'));
                      }
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final measurements = snapshot.data!;

                      listOfLists = [];     // data that will be saved in the csv
                      for (final measurement_i in measurements) {
                        List<String> data = [
                          measurement_i['measurement_id'].toString(),
                          measurement_i['station_id'].toString(),
                          measurement_i['measurement'].toString(),
                          measurement_i['weight_change'].toString(),
                          measurement_i['battery'].toString(),
                          measurement_i['possible_drinking_event'].toString(),
                          measurement_i['possible_refill_event'].toString(),
                          measurement_i['time'].toString(),
                        ];
                        listOfLists.add(data);
                      }

                      // if (!loggedIn) {
                      //   return Center(child: Text('User needs to be logged in to view the table and download the CSV.'));
                      // }
                      if (measurements.length == 0) {
                        return Center(child: Text('Table is empty or cannot be accessed.'));
                      }
                      return Scrollbar (
                        child: SingleChildScrollView(     // The full table
                          scrollDirection: Axis.vertical,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Padding (
                              padding: const EdgeInsets.all(15),
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minWidth: MediaQuery.sizeOf(context).width * 0.9,
                                ),
                                child: Table (
                                  columnWidths: const {
                                   0: IntrinsicColumnWidth(),
                                   1: IntrinsicColumnWidth(),
                                   2: IntrinsicColumnWidth(),
                                   3: IntrinsicColumnWidth(),
                                   4: IntrinsicColumnWidth(),
                                   5: IntrinsicColumnWidth(),
                                   6: IntrinsicColumnWidth(),
                                   7: IntrinsicColumnWidth(),
                                  },
                                  border: TableBorder.all(color: Colors.black),
                                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                                  children: [
                                    const TableRow(
                                      decoration: BoxDecoration(
                                        color: Color.fromARGB(255, 163, 197, 255),
                                      ),
                                      children: [     // The header for each column in the table
                                        TableCell (
                                          verticalAlignment: TableCellVerticalAlignment.middle,
                                          child: Padding (
                                            padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                            child: Text('Measurement ID'),
                                          )
                                        ),
                                        TableCell (
                                          verticalAlignment: TableCellVerticalAlignment.middle,
                                          child: Padding (
                                            padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                            child: Text('Station ID'),
                                          )
                                        ),
                                        TableCell (
                                          verticalAlignment: TableCellVerticalAlignment.middle,
                                          child: Padding (
                                            padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                            child: Text('Measurement (lb)'),
                                          )
                                        ),
                                        TableCell (
                                          verticalAlignment: TableCellVerticalAlignment.middle,
                                          child: Padding (
                                            padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                            child: Text('Weight Change (lb)'),
                                          )
                                        ),
                                        TableCell (
                                          verticalAlignment: TableCellVerticalAlignment.middle,
                                          child: Padding (
                                            padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                            child: Text('Battery %'),
                                          )
                                        ),
                                        TableCell (
                                          verticalAlignment: TableCellVerticalAlignment.middle,
                                          child: Padding (
                                            padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                            child: Text('Possible Drinking Event'),
                                          )
                                        ),
                                        TableCell (
                                          verticalAlignment: TableCellVerticalAlignment.middle,
                                          child: Padding (
                                            padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                            child: Text('Possible Refill Event'),
                                          )
                                        ),
                                        TableCell (
                                          verticalAlignment: TableCellVerticalAlignment.middle,
                                          child: Padding (
                                            padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                            child: Text('Time'),
                                          )
                                        ),
                                      ]
                                    ),
                                    ...List.generate(     // The data for the tables
                                      measurements.length, 
                                      (index) {
                                        final measurement = measurements[index];
                                        return TableRow (
                                          children: [
                                            TableCell (
                                              verticalAlignment: TableCellVerticalAlignment.middle,
                                              child: Padding (
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                                child: Text(measurement['measurement_id'].toString(),)
                                              )
                                            ),
                                            TableCell (
                                              verticalAlignment: TableCellVerticalAlignment.middle,
                                              child: Padding (
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                                child: Text(measurement['station_id'].toString())
                                              )
                                            ),
                                            TableCell (
                                              verticalAlignment: TableCellVerticalAlignment.middle,
                                              child: Padding (
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                                child: Text(measurement['measurement'].toString())
                                              )
                                            ),
                                            TableCell (
                                              verticalAlignment: TableCellVerticalAlignment.middle,
                                              child: Padding (
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                                child: Text(measurement['weight_change'].toString())
                                              )
                                            ),
                                            TableCell (
                                              verticalAlignment: TableCellVerticalAlignment.middle,
                                              child: Padding (
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                                child: Text(measurement['battery'].toString())
                                              )
                                            ),
                                            TableCell (
                                              verticalAlignment: TableCellVerticalAlignment.middle,
                                              child: Padding (
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                                child: Text(measurement['possible_drinking_event'].toString())
                                              )
                                            ),
                                            TableCell (
                                              verticalAlignment: TableCellVerticalAlignment.middle,
                                              child: Padding (
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                                child: Text(measurement['possible_refill_event'].toString())
                                              )
                                            ),
                                            TableCell (
                                              verticalAlignment: TableCellVerticalAlignment.middle,
                                              child: Padding (
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 10,
                                                ),
                                                child: Text(measurement['time'].toString())
                                              )
                                            ),
                                          ]
                                        );
                                      }
                                    )
                                  ]
                                )
                              ),
                            ),
                          )
                        )
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
