import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:salon_booking_app/utils/permission/enums.dart';
import 'package:salon_booking_app/utils/permission/permission.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/utils/common_button.dart';
import 'package:salon_booking_app/utils/common_functions.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerWidget extends StatefulWidget {
  final Widget child;
  final bool multiSelect;
  final bool fromCamera;
  final void Function(File file)? onSelect;
  final void Function(List<File> files)? onMultiSelect;
  final int? selectionLimit;
  final bool isEnable;
  final int? sizeLimit;
  final bool isFilePicker;
  final PickFileType? fileType;

  ImagePickerWidget({
    super.key,
    required this.child,
    this.multiSelect = false,
    this.fromCamera = false,
    this.onSelect,
    this.onMultiSelect,
    this.selectionLimit,
    this.isEnable = true,
    this.sizeLimit,
    this.isFilePicker = false,
    this.fileType,
  }) {
    if (onSelect != null && onMultiSelect != null) {
      throw ArgumentError("Only one callback function can be provided.");
    }
    if (multiSelect && fromCamera) {
      throw ArgumentError("Multi select work on only from gallery");
    }
  }

  @override
  State<ImagePickerWidget> createState() => _ImagePickerWidgetState();
}

class _ImagePickerWidgetState extends State<ImagePickerWidget> {
  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: widget.isEnable
          ? () {
              ImagePickerHelper().pick(
                context: context,
                isFilePicker: widget.isFilePicker,
                fileType: widget.fileType,
                multiSelect: widget.multiSelect,
                source: widget.fromCamera ? ImageSource.camera : ImageSource.gallery,
                onSelect: widget.onSelect,
                onMultiSelect: widget.onMultiSelect,
                sizeLimit: widget.sizeLimit,
              );
            }
          : null,
      child: widget.child,
    );
  }
}

class ImagePickerHelper {
  ImagePickerHelper._();

  static final ImagePickerHelper instance = ImagePickerHelper._();

  factory ImagePickerHelper() => instance;

  Future<void> pick({
    required BuildContext context,
    required bool isFilePicker,
    PickFileType? fileType,
    bool multiSelect = false,
    ImageSource? source,
    Function(File file)? onSelect,
    Function(List<File> files)? onMultiSelect,
    int? sizeLimit,
  }) async {
    if (isFilePicker) {
      await _pickFile(
        context: context,
        fileType: fileType ?? PickFileType.any,
        multiSelect: multiSelect,
        onSelect: onSelect,
        onMultiSelect: onMultiSelect,
        sizeLimit: sizeLimit,
      );
    } else {
      await pickImage(
        context: context,
        multiSelect: multiSelect,
        source: source!,
        onSelect: onSelect,
        onMultiSelect: onMultiSelect,
        sizeLimit: sizeLimit,
      );
    }
  }

  Future<void> _pickFile({
    required BuildContext context,
    required PickFileType fileType,
    bool multiSelect = false,
    Function(File file)? onSelect,
    Function(List<File> files)? onMultiSelect,
    int? sizeLimit,
  }) async {


    final result = await FilePicker.pickFiles(
      allowMultiple: multiSelect,
      type: _mapFileType(fileType),
      allowedExtensions: _allowedExtensions(fileType),
    );


    if (result.isEmpty) return;

    final files = result.map((e) => File(e.xFile.path)).toList();

    if (sizeLimit != null) {
      final isValid = await _checkFileSize(files, sizeLimit);
      if (!isValid && context.mounted) {
        context.showErrorMessage(
          title: "Image size must be less than $sizeLimit MB",
        );
        return;
      }
    }

    if (multiSelect && onMultiSelect != null) {
      onMultiSelect(files);
    } else if (onSelect != null) {
      onSelect(files.first);
    }
  }

  FileType _mapFileType(PickFileType type) {
    switch (type) {
      case PickFileType.image:
        return FileType.image;
      case PickFileType.pdf:
      case PickFileType.doc:
        return FileType.custom;
      case PickFileType.any:
        return FileType.any;
    }
  }

  List<String>? _allowedExtensions(PickFileType type) {
    switch (type) {
      case PickFileType.pdf:
        return ['pdf'];
      case PickFileType.doc:
        return ['doc', 'docx'];
      default:
        return null;
    }
  }

  Future<bool> _checkFileSize(List<File> files, int sizeLimit) async {
    final maxSize = sizeLimit * 1048576;
    for (final file in files) {
      if (await file.length() > maxSize) return false;
    }
    return true;
  }

  Future<void> pickImage({
    bool multiSelect = false,
    Function(File file)? onSelect,
    Function(List<File> files)? onMultiSelect,
    required BuildContext context,
    required ImageSource source,
    required int? sizeLimit,
  }) async {
    final LoadingDialogHandler loadingDialogHandler = LoadingDialogHandler(context: context);
    if (onSelect != null && onMultiSelect != null) {
      throw ArgumentError("Only one callback function can be provided.");
    }

    if (await _resolvePermission(source, context)) {
      final ImagePicker picker = ImagePicker();
      if (multiSelect) {
        loadingDialogHandler.handleLoading(true);

        final List<XFile> images = await picker.pickMultiImage(imageQuality: 60);

        if (images.isNotEmpty && onMultiSelect != null) {
          if (await checkSizeLimit(files: images, sizeLimit: sizeLimit)) {
            loadingDialogHandler.handleLoading(false);
            onMultiSelect(images.map((e) => File(e.path)).toList());
          } else {
            context.showErrorMessage(title: "Image size must be less than $sizeLimit MB");
          }
        } else {
          loadingDialogHandler.handleLoading(false);
        }
      } else {
        final XFile? image = await picker.pickImage(source: source, imageQuality: 60);

        if (image != null && onSelect != null && context.mounted) {
          if (await checkSizeLimit(files: [image], sizeLimit: sizeLimit)) {
            loadingDialogHandler.handleLoading(false);
            onSelect(File(image.path));
          } else {
            context.showErrorMessage(title:"Image size must be less than $sizeLimit MB");
          }
        }
      }
    }
  }

  Future<bool> checkSizeLimit({int? sizeLimit, required List<XFile> files}) async {
    if (sizeLimit == null) return true;
    var maxFileSizeInBytes = sizeLimit * 1048576;
    for (int i = 0; i < files.length; i++) {
      var fileSize = await files[i].length();
      if (!(fileSize <= maxFileSizeInBytes)) {
        return false;
      }
    }
    return true;
  }

  Future<bool> _resolvePermission(ImageSource source, BuildContext context) async {
    switch (source) {
      case ImageSource.camera:
        return _requestPermissionStatus(PermissionHelper.camera, "Camera", context);
      case ImageSource.gallery:
        if (!kIsWeb && Platform.isAndroid) {
          if (await CommonFunctions.getAndroidVersion() < 33 && context.mounted) {
            return _requestPermissionStatus(PermissionHelper.storage, "Storage", context);
          }
        }
        return _requestPermissionStatus(PermissionHelper.photos, "Photos", context);
    }
  }

  Future<bool> _requestPermissionStatus(
    PermissionHelper permissionHelper,
    String permissionName,
    BuildContext context,
  ) async {
    PermissionResult permissionResult = await permissionHelper.requestPermission();
    switch (permissionResult) {
      case PermissionResult.granted:
        return true;
      case PermissionResult.denied || PermissionResult.permanentlyDenied:
        if (context.mounted) {
          PermissionHelper.showPermissionDeniedDialog(
            context: context,
            permissionName: permissionName,
          );
        }
    }
    return false;
  }
}
