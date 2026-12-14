import 'package:flutter/material.dart';
import 'package:primallift/features/profile/domain/profile_photo_store.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// What the user chose in the profile photo menu.
sealed class PhotoAction {
  const PhotoAction();
}

class PickPhoto extends PhotoAction {
  const PickPhoto(this.source);

  final PhotoSource source;
}

class RemovePhoto extends PhotoAction {
  const RemovePhoto();
}

/// Menu to take, choose or remove the profile photo. Returns null when
/// dismissed. "Remove" is offered only when there is a photo.
Future<PhotoAction?> showPhotoActionSheet(
  BuildContext context, {
  required bool hasPhoto,
}) {
  final l10n = AppLocalizations.of(context);
  return showModalBottomSheet<PhotoAction>(
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_camera_rounded),
            title: Text(l10n.profilePhotoTake),
            onTap: () =>
                Navigator.of(context).pop(const PickPhoto(PhotoSource.camera)),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_rounded),
            title: Text(l10n.profilePhotoGallery),
            onTap: () => Navigator.of(
              context,
            ).pop(const PickPhoto(PhotoSource.gallery)),
          ),
          if (hasPhoto)
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded),
              title: Text(l10n.profilePhotoRemove),
              onTap: () => Navigator.of(context).pop(const RemovePhoto()),
            ),
        ],
      ),
    ),
  );
}
