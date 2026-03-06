import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/widgets/location/show_location_permission_required.dart';
import 'package:back_officemape/src/features/features.dart';
import 'package:back_officemape/src/features/owner_book/update/models/owner_book_data_state.dart';
import 'package:back_officemape/src/features/owner_book/update/models/owner_book_update_state.dart';
import 'package:back_officemape/src/features/owner_book/update/update_owner_book_view_model.dart';
import 'package:back_officemape/src/features/owner_book/update/widget/owner_book_images_view.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

class UpdateOwnerBookScreen extends StatefulWidget {
  final int initialContractId;
  final String? selectedAction;

  UpdateOwnerBookScreen({
    Key? key,
    required this.initialContractId,
    this.selectedAction = "update",
  }) : super(key: key);

  @override
  _UpdateOwnerBookScreenState createState() => _UpdateOwnerBookScreenState();
}

class _UpdateOwnerBookScreenState extends State<UpdateOwnerBookScreen>
    with SingleTickerProviderStateMixin {
  // final _refreshKey = new GlobalKey<RefreshIndicatorState>();

  List<Tab> _tabs = <Tab>[
    Tab(text: 'Update'),
    Tab(text: 'Upload'),
  ];
  int _selectedIndex = 0;
  late TabController _tabController;

  void _loadObStatus() async {
    // final prefs = await SharedPreferences.getInstance();
    // Map<String, dynamic> currentUserData =
    //     json.decode(prefs.getString('r2oBOAppData'));
    // print('currentUserData ${currentUserData.toString()}');
    // if ((currentUserData["userId"] == 1 ||
    //     currentUserData["userId"] == 134 ||
    //     currentUserData["userId"] == 849)) {
    //   obStatuses.add({'code': 'pos-close', 'name': 'POS Close'});
    //   obStatuses.add({'code': 'collection', 'name': 'Collection'});
    // }
  }

  @override
  void initState() {
    super.initState();
    LocationHelper.requestPermission(
      onGranted: () => {},
      onNotGranted: () => showLocationPermissionRequired(context),
    );

    _tabController = TabController(vsync: this, length: _tabs.length);
    _tabController.addListener(() {
      setState(() {
        _selectedIndex = _tabController.index;
      });
      print("Selected Index: " + _tabController.index.toString());
    });

    // WidgetsBinding.instance
    //     .addPostFrameCallback((_) => _refreshKey.currentState?.show());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<UpdateOwnerBookViewModel>(
        create: (context) => UpdateOwnerBookViewModel(
              context.read(),
              contractRepo: context.read(),
              contractId: widget.initialContractId,
            ),
        child:
            Consumer<UpdateOwnerBookViewModel>(builder: (context, vm, child) {
          Future.delayed(Duration.zero, () {
            vm.dataState.maybeWhen(
                error: (msg, err) {
                  final errorMessage =
                      err != null ? context.l10nErrorMessage(err) : msg;
                  context.showErrorDialog(errorMessage, onClosePressed: () {
                    vm.clear();
                    Navigator.pop(context);
                  });
                },
                orElse: () {});
            vm.submitState.maybeWhen(
              error: (msg) =>
                  context.showErrorDialog(msg, onClosePressed: vm.clear),
              success: (msg) => context.showMessageDialog(
                  message: msg,
                  onClosePressed: () {
                    vm.clear();
                  }),
              orElse: () {},
            );
          });

          return WorkLayout(
            isBusy: vm.dataState is OwnerBookDataStateBusy ||
                vm.submitState is OwnerBookUpdateStateBusy,
            appBar: AppBar(
              title: Text('Update Owner Book '),
              bottom: TabBar(
                controller: _tabController,
                tabs: _tabs,
                indicatorColor: context.getColorScheme().secondary,
              ),
            ),
            child: Padding(
              padding: kPadding12,
              child: Column(
                children: [
                  Expanded(
                    child: TabBarView(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _tabController,
                      children: [
                        if (vm.data?.contract != null) ...[
                          SingleChildScrollView(
                            physics: AlwaysScrollableScrollPhysics(),
                            child: Column(
                              children: [
                                ContractPreviewCard(vm.data!.contract!),
                                kSpaceVertical4,
                                OwnerBookPreviewCard(
                                    vm.data!.contract!, widget.selectedAction!,
                                    onCallBack: (_) {
                                  vm.getData();
                                })
                              ],
                            ),
                          ),
                          SingleChildScrollView(
                            child: OwnerBookImagesView(vm),
                          )
                        ],
                      ],
                    ),
                  ),
                  CopyrightNotice(),
                ],
              ),
            ),
          );
        }));
  }
}
