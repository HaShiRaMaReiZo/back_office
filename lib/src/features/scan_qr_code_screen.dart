import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:flutter_barcode_scanner_plus/flutter_barcode_scanner_plus.dart';
import 'package:provider/provider.dart';

import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/features.dart';

// TODO : Need to refactor
class ScanQRCodeScreen extends StatefulWidget {
  static const routeName = '/scan-qr-code';

  @override
  _ScanQRCodeScreenState createState() => _ScanQRCodeScreenState();
}

class _ScanQRCodeScreenState extends State<ScanQRCodeScreen> {
  bool _isLoading = false;
  String qrCodeScanResResult = '';

  Future<Map<String, dynamic>>? futureContractInfo;
  Map<String, dynamic>? contractInfo;

  Future scanCode() async {
    try {
      String qrCodeScanRes = await FlutterBarcodeScanner.scanBarcode(
          '#ff6666', 'Cancel', false, ScanMode.QR);
      setState(() {
        qrCodeScanResResult = qrCodeScanRes;
        if (qrCodeScanResResult != '' && qrCodeScanResResult != "-1") {
          _getContractInfo(int.parse(qrCodeScanResResult));
        }
      });
    } catch (e) {
      setState(() => qrCodeScanResResult = 'Unknown error: $e');
    }
    print('qrCodeScanResResult $qrCodeScanResResult');
  }

  Future<void> _getContractInfo(int contractSequence) async {
    setState(() {
      _isLoading = true;
    });

    try {
      futureContractInfo =
          await Provider.of<ContractProvider>(context, listen: false)
              .getContractInfoForBOApp(0, contractSequence)
              .then((value) {
        setState(() {
          contractInfo =
              Provider.of<ContractProvider>(context, listen: false).item;
          print('contractInfo $contractInfo');
          _isLoading = false;
        });
        return null;
      });
    } catch (error) {
      print(error.toString());
      _isLoading = false;
    }

    setState(() {
      _isLoading = false;
    });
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
        appBar: simpleToolBar(title: 'SCAN OR CODE'),
        body: ModalProgressHUD(
          inAsyncCall: _isLoading,
          opacity: 0.5,
          progressIndicator: CircularProgressIndicator(
            valueColor: new AlwaysStoppedAnimation<Color>(
                context.getColorScheme().secondary),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(12, 10, 12, 5),
            child: Column(
              children: <Widget>[
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.black45),
                        borderRadius: BorderRadius.circular(8.0)),
                    child: SingleChildScrollView(
                      child: Column(
                        children: <Widget>[
                          Text('SCANNING RESULT',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              )),
                          SizedBox(
                            height: 15,
                          ),
                          qrCodeScanResResult == ''
                              ? Text(
                                  "Press SCAN button to start scanning QR Code!",
                                  style: TextStyle(fontSize: 16),
                                  textAlign: TextAlign.center,
                                )
                              : SizedBox(),
                          qrCodeScanResResult == '-1'
                              ? Text(
                                  "There is no scanning result. \n\nPLEASE TRY AGAIN!",
                                  style: TextStyle(color: Colors.red),
                                  textAlign: TextAlign.center,
                                )
                              : SizedBox(),
                          qrCodeScanResResult != '' &&
                                  qrCodeScanResResult != '-1'
                              ? Container(
                                  child: Column(
                                    children: <Widget>[
                                      Text(
                                        'QR CODE NO',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        qrCodeScanResResult,
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.red),
                                      ),
                                      SizedBox(
                                        height: 15,
                                      ),
                                      contractInfo == null || contractInfo == {}
                                          ? Text(
                                              "Cannot find any contract belongs to this QR Code No. \n\nPLEASE TRY AGAIN!",
                                              style:
                                                  TextStyle(color: Colors.red),
                                              textAlign: TextAlign.center,
                                            )
                                          : Column(
                                              children: <Widget>[
                                                Text(
                                                  'CONTRACT NO',
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  contractInfo!['contractNo'],
                                                  style:
                                                      TextStyle(fontSize: 16),
                                                ),
                                                SizedBox(
                                                  height: 15,
                                                ),
                                                Text(
                                                  'CONTRACT STATUS',
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  contractInfo!['statusName'],
                                                  style:
                                                      TextStyle(fontSize: 16),
                                                ),
                                                SizedBox(
                                                  height: 15,
                                                ),
                                                Text(
                                                  'ENGINE NO',
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  contractInfo!['engineNo'],
                                                  style:
                                                      TextStyle(fontSize: 16),
                                                ),
                                                SizedBox(
                                                  height: 15,
                                                ),
                                                Text(
                                                  'CHASSIS NO',
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  contractInfo!['chassisNo'],
                                                  style:
                                                      TextStyle(fontSize: 16),
                                                ),
                                                SizedBox(
                                                  height: 15,
                                                ),
                                                Text(
                                                  'MERCHANT NAME',
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  contractInfo!['merchantName'],
                                                  style:
                                                      TextStyle(fontSize: 16),
                                                ),
                                                SizedBox(
                                                  height: 25,
                                                ),
                                                Divider(),
                                                SizedBox(
                                                  height: 25,
                                                ),
                                                ElevatedButton.icon(
                                                    onPressed: () {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              UpdateOwnerBookScreen(
                                                            initialContractId:
                                                                contractInfo![
                                                                    'contractId'],

                                                            selectedAction:
                                                                'update',
                                                            // screenName:
                                                            //     'scanQRCode',
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                    icon:
                                                        Icon(Icons.arrow_right),
                                                    label: Text(
                                                        'UPDATE OWNER BOOK'))
                                              ],
                                            ),
                                    ],
                                  ),
                                )
                              : SizedBox(),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 30,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text("Copyright @ 2020 Rent 2 Own Myanmar",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey)),
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: 'Scan',
          child: Icon(Icons.scanner),
          onPressed: scanCode,
        ),
      ),
    );
  }
}
