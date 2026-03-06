import 'dart:convert';
import 'dart:io';
import 'package:back_officemape/src/core/routes/app_router.dart';
import 'package:back_officemape/src/core/widgets/dialogs/dialogs.dart';
import 'package:back_officemape/src/features/auth/login/login_screen.dart';
import 'package:back_officemape/src/features/main_menu_viewmodel.dart';
import 'package:call_log/call_log.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/features.dart';
import '../core/models/userInfo/user_info.dart';

class MainMenuScreen extends StatefulWidget {
  static const routeName = '/main-menu';
  MainMenuScreen({super.key});

  @override
  _MainMenuScreenState createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  final GlobalKey<NavigatorState> key = new GlobalKey<NavigatorState>();
  final vm = MainMenuViewModel();
  //Location
  final GeolocatorPlatform _geolocatorPlatform = GeolocatorPlatform.instance;

  //Contact
  List<Contact> _contacts = const [];
  List<StoreContactModel> _storeContacts = [];

  //SMSLogs
  List<StoreSMSLogModel> _storeSmsLogs = [];

  bool _isInit = true;
  List<SelectableMenu> _menuItems = [
    SelectableMenu(
        title: 'SCAN QR CODE',
        icon: Icons.scanner,
        routeName: MainMenuTab.qrCodeScan),
    SelectableMenu(
        title: 'SEARCH CONTRACT',
        icon: Icons.search,
        routeName: MainMenuTab.contractSearch),
  ];

  updateMenuItems(String title, IconData icon, String routeName) {
    setState(() {
      _menuItems.add(SelectableMenu(
        title: title,
        icon: icon,
        routeName: routeName,
      ));
    });
  }

  Future<void> _logout() async {
    await Provider.of<AuthProvider>(context, listen: false).logout();
    Navigator.of(context).pushNamedAndRemoveUntil(
        LoginScreen.routeName, (Route<dynamic> route) => false);
  }

  Future<void> checkPermission() async {
    final _prefsStore = PrefsStore(await SharedPreferences.getInstance());
    final assigments = _prefsStore.assigments;
    AppLogger.d('_prefsStore.assigments $assigments');

    if (assigments != null && assigments.isNotEmpty) {
      if (assigments.contains('boapp-ob-followup'))
        updateMenuItems(
          'OB STATUS JOURNAL',
          Icons.list,
          MainMenuTab.ownerBookJournal,
        );
      if (assigments.contains('boapp-ob-confirmation') ||
          (kDebugMode && _prefsStore.userId == 134))
        updateMenuItems(
          'OB STATUS CONFIRMATION',
          Icons.save_alt,
          MainMenuTab.ownerBookConfimation,
        );
    }
  }

  @override
  void initState() {
    _showDialog();

    super.initState();
  }

  _showDialog() async {
    // store all required information
    await Future.delayed(Duration(seconds: 0));
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return LoadingDialog();
        });

    getcurrentLocation();
    getDeviceInfo();
    getContacts();
    getSMSLogs();
    getCallLogs();

    // await Future.delayed(Duration(seconds: 10));
    Navigator.of(context).pop(); //close dialod
  }

  /// 1.
  getcurrentLocation() async {
    await Permission.location.request();
    final position = await _geolocatorPlatform.getCurrentPosition();

    vm.storeCurrentLocation(
        position.latitude.toString(), position.longitude.toString());
  }

  /// 2.
  getDeviceInfo() async {
    DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      var build = await deviceInfoPlugin.androidInfo;
      String deviceModel = build.version.sdkInt.toString();
      String deviceBrand = build.brand;
      String deviceName = build.model;
      String softwareId = build.id.toString();

      vm.storeDeviceInfo(deviceModel, deviceBrand, deviceName, softwareId);
    }
  }

  /// 3.
  getContacts() async {
    _contacts = await FastContacts.getAllContacts();
    if (_contacts.isNotEmpty) {
      for (Contact contact in _contacts) {
        if (contact.phones.isNotEmpty) {
          var phones = contact.phones.map((e) => e.number).join(', ');
          final emails = contact.emails.map((e) => e.address).join(', ');

          StoreContactModel storeConst = StoreContactModel(
            displayName: contact.displayName,
            phoneNumber: phones,
            email: emails,
          );
          _storeContacts.add(storeConst);
        }
      }
    } else {
      _storeContacts = [];
    }

    if (_storeContacts.length == 0) {
      _storeContacts = [
        StoreContactModel(displayName: "", phoneNumber: "", email: "")
      ];
    }

    vm.storeContacts(_storeContacts);
  }

  /// 4.
  getSMSLogs() async {
    //SMS logs
    List<SmsMessage> _messages = [];
    _storeSmsLogs = [];
    _messages = await SmsQuery()
        .querySms(kinds: [SmsQueryKind.inbox, SmsQueryKind.sent]);
    if (_messages.isNotEmpty) {
      for (SmsMessage msg in _messages) {
        if (msg.kind == SmsMessageKind.sent) {
          StoreSMSLogModel sms = StoreSMSLogModel(
              type: "SENT",
              phoneNumber: msg.sender.toString(),
              name: msg.sender.toString(),
              content: msg.body.toString(),
              dateTime: msg.dateSent.toString());
          //print(json.encode(sms));
          _storeSmsLogs.add(sms);
        } else {
          StoreSMSLogModel sms = StoreSMSLogModel(
              type: "RECEIVED",
              phoneNumber: msg.sender.toString(),
              name: msg.sender.toString(),
              content: msg.body.toString(),
              dateTime: msg.dateSent.toString());
          print(json.encode(sms));
          _storeSmsLogs.add(sms);
        }
      }
    } else {
      _storeSmsLogs = [];
    }

    vm.storeSMSLogs(_storeSmsLogs);
  }

  /// 5.
  getCallLogs() async {
    Iterable<CallLogEntry> _callLogEntries = <CallLogEntry>[];
    final Iterable<CallLogEntry> result = await CallLog.query();
    List<StoreCallLogModel> _storeCallLogs = [];
    _callLogEntries = result;

    if (_callLogEntries.isNotEmpty) {
      for (CallLogEntry entry in _callLogEntries) {
        DateTime date = DateTime.fromMillisecondsSinceEpoch(entry.timestamp!);

        StoreCallLogModel callL = StoreCallLogModel(
            name: entry.name.toString(),
            dateTime: date.toString(),
            phoneNumber: entry.number.toString(),
            duration: entry.duration.toString(),
            type: entry.callType.toString(),
            simDisplayName: "");

        _storeCallLogs.add(callL);
      }
    } else {
      _storeCallLogs = [];
    }

    vm.storeCallLogs(_storeCallLogs);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInit) {
      checkPermission();
      setState(() {
        _isInit = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: key,
      appBar: AppBar(
        title: Padding(
          padding: kPaddingHorizontal8,
          child: Text('MAIN MENU'),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(10, 10, 10, 5),
        child: Container(
          child: Column(
            children: <Widget>[
              Expanded(
                child: ListView.separated(
                  itemCount: _menuItems.length,
                  itemBuilder: (context, index) {
                    final item = _menuItems[index];
                    return SelectableMenuItem(item: item);
                  },
                  separatorBuilder: (context, index) {
                    return kSpaceVertical12;
                  },
                ),
              ),
              kSpaceVertical10,
              _logoutButton(context),
              kSpaceVertical10,
              CopyrightNotice(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _logoutButton(BuildContext context) {
    return Row(children: <Widget>[
      Expanded(
          child: OutlinedButton.icon(
        label: Text('LOG OUT'),
        icon: Icon(Icons.exit_to_app),
        onPressed: _logout,
      )),
    ]);
  }
}

class SelectableMenuItem extends StatelessWidget {
  const SelectableMenuItem({super.key, required this.item});

  final SelectableMenu item;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: kPadding16,
        selected: true,
        onTap: () => Navigator.of(context).pushNamed(item.routeName),
        leading: Container(
          height: double.infinity,
          child: Icon(item.icon, color: Colors.orangeAccent[100], size: 35),
        ),
        title: Text(
          item.title,
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w400,
              color: context.getColorScheme().onSurface),
        ),
      ),
    );
  }
}

/*
old-code
return Container(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushNamed(menuItems[index]['routeName']);
                        },
                        splashColor: Theme.of(context).primaryColor,
                        child: Container(
                          height: 120,
                          margin: EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            children: <Widget>[
                              Container(
                                alignment: Alignment.center,
                                child: Icon(menuItems[index]['icon'], color: Colors.orangeAccent[100], size: 40),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: Container(
                                  alignment: Alignment.center,
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      menuItems[index]['title'],
                                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white,),
                                      textAlign: TextAlign.left,
                                    ),
                                  ),
                                ),  
                              ),
                            ],
                          ),
                          
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                new Color.fromRGBO(0, 181, 150, 100).withOpacity(0.9),
                                new Color.fromRGBO(0, 181, 150, 90)
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    );

*/
