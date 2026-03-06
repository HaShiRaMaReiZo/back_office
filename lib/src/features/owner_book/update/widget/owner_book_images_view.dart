import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/owner_book/update/update_owner_book_view_model.dart';
import 'package:flutter/material.dart';

class OwnerBookImagesView extends StatelessWidget {
  const OwnerBookImagesView(
    this.vm, {
    Key? key,
  }) : super(key: key);

  final UpdateOwnerBookViewModel vm;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: kPadding16,
        child: Column(children: <Widget>[
          Text(
            'Update Owner Book Picture',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: context.getColorScheme().secondary,
              fontSize: 16,
            ),
          ),
          kSpaceVertical8,
          ImageInputWidget(
              onSelectImage: (img) => vm.onImagePicked(img),
              fileTitle: "Page-1",
              pickedFile: vm.imageFront,
              fileUrl: vm.data?.contract?.ownerBookPathPage1),
          kSpaceVertical10,
          ImageInputWidget(
              onSelectImage: (img) => vm.onImagePicked(img, isFront: false),
              fileTitle: "Page-2",
              pickedFile: vm.imageBack,
              fileUrl: vm.data?.contract?.ownerBookPathPage2),
          kSpaceVertical12,
          Row(children: <Widget>[
            Expanded(
                child: ElevatedButton(
              child: const Text('Save'),
              onPressed: vm.enableImageUpload
                  ? () {
                      context.showConfirmDialog(
                          message:
                              'Are you sure you want to upload the Owner Book\'s photos?',
                          type: LogType.confirm,
                          title: 'Upload OB pictures',
                          onConfirmPressed: () => vm.uploadImages());
                    }
                  : null,
            ))
          ]),
        ]),
      ),
    );
  }
}
