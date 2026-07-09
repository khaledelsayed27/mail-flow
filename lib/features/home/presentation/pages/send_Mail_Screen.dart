import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart' hide Text;
import 'package:mail_flow/core/nexus_components/nexus_elevated_button.dart';
import 'package:mail_flow/core/nexus_components/nexus_file_picker.dart';
import 'package:mail_flow/core/nexus_components/nexus_text_field.dart';
import 'package:mail_flow/core/nexus_components/nexus_time_picker.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/home/presentation/viewModel/Email/email_cubit.dart';
import 'package:mail_flow/features/home/presentation/viewModel/mail_Class.dart';
import 'package:mail_flow/generated/l10n.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

class SendMailScreen extends StatefulWidget {
  const SendMailScreen({super.key, this.singleEmail, this.reply});

  final EmailSingleModel? singleEmail;
  final String? reply;

  @override
  State<SendMailScreen> createState() => _SendMailScreenState();
}

class _SendMailScreenState extends State<SendMailScreen> {
  final _key = GlobalKey<FormState>();

  TimeOfDay _selectedTime = TimeOfDay.now();

  /// QUILL
  final QuillController _quillController = QuillController.basic();

  /// EDITOR
  final FocusNode _editorFocusNode = FocusNode();
  final ScrollController _editorScrollController = ScrollController();

  /// TEXTFIELDS
  final TextEditingController _toController = TextEditingController();
  final TextEditingController _ccController = TextEditingController();
  final TextEditingController _bccController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();

  /// ATTACHMENTS
  List<PlatformFile> attachments = [];
  bool resetAttachments = false;

  @override
  void initState() {
    super.initState();

    if (widget.singleEmail != null && widget.reply == 'reply') {
      _toController.text = widget.singleEmail!.to[0].toString();
      _subjectController.text = widget.singleEmail!.subject;
    }

    if (widget.singleEmail != null && widget.reply == 'replyall') {
      _toController.text = widget.singleEmail!.to[0].toString();
      _subjectController.text = widget.singleEmail!.subject;

      log(widget.singleEmail!.cc.length.toString());

      if (widget.singleEmail!.cc.isNotEmpty) {
        _toController.text = widget.singleEmail!.cc[0].toString();
      }

      if (widget.singleEmail!.bcc.isNotEmpty) {
        _toController.text = widget.singleEmail!.bcc[0].toString();
      }
    }
  }

  @override
  void dispose() {
    _quillController.dispose();

    _editorFocusNode.dispose();
    _editorScrollController.dispose();

    _toController.dispose();
    _ccController.dispose();
    _bccController.dispose();
    _subjectController.dispose();

    super.dispose();
  }

  /// CHECK ACTIVE STYLE
  bool _isAttributeActive(Attribute attribute) {
    final attributes = _quillController.getSelectionStyle().attributes;

    return attributes.containsKey(attribute.key);
  }

  /// TOGGLE ATTRIBUTE
  void _toggleAttribute(Attribute attribute) {
    final isActive = _isAttributeActive(attribute);

    _quillController.formatSelection(
      isActive ? Attribute.clone(attribute, null) : attribute,
    );

    setState(() {});
  }

  /// RECIPIENT ROW
  Widget _recipientRow({
    required String label,
    required String hint,
    required TextEditingController controller,
    required Function(String?)? onSaved,
    required String? Function(String?)? validator,
  }) {
    final colors = context.appColors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF29A1F7),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: NexusTextField(
              controller: controller,
              onSaved: onSaved,
              hintText: hint,
              validator: validator,
              hintcolor: const Color(0xFFB4B8C0),
              textfilledcolor: colors.tileTitleColor,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }

  /// TOOLBAR BUTTON
  Widget _toolbarButton({
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color:
              isActive
                  ? const Color(0xFF1DA1F2).withValues(alpha: 0.18)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isActive ? const Color(0xFF0D8AEF) : const Color(0xFF1DA1F2),
          size: 22,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectionAttributes = _quillController.getSelectionStyle().attributes;

    Color currentTextColor = const Color(0xFF1DA1F2);

    if (selectionAttributes.containsKey('color')) {
      final colorHex = selectionAttributes['color']!.value
          .toString()
          .replaceAll('#', '');

      currentTextColor = Color(int.parse('0xff$colorHex'));
    }

    final theme = Theme.of(context);

    return BlocConsumer<EmailCubit, EmailState>(
      listener: (context, state) {
        if (state is EmailSendSuccess) {
          setState(() {
            _toController.clear();
            _ccController.clear();
            _bccController.clear();
            _quillController.clear();
            _subjectController.clear();

            attachments.clear();

            resetAttachments = true;
          });

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() {
                resetAttachments = false;
              });
            }
          });

          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successMesssage, Colors.green),
          );
        } else if (state is EmailSendFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMesssage, Colors.redAccent),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: _key,
          child: Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            appBar: AppBar(
              title: Text(S.of(context).Create),
              leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                  final deltaJson =
                      _quillController.document.toDelta().toJson();

                  final converter = QuillDeltaToHtmlConverter(
                    List<Map<String, dynamic>>.from(deltaJson),
                  );

                  final html = converter.convert();

                  _key.currentState!.save();
                  final String token =
                      BlocProvider.of<AuthCubit>(context).token;
                  context.read<EmailCubit>().sendEmail(
                    to:
                        _toController.text
                            .split(',')
                            .map((s) => s.trim())
                            .toList(),
                    cc:
                        _ccController == ''
                            ? _ccController.text
                                .split(',')
                                .map((s) => s.trim())
                                .toList()
                            : null,
                    bcc:
                        _bccController == ''
                            ? _bccController.text
                                .split(',')
                                .map((s) => s.trim())
                                .toList()
                            : null,
                    subject: _subjectController.text,
                    body: html,
                    token: token,
                    api: 'drafts',
                  );

                  log(
                    {
                      "to": _toController.text,
                      "cc": _ccController.text,
                      "bcc": _bccController.text,
                      "subject": _subjectController.text,
                      "body": html,
                    }.toString(),
                  );
                },
                icon: const Icon(Icons.close),
              ),
              actions: [
                FilledButton(
                  onPressed: () async {
                    final deltaJson =
                        _quillController.document.toDelta().toJson();

                    final converter = QuillDeltaToHtmlConverter(
                      List<Map<String, dynamic>>.from(deltaJson),
                    );

                    final html = converter.convert();

                    if (_key.currentState!.validate()) {
                      _key.currentState!.save();

                      final String token =
                          BlocProvider.of<AuthCubit>(context).token;

                      context.read<EmailCubit>().sendEmail(
                        to:
                            _toController.text
                                .split(',')
                                .map((s) => s.trim())
                                .toList(),
                        cc:
                            _ccController.text.isNotEmpty
                                ? _ccController.text
                                    .split(',')
                                    .map((s) => s.trim())
                                    .toList()
                                : null,
                        bcc:
                            _bccController.text.isNotEmpty
                                ? _bccController.text
                                    .split(',')
                                    .map((s) => s.trim())
                                    .toList()
                                : null,
                        subject: _subjectController.text,
                        body: html,
                        token: token,
                        api: 'send',

                        /// SEND ATTACHMENTS
                        // selectedFiles: attachments,
                      );
                    }
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF1DA1F2),
                  ),
                  child: Text(S.of(context).Send),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert),

                  onSelected: (value) async {
                    if (value == 'draft') {
                      final deltaJson =
                          _quillController.document.toDelta().toJson();

                      final converter = QuillDeltaToHtmlConverter(
                        List<Map<String, dynamic>>.from(deltaJson),
                      );

                      final html = converter.convert();
                      if (_key.currentState!.validate()) {
                        _key.currentState!.save();
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;
                        context.read<EmailCubit>().sendEmail(
                          to:
                              _toController.text
                                  .split(',')
                                  .map((s) => s.trim())
                                  .toList(),
                          cc:
                              _ccController == ''
                                  ? _ccController.text
                                      .split(',')
                                      .map((s) => s.trim())
                                      .toList()
                                  : null,
                          bcc:
                              _bccController == ''
                                  ? _bccController.text
                                      .split(',')
                                      .map((s) => s.trim())
                                      .toList()
                                  : null,
                          subject: _subjectController.text,
                          body: html,
                          token: token,
                          api: 'drafts',
                        );
                      }
                      log(
                        {
                          "to": _toController.text,
                          "cc": _ccController.text,
                          "bcc": _bccController.text,
                          "subject": _subjectController.text,
                          "body": html,
                        }.toString(),
                      );
                    }

                    if (value == 'schedule') {
                      showDialog(
                        context: context,
                        builder: (ctx) {
                          TimeOfDay tempTime = _selectedTime;

                          return StatefulBuilder(
                            builder: (context, setDialogState) {
                              return AlertDialog(
                                backgroundColor: Colors.white,
                                scrollable: true,
                                insetPadding: EdgeInsets.zero,

                                title: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Expanded(
                                      child: Center(
                                        child: Text(
                                          'Schedule Email',
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),

                                    IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },

                                      icon: const Icon(
                                        Icons.close,
                                        color: Colors.red,
                                        size: 30,
                                      ),
                                    ),
                                  ],
                                ),

                                content: SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.8,

                                  child: SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        NexusTimePicker(
                                          selectedTime: tempTime,
                                          emptysuffix: true,

                                          onTimeChanged: (time) {
                                            if (time == null) return;

                                            setDialogState(() {
                                              tempTime = time;
                                            });
                                          },
                                        ),

                                        const SizedBox(height: 20),

                                        Text(
                                          'Selected Time : ${tempTime.format(context)}',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),

                                        const SizedBox(height: 20),

                                        NexusElevatedButton(
                                          label: 'Send',

                                          onPressed: () {
                                            _selectedTime = tempTime;

                                            final now = DateTime.now();

                                            final scheduledDate =
                                                DateTime(
                                                  now.year,
                                                  now.month,
                                                  now.day,
                                                  _selectedTime.hour,
                                                  _selectedTime.minute,
                                                ).toUtc();

                                            final formattedTime =
                                                "${scheduledDate.year.toString().padLeft(4, '0')}-"
                                                "${scheduledDate.month.toString().padLeft(2, '0')}-"
                                                "${scheduledDate.day.toString().padLeft(2, '0')}T"
                                                "${scheduledDate.hour.toString().padLeft(2, '0')}:"
                                                "${scheduledDate.minute.toString().padLeft(2, '0')}:"
                                                "${scheduledDate.second.toString().padLeft(2, '0')}Z";

                                            final deltaJson =
                                                _quillController.document
                                                    .toDelta()
                                                    .toJson();

                                            final converter =
                                                QuillDeltaToHtmlConverter(
                                                  List<
                                                    Map<String, dynamic>
                                                  >.from(deltaJson),
                                                );

                                            final html = converter.convert();

                                            if (_key.currentState!.validate()) {
                                              _key.currentState!.save();

                                              final String token =
                                                  BlocProvider.of<AuthCubit>(
                                                    context,
                                                  ).token;

                                              context
                                                  .read<EmailCubit>()
                                                  .sendEmail(
                                                    to:
                                                        _toController.text
                                                            .split(',')
                                                            .map(
                                                              (s) => s.trim(),
                                                            )
                                                            .toList(),

                                                    cc:
                                                        _ccController
                                                                .text
                                                                .isNotEmpty
                                                            ? _ccController.text
                                                                .split(',')
                                                                .map(
                                                                  (s) =>
                                                                      s.trim(),
                                                                )
                                                                .toList()
                                                            : null,

                                                    bcc:
                                                        _bccController
                                                                .text
                                                                .isNotEmpty
                                                            ? _bccController
                                                                .text
                                                                .split(',')
                                                                .map(
                                                                  (s) =>
                                                                      s.trim(),
                                                                )
                                                                .toList()
                                                            : null,

                                                    subject:
                                                        _subjectController.text,

                                                    body: html,

                                                    token: token,

                                                    api: 'schedule',

                                                    schuduleTime: formattedTime,
                                                  );

                                              log(formattedTime);

                                              Navigator.pop(context);
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    }

                    if (value == 'discard') {
                      Navigator.pop(context);
                    }
                  },

                  itemBuilder:
                      (context) => [
                        PopupMenuItem(
                          value: 'draft',
                          child: Row(
                            children: [
                              Icon(Icons.save_outlined),
                              SizedBox(width: 10),
                              Text(S.of(context).Save_Draft),
                            ],
                          ),
                        ),

                        PopupMenuItem(
                          value: 'schedule',
                          child: Row(
                            children: [
                              Icon(Icons.schedule),
                              SizedBox(width: 10),
                              Text(S.of(context).Schedule_Send),
                            ],
                          ),
                        ),

                        PopupMenuItem(
                          value: 'discard',
                          child: Row(
                            children: [
                              Icon(Icons.delete_outline),
                              SizedBox(width: 10),
                              Text(S.of(context).Discard),
                            ],
                          ),
                        ),
                      ],
                ),
              ],
              backgroundColor: theme.scaffoldBackgroundColor,
              foregroundColor: theme.colorScheme.onSurface,
              elevation: 0,
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    const SizedBox(height: 6),

                    /// TO
                    _recipientRow(
                      label: 'To',
                      hint: 'email@example.com',
                      controller: _toController,
                      onSaved: (value) {},
                      validator: (value) {
                        if (value!.trim().isEmpty) {
                          return S.of(context).Please_Enter_Email_Address;
                        }

                        if (!RegExp(emailValidation).hasMatch(value)) {
                          return S.of(context).Invalid_Email_Address;
                        }

                        return null;
                      },
                    ),

                    const Divider(height: 1),

                    /// CC
                    _recipientRow(
                      label: 'Cc',
                      hint: S.of(context).Add_secondary_recipients,
                      controller: _ccController,
                      onSaved: (value) {},
                      validator: (value) {
                        return null;
                      },
                    ),

                    const Divider(height: 1),

                    /// BCC
                    _recipientRow(
                      label: 'Bcc',
                      hint: S.of(context).Add_secondary_recipients,
                      controller: _bccController,
                      onSaved: (value) {},
                      validator: (value) {
                        return null;
                      },
                    ),

                    const Divider(height: 1),

                    /// SUBJECT
                    _recipientRow(
                      label: 'Subject',
                      hint: S.of(context).Enter_Subject_Title,
                      controller: _subjectController,
                      onSaved: (value) {},
                      validator: (value) {
                        if (value!.trim().isEmpty) {
                          return S.of(context).Please_Enter_Subject_Title;
                        }

                        return null;
                      },
                    ),

                    const Divider(height: 1),

                    const SizedBox(height: 10),

                    /// EDITOR
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        child: QuillEditor(
                          controller: _quillController,
                          scrollController: _editorScrollController,
                          focusNode: _editorFocusNode,
                          config: QuillEditorConfig(
                            placeholder: S.of(context).Write_your_message,
                          ),
                        ),
                      ),
                    ),

                    const Divider(height: 1),

                    /// FILE PICKER
                    FormField<List<PlatformFile>>(
                      initialValue: const [],
                      validator: (files) {
                        return null;
                      },
                      builder: (FormFieldState<List<PlatformFile>> field) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FilePicking(
                              reset: resetAttachments,
                              isMultiple: true,
                              onFilesChanged: (List<PlatformFile> files) {
                                setState(() {
                                  attachments = files;
                                });

                                field.didChange(files);
                              },
                            ),

                            if (field.hasError)
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  field.errorText!,
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),

                    /// TOOLBAR
                    Container(
                      height: 58,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: Color(0xFFE5E7EB)),
                        ),
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            /// BOLD
                            _toolbarButton(
                              icon: Icons.format_bold,
                              isActive: selectionAttributes.containsKey('bold'),
                              onTap: () {
                                _toggleAttribute(Attribute.bold);
                              },
                            ),

                            /// ITALIC
                            _toolbarButton(
                              icon: Icons.format_italic,
                              isActive: selectionAttributes.containsKey(
                                'italic',
                              ),
                              onTap: () {
                                _toggleAttribute(Attribute.italic);
                              },
                            ),

                            /// UNDERLINE
                            _toolbarButton(
                              icon: Icons.format_underline,
                              isActive: selectionAttributes.containsKey(
                                'underline',
                              ),
                              onTap: () {
                                _toggleAttribute(Attribute.underline);
                              },
                            ),

                            /// STRIKE
                            _toolbarButton(
                              icon: Icons.format_strikethrough,
                              isActive: selectionAttributes.containsKey(
                                'strike',
                              ),
                              onTap: () {
                                _toggleAttribute(Attribute.strikeThrough);
                              },
                            ),

                            /// BULLET LIST
                            _toolbarButton(
                              icon: Icons.format_list_bulleted,
                              isActive:
                                  selectionAttributes.containsKey('list') &&
                                  selectionAttributes['list']?.value ==
                                      'bullet',
                              onTap: () {
                                _toggleAttribute(Attribute.ul);
                              },
                            ),

                            /// NUMBERED LIST
                            _toolbarButton(
                              icon: Icons.format_list_numbered,
                              isActive:
                                  selectionAttributes.containsKey('list') &&
                                  selectionAttributes['list']?.value ==
                                      'ordered',
                              onTap: () {
                                _toggleAttribute(Attribute.ol);
                              },
                            ),

                            /// INLINE CODE
                            _toolbarButton(
                              icon: Icons.code,
                              isActive: selectionAttributes.containsKey('code'),
                              onTap: () {
                                _toggleAttribute(Attribute.inlineCode);
                              },
                            ),

                            /// LINK
                            _toolbarButton(
                              icon: Icons.link,
                              isActive: selectionAttributes.containsKey('link'),
                              onTap: () {
                                final isActive = selectionAttributes
                                    .containsKey('link');

                                if (isActive) {
                                  _quillController.formatSelection(
                                    LinkAttribute(null),
                                  );
                                } else {
                                  _quillController.formatSelection(
                                    LinkAttribute('https://google.com'),
                                  );
                                }

                                setState(() {});
                              },
                            ),
                            GestureDetector(
                              onTap: () async {
                                final selectedColor = await showDialog<Color>(
                                  context: context,

                                  builder: (context) {
                                    final colors = [
                                      Colors.black,
                                      Colors.red,
                                      Colors.blue,
                                      Colors.green,
                                      Colors.orange,
                                      Colors.purple,
                                      Colors.pink,
                                      Colors.brown,
                                    ];

                                    return AlertDialog(
                                      title: const Text('Select Color'),

                                      content: Wrap(
                                        spacing: 12,
                                        runSpacing: 12,

                                        children:
                                            colors.map((color) {
                                              return GestureDetector(
                                                onTap: () {
                                                  Navigator.pop(context, color);
                                                },

                                                child: CircleAvatar(
                                                  radius: 18,
                                                  backgroundColor: color,
                                                ),
                                              );
                                            }).toList(),
                                      ),
                                    );
                                  },
                                );

                                if (selectedColor != null) {
                                  final hexColor =
                                      '#${selectedColor.toARGB32().toRadixString(16).substring(2)}';
                                  _quillController.formatSelection(
                                    ColorAttribute(hexColor),
                                  );

                                  setState(() {});
                                }
                              },

                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),

                                margin: const EdgeInsets.symmetric(
                                  horizontal: 2,
                                ),

                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 6,
                                ),

                                decoration: BoxDecoration(
                                  color:
                                      selectionAttributes.containsKey('color')
                                          ? const Color(
                                            0xFF1DA1F2,
                                          ).withValues(alpha: 0.18)
                                          : Colors.transparent,

                                  borderRadius: BorderRadius.circular(10),
                                ),

                                child: Column(
                                  mainAxisSize: MainAxisSize.min,

                                  children: [
                                    /// LETTER A
                                    const Text(
                                      'A',

                                      style: TextStyle(
                                        color: Color(0xFF1DA1F2),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),

                                    const SizedBox(height: 2),

                                    /// COLOR LINE
                                    Container(
                                      width: 16,
                                      height: 3,

                                      decoration: BoxDecoration(
                                        color: currentTextColor,

                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
