import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/routes/app_router.dart';
import 'package:back_officemape/src/features/features.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

// TODO : Need to refactor 
class SearchContractSreen extends StatefulWidget {
  @override
  _SearchContractSreenState createState() => _SearchContractSreenState();
}

class _SearchContractSreenState extends State<SearchContractSreen> {
  bool _isLoading = false;
  bool _isSearched = false;
  late Future<List<Map<String, dynamic>>>? futureSearchedContracts;
  List<Map<String, dynamic>> searchedContracts = [];

  // search field //
  final _qrCodeNoSearchFieldFocusNode = FocusNode();

  final _qrCodeNoSearchFieldController = TextEditingController();
  final _conractNoSearchFieldController = TextEditingController();
  final _customerNameSearchFieldController = TextEditingController();
  final _engineNoSearchFieldController = TextEditingController();
  final _chassisNoSearchFieldController = TextEditingController();

  Future<void> _getSearchedContracts(Map<String, dynamic> _condition) async {
    setState(() {
      _isLoading = true;
      _isSearched = true;
    });

    try {
      futureSearchedContracts =
          await Provider.of<ContractProvider>(context, listen: false)
              .getSearchedContractsForBOApp(_condition)
              .then((_) {
        setState(() {
          searchedContracts =
              Provider.of<ContractProvider>(context, listen: false).items;
        });
        return null;
      });
    } catch (error) {
      AppLogger.i('search contrach error : $error');
    }

    setState(() {
      _isLoading = false;
    });
  }

  void clearAllFields() {
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _qrCodeNoSearchFieldController.clear());
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _conractNoSearchFieldController.clear());
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => _customerNameSearchFieldController.clear());
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _engineNoSearchFieldController.clear());
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _chassisNoSearchFieldController.clear());
    setState(() {
      searchedContracts = [];
    });
    FocusScope.of(context).requestFocus(_qrCodeNoSearchFieldFocusNode);
  }

  void searchContract() {
    var _condition = {
      'qrCodeNo': _qrCodeNoSearchFieldController.text.trim(),
      'contractNo': _conractNoSearchFieldController.text.trim(),
      'customerName': _customerNameSearchFieldController.text.trim(),
      'engineNo': _engineNoSearchFieldController.text.trim(),
      'chassisNo': _chassisNoSearchFieldController.text.trim(),
    };

    if (_condition['qrCodeNo'] != "" ||
        _condition['contractNo'] != "" ||
        _condition['customerName'] != "" ||
        _condition['engineNo'] != "" ||
        _condition['chassisNo'] != "") {
      _getSearchedContracts(_condition);
    } else {
      context.showErrorDialog(
          'Please fill at least one criteria to start searching.');
    }
  }

  void dispose() {
    // search field //
    _qrCodeNoSearchFieldController.dispose();
    _conractNoSearchFieldController.dispose();
    _customerNameSearchFieldController.dispose();
    _engineNoSearchFieldController.dispose();
    _chassisNoSearchFieldController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_isLoading) {
          return (await showDialog(
            context: context,
            builder: (context) => new AlertDialog(
              title: new Text(
                'ALERT',
                style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold),
              ),
              content: new Text(
                  'Please be patient while the application is being processed...'),
              actions: <Widget>[
                new TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: new Text('OK',
                      style: TextStyle(color: Theme.of(context).primaryColor)),
                ),
              ],
            ),
          ));
        } else {
          return true;
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: simpleToolBar(title: 'SEARCH CONTRACT'),
        body: ModalProgressHUD(
          inAsyncCall: _isLoading,
          opacity: 0.5,
          progressIndicator: CircularProgressIndicator(
            valueColor: new AlwaysStoppedAnimation<Color>(
                context.getColorScheme().secondary),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(10, 10, 10, 5),
            child: Column(
              children: <Widget>[
                Container(
                  width: double.infinity,
                  child: SingleChildScrollView(
                    child: Column(
                      children: <Widget>[
                        SearchFieldWidget(
                            'QR Code No',
                            _qrCodeNoSearchFieldController,
                            _qrCodeNoSearchFieldFocusNode),
                        kSpaceVertical8,
                        SearchFieldWidget('Contract No',
                            _conractNoSearchFieldController, null),
                        kSpaceVertical8,
                        SearchFieldWidget('Customer Name',
                            _customerNameSearchFieldController, null),
                        kSpaceVertical8,
                        SearchFieldWidget(
                            'Engine No', _engineNoSearchFieldController, null),
                        kSpaceVertical8,
                        SearchFieldWidget('Chassis No',
                            _chassisNoSearchFieldController, null),
                        kSpaceVertical8,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            ElevatedButton.icon(
                                onPressed: clearAllFields,
                                icon: Icon(Icons.clear),
                                label: const Text('CLEAR')),
                            kSpaceHorizontal12,
                            ElevatedButton.icon(
                                onPressed: searchContract,
                                icon: Icon(Icons.search),
                                label: const Text('SEARCH')),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                kSpaceVertical10,
                _isSearched
                    ? Text(
                        'Total ${NumberFormat("#,###").format(searchedContracts.length)} contracts found with searched conditions.',
                        textAlign: TextAlign.center,
                      )
                    : SizedBox(),
                _isSearched ? Divider() : SizedBox(),
                Expanded(
                  child: ListView.builder(
                    itemCount: searchedContracts.length,
                    itemBuilder: (context, index) => Card(
                      child: ListTile(
                        contentPadding: kPadding16,
                        leading: CircleAvatar(
                          backgroundColor:
                              context.getColorScheme().secondaryContainer,
                          child: Text('${index + 1}'),
                        ),
                        title: Text(
                            '${searchedContracts[index]['customerFullName']}'),
                        subtitle: Text(
                            '${searchedContracts[index]['contractNo']} \n${searchedContracts[index]['contractDate']}'), //<--  DateFormat('dd/MM/yyyy')
                        trailing: Icon(Icons.keyboard_arrow_right),
                        selected: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => UpdateOwnerBookScreen(
                                      initialContractId:
                                          searchedContracts[index]
                                              ["contractId"],
                                      selectedAction: 'update',
                                      //screenName: "searchContract",
                                    ),
                                settings: RouteSettings(
                                    name: OwnerBookFunction.root)),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                CopyrightNotice(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
