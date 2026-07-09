import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class FilePicking extends StatefulWidget {
  const FilePicking({
    super.key,
    required this.onFilesChanged,
    this.reset = false,
    this.isMultiple = false,
  });

  final ValueChanged<List<PlatformFile>> onFilesChanged;
  final bool reset;
  final bool isMultiple;

  @override
  State<FilePicking> createState() => _FilePickingState();
}

class _FilePickingState extends State<FilePicking> {
  final List<PlatformFile> _pickedFiles = [];

  @override
  void initState() {
    super.initState();

    // If reset flag is already true on first build
    if (widget.reset) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _resetFiles();
      });
    }
  }

  @override
  void didUpdateWidget(covariant FilePicking oldWidget) {
    super.didUpdateWidget(oldWidget);

    // If reset flag changed to true
    if (widget.reset && widget.reset != oldWidget.reset) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _resetFiles();
      });
    }
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: widget.isMultiple,
      withData: kIsWeb,
    );

    if (result != null) {
      setState(() => _pickedFiles.addAll(result.files));
      widget.onFilesChanged(_pickedFiles);
    }
  }

  void _removeFile(int index) {
    setState(() => _pickedFiles.removeAt(index));
    widget.onFilesChanged(_pickedFiles);
  }

  void _resetFiles() {
    setState(() => _pickedFiles.clear());
    widget.onFilesChanged([]);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap:
            widget.isMultiple
                ? _pickFile
                : _pickedFiles.isEmpty
                ? _pickFile
                : null,
        child: Container(
          constraints: const BoxConstraints(minHeight: 120),
          padding: const EdgeInsets.all(8),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(4),
          ),
          child:
              _pickedFiles.isEmpty
                  ? const Center(
                    child: Text(
                      'Drop files here or click to upload',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                  : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                        _pickedFiles.length,
                        (i) => _FilePreview(
                          file: _pickedFiles[i],
                          onRemove: () => _removeFile(i),
                        ),
                      ),
                    ),
                  ),
        ),
      ),
    );
  }
}

class _FilePreview extends StatelessWidget {
  final PlatformFile file;
  final VoidCallback onRemove;

  const _FilePreview({required this.file, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final ext = file.extension?.toLowerCase();
    Widget preview;

    if (['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(ext)) {
      if (file.path != null) {
        preview = Image.file(
          File(file.path!),
          width: 70,
          height: 70,
          fit: BoxFit.cover,
        );
      } else {
        preview = _icon(Icons.image);
      }
    } else if (ext == 'pdf') {
      preview = _icon(Icons.picture_as_pdf, color: Colors.red);
    } else {
      preview = _icon(Icons.insert_drive_file);
    }

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          preview,
          Text(
            file.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10),
          ),
          TextButton(
            onPressed: onRemove,
            child: const Text(
              'Remove',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _icon(IconData icon, {Color color = Colors.grey}) {
    return Container(
      width: 70,
      height: 70,
      color: color.withValues(alpha: 0.1),
      child: Icon(icon, color: color),
    );
  }
}
