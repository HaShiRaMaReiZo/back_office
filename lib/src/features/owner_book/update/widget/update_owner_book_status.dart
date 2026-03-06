import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/widgets/location/show_location_permission_required.dart';

import 'package:back_officemape/src/core/widgets/text_form_field/clearable_text_form_field.dart';
import 'package:back_officemape/src/core/widgets/text_form_field/date_picker_field.dart';
import 'package:back_officemape/src/core/widgets/text_form_field/phone_text_form_field.dart';
import 'package:back_officemape/src/core/widgets/text_form_field/text_area_field.dart';
import 'package:back_officemape/src/features/owner_book/update/signature/signature_screen.dart';
import 'package:back_officemape/src/features/owner_book/update/widget/update_owner_book_status_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UpdateOwnerBookStatus extends StatefulWidget {
  UpdateOwnerBookStatus({
    required this.data,
    this.action = "update",
    Key? key,
  }) : super(key: key);

  final OwnerBookData? data;
  final String action;

  @override
  State<UpdateOwnerBookStatus> createState() => _UpdateOwnerBookStatusState();
}

class _UpdateOwnerBookStatusState extends State<UpdateOwnerBookStatus> {
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    LocationHelper.requestPermission(
      onGranted: () => {},
      onNotGranted: () => showLocationPermissionRequired(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<UpdateOwnerBookStatusViewModel>(
      create: (context) => UpdateOwnerBookStatusViewModel(
        context.read(),
        data: widget.data,
        action: widget.action,
      ),
      child: Consumer<UpdateOwnerBookStatusViewModel>(
          builder: (context, vm, child) {
        Future.delayed(Duration.zero, () {
          vm.submitState.maybeWhen(
            error: (msg) =>
                context.showErrorDialog(msg, onClosePressed: vm.clear),
            success: (msg) {
              vm.clear();
              vm.onNextStep
                  ? Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SignatureScreen(
                            contractId: widget.data!.contractId,
                            phoneNo: vm.data!.merchantPhoneNo!),
                      ),
                    )
                  : Navigator.pop(context);
            },
            orElse: () {},
          );
        });

        return WorkLayout(
          isBusy: vm.isLoading,
          appBar: AppBar(title: Text('Update Owner Book Status')),
          child: Padding(
            padding: kPadding12,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  vm.data == null
                      ? Text(
                          'There is something wrong with owner-book data.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: context.getColorScheme().secondary,
                            fontSize: 16,
                          ),
                        )
                      : _ownerBookStatusView(context, vm),
                  CopyrightNotice(),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _ownerBookStatusView(
      BuildContext context, UpdateOwnerBookStatusViewModel vm) {
    return Card(
      child: Padding(
        padding: kPadding16,
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.always,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${vm.preStatus?.getName()} -> ${vm.data?.status.getName()}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: context.getColorScheme().secondary,
                  fontSize: 16,
                ),
              ),
              kSpaceVertical8,
              SelectedField<OBstatus>(
                title: 'Owner Book Status',
                labelParser: (item) => item.getName(),
                required: true,
                items: OBstatus.values.sublist(0, 4),
                selectedItem: vm.data!.status,
                onSelected: (value) => vm.onDataStateChanged(status: value),
              ),
              kSpaceVertical8,
              DatePickerField(
                labelText: 'Expiry Date',
                required: true,
                selectedDateTime: vm.data!.expiryDate,
                onConfirm: (dt) => vm.onDataStateChanged(date: dt),
              ),
              kSpaceVertical8,
              ClearableTextFormField(
                initialValue: vm.data!.plateNo,
                labelText: 'Plate Number',
                onChanged: (text) => vm.onDataStateChanged(plate: text),
                required: vm.data!.status.name != 'pos-close',
              ),
              kSpaceVertical8,
              PhoneTextFormField(
                initialValue: vm.data!.merchantPhoneNo,
                labelText: 'Merchant Phone Number',
                onChanged: (txt) => vm.onDataStateChanged(phone: txt),
                required: vm.onNextStep,
              ),
              kSpaceVertical8,
              TextAreaField(
                initialValue: vm.data!.remark,
                labelText: 'Remark',
                onChanged: (txt) => vm.onDataStateChanged(msg: txt),
              ),
              kSpaceVertical12,
              ElevatedButton(
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  if (_formKey.currentState!.validate()) {
                    context.showConfirmDialog(
                        message:
                            'Are you sure you want to update Owner Book Status for contract?',
                        title: 'Owner Book Status',
                        onConfirmPressed: () async {
                          final _currentLocation =
                              await LocationHelper.getCurrentLocation(context);
                          vm.updateStatus(
                            geoLatitude: _currentLocation['geoLatitude'],
                            geoLongitude: _currentLocation['geoLongitude'],
                            geoAddress: _currentLocation['geoAddress'],
                          );
                        });
                  }
                },
                child: Text(vm.onNextStep ? 'Next' : 'Done'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
