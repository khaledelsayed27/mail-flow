import 'dart:developer';

import 'package:dart_quill_delta/dart_quill_delta.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart' hide Text;
import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/signure_settings_cubit/signure_settings_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

class EmailSignureScreen extends StatefulWidget {
  const EmailSignureScreen({super.key});

  @override
  State<EmailSignureScreen> createState() => _EmailSignureScreenState();
}

class _EmailSignureScreenState extends State<EmailSignureScreen> {
  /// QUILL
  final QuillController _quillController = QuillController.basic();

  /// EDITOR
  final FocusNode _editorFocusNode = FocusNode();

  final ScrollController _editorScrollController = ScrollController();

  /// GENERATED HTML
  String signatureHtml = '';

  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();

    final String token = BlocProvider.of<AuthCubit>(context).token;

    BlocProvider.of<SignureSettingsCubit>(
      context,
    ).signureSettingsGet(token: token);

    /// LISTENER
    _quillController.addListener(_generateHtml);

    _generateHtml();
  }

  @override
  void dispose() {
    _quillController.removeListener(_generateHtml);

    _quillController.dispose();

    _editorFocusNode.dispose();

    _editorScrollController.dispose();

    super.dispose();
  }

  /// HTML -> DECORATED QUILL DOCUMENT
  Document htmlToQuillDocument(String html) {
    final parsedHtml = html_parser.parse(html);

    final delta = Delta();

    void parseNode(
      dom.Node node, {
      bool bold = false,
      bool italic = false,
      bool underline = false,
      bool strike = false,
    }) {
      /// TEXT NODE
      if (node is dom.Text) {
        final text = node.text;

        if (text.trim().isEmpty) return;

        final attributes = <String, dynamic>{};

        if (bold) {
          attributes['bold'] = true;
        }

        if (italic) {
          attributes['italic'] = true;
        }

        if (underline) {
          attributes['underline'] = true;
        }

        if (strike) {
          attributes['strike'] = true;
        }

        delta.insert(text, attributes.isEmpty ? null : attributes);
      }

      /// ELEMENT NODE
      if (node is dom.Element) {
        final tag = node.localName;

        bool nextBold = bold;
        bool nextItalic = italic;
        bool nextUnderline = underline;
        bool nextStrike = strike;

        /// BOLD
        if (tag == 'b' || tag == 'strong') {
          nextBold = true;
        }

        /// ITALIC
        if (tag == 'i' || tag == 'em') {
          nextItalic = true;
        }

        /// UNDERLINE
        if (tag == 'u') {
          nextUnderline = true;
        }

        /// STRIKE
        if (tag == 's' || tag == 'strike') {
          nextStrike = true;
        }

        /// LINE BREAK
        if (tag == 'br') {
          delta.insert('\n');
        }

        /// PARAGRAPH
        if (tag == 'p' || tag == 'div') {
          for (final child in node.nodes) {
            parseNode(
              child,
              bold: nextBold,
              italic: nextItalic,
              underline: nextUnderline,
              strike: nextStrike,
            );
          }

          delta.insert('\n');

          return;
        }

        /// BULLET LIST
        if (tag == 'li') {
          for (final child in node.nodes) {
            parseNode(
              child,
              bold: nextBold,
              italic: nextItalic,
              underline: nextUnderline,
              strike: nextStrike,
            );
          }

          delta.insert('\n', {'list': 'bullet'});

          return;
        }

        /// OTHER TAGS
        for (final child in node.nodes) {
          parseNode(
            child,
            bold: nextBold,
            italic: nextItalic,
            underline: nextUnderline,
            strike: nextStrike,
          );
        }
      }
    }

    /// START PARSING
    if (parsedHtml.body != null) {
      for (final node in parsedHtml.body!.nodes) {
        parseNode(node);
      }
    }

    /// FINAL NEW LINE
    if (delta.isNotEmpty && delta.last.data != '\n') {
      delta.insert('\n');
    }

    return Document.fromDelta(delta);
  }

  /// GENERATE HTML
  void _generateHtml() {
    final deltaJson = _quillController.document.toDelta().toJson();

    final converter = QuillDeltaToHtmlConverter(
      List<Map<String, dynamic>>.from(deltaJson),
    );

    final html = converter.convert();

    setState(() {
      signatureHtml = html;
    });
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
                  ? const Color(0xFF1DA1F2).withValues(alpha: 0.15)
                  : Colors.transparent,

          borderRadius: BorderRadius.circular(10),
        ),

        child: Icon(
          icon,

          color: isActive ? const Color(0xFF0D8AEF) : const Color(0xFF4B5563),

          size: 22,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectionAttributes = _quillController.getSelectionStyle().attributes;

    return BlocConsumer<SignureSettingsCubit, SignureSettingsState>(
      listener: (context, state) {
        /// GET SIGNATURE
        if (state is SignureSettingsGetSuccess && !_isLoaded) {
          final settings = state.signure.signure;

          log(settings);

          /// HTML -> DECORATED TEXT
          _quillController.document = htmlToQuillDocument(settings);

          _isLoaded = true;

          setState(() {});
        }
        if (state is SignureSettingsUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successmessage, Colors.green),
          );
          _quillController.clear();
        } else if (state is SignureSettingsUpdateFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMessage, Colors.redAccent),
          );
        }
      },

      builder: (context, state) {
        final colors = context.appColors;
        return Scaffold(
          backgroundColor: colors.backgroundColor,

          appBar: AppBar(
            elevation: 0,
            backgroundColor: colors.backgroundColor,
            foregroundColor: colors.titleColor,
            title: Text(
              S.of(context).Email_Signature,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: colors.tileTitleColor,
              ),
            ),

            centerTitle: true,

            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),

                child: TextButton(
                  onPressed: () {
                    log(signatureHtml);

                    final String token =
                        BlocProvider.of<AuthCubit>(context).token;

                    BlocProvider.of<SignureSettingsCubit>(
                      context,
                    ).signureSettingsUpdate(
                      token: token,
                      signure: signatureHtml,
                    );
                  },

                  child: Text(
                    S.of(context).Send,

                    style: TextStyle(
                      color: Color(0xFF1DA1F2),
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),

          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// TITLE
                  Text(
                    S.of(context).Signature,

                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: colors.tileTitleColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  /// SUBTITLE
                  Text(
                    S.of(context).Customize_how_you_appear,

                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  const SizedBox(height: 28),

                  /// TOOLBAR
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: colors.backgroundColorcard,
                      border: Border.all(color: colors.borderColor),
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Row(
                      children: [
                        _toolbarButton(
                          icon: Icons.format_bold,

                          isActive: selectionAttributes.containsKey('bold'),

                          onTap: () {
                            _toggleAttribute(Attribute.bold);
                          },
                        ),

                        _toolbarButton(
                          icon: Icons.format_italic,

                          isActive: selectionAttributes.containsKey('italic'),

                          onTap: () {
                            _toggleAttribute(Attribute.italic);
                          },
                        ),

                        _toolbarButton(
                          icon: Icons.format_underline,

                          isActive: selectionAttributes.containsKey(
                            'underline',
                          ),

                          onTap: () {
                            _toggleAttribute(Attribute.underline);
                          },
                        ),

                        Container(
                          height: 24,
                          width: 1,

                          margin: const EdgeInsets.symmetric(horizontal: 8),

                          color: const Color(0xFFE5E7EB),
                        ),

                        _toolbarButton(
                          icon: Icons.link,

                          isActive: selectionAttributes.containsKey('link'),

                          onTap: () {
                            final isActive = selectionAttributes.containsKey(
                              'link',
                            );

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

                        _toolbarButton(
                          icon: Icons.format_list_bulleted,

                          isActive:
                              selectionAttributes.containsKey('list') &&
                              selectionAttributes['list']?.value == 'bullet',

                          onTap: () {
                            _toggleAttribute(Attribute.ul);
                          },
                        ),

                        _toolbarButton(
                          icon: Icons.format_list_numbered,

                          isActive:
                              selectionAttributes.containsKey('list') &&
                              selectionAttributes['list']?.value == 'ordered',

                          onTap: () {
                            _toggleAttribute(Attribute.ol);
                          },
                        ),

                        const Spacer(),

                        GestureDetector(
                          onTap: () {
                            _quillController.clear();

                            _generateHtml();

                            setState(() {});
                          },

                          child: const Padding(
                            padding: EdgeInsets.all(8),

                            child: Icon(
                              Icons.format_clear,
                              color: Color(0xFF4B5563),
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// EDITOR
                  Expanded(
                    child: Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: colors.backgroundColorcard,
                        border: Border.all(color: colors.borderColor),
                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: QuillEditor(
                        controller: _quillController,

                        scrollController: _editorScrollController,

                        focusNode: _editorFocusNode,

                        config: QuillEditorConfig(
                          placeholder: S.of(context).Sent_from_Nexus_Mail,
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
