import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart' as html_parser;

import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/nexus_components/nexus_elevated_button.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/strings.dart';

import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/home/presentation/pages/send_Mail_Screen.dart';
import 'package:mail_flow/features/home/presentation/viewModel/Email/email_cubit.dart';
import 'package:mail_flow/features/home/presentation/viewModel/mail_Class.dart';

class EmailDetailsScreen extends StatefulWidget {
  const EmailDetailsScreen({super.key, required this.mailDetails});

  final EmailModel mailDetails;

  @override
  State<EmailDetailsScreen> createState() => _EmailDetailsScreenState();
}

class _EmailDetailsScreenState extends State<EmailDetailsScreen> {
  EmailSingleModel? singleEmail;

  bool _isStared = false;

  @override
  void initState() {
    super.initState();

    final String token = BlocProvider.of<AuthCubit>(context).token;

    BlocProvider.of<EmailCubit>(
      context,
    ).emailSingleGet(token: token, id: widget.mailDetails.id.toString());
  }

  /// CLEAN HTML
  String cleanEmailHtml(String html) {
    final document = html_parser.parse(html);

    /// REMOVE SCRIPT
    document.querySelectorAll('script').forEach((e) => e.remove());

    /// REMOVE SVG
    document.querySelectorAll('svg').forEach((e) => e.remove());

    /// REMOVE IFRAME
    document.querySelectorAll('iframe').forEach((e) => e.remove());

    /// REMOVE TRACKING PIXELS
    document.querySelectorAll('img').forEach((e) {
      final src = e.attributes['src'] ?? '';

      if (src.contains('mailtrack') ||
          src.contains('tracking') ||
          src.contains('pixel')) {
        e.remove();
      }
    });

    /// REMOVE FIXED WIDTHS
    document.querySelectorAll('table').forEach((e) {
      e.attributes.remove('width');
    });

    document.querySelectorAll('td').forEach((e) {
      e.attributes.remove('width');
    });

    document.querySelectorAll('tr').forEach((e) {
      e.attributes.remove('width');
    });

    /// CLEAN BAD CSS
    document.querySelectorAll('*').forEach((element) {
      final style = element.attributes['style'];

      if (style != null) {
        String newStyle = style;

        /// REMOVE FIXED WIDTHS FROM STYLE
        newStyle = newStyle.replaceAll(RegExp(r'width\s*:\s*[^;]+;?'), '');

        newStyle = newStyle.replaceAll(RegExp(r'max-width\s*:\s*[^;]+;?'), '');

        /// REMOVE BAD CSS
        newStyle = newStyle.replaceAll(
          RegExp(r'position\s*:\s*absolute;?'),
          '',
        );

        newStyle = newStyle.replaceAll(RegExp(r'overflow\s*:\s*hidden;?'), '');

        element.attributes['style'] = newStyle;
      }
    });

    return document.body?.innerHtml ?? html;
  }

  /// AVATAR COLOR
  Color getAvatarColor(String name) {
    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
      Colors.brown,
      Colors.cyan,
    ];

    return colors[name.length % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return BlocConsumer<EmailCubit, EmailState>(
      listener: (context, state) {
        if (state is EmailDeleteSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successMesssage, Colors.green),
          );

          Navigator.of(context).pop();
        } else if (state is EmailDeleteFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMesssage, Colors.redAccent),
          );
        }

        if (state is EmailSingleGetSuccess) {
          singleEmail = state.email;

          _isStared = state.email.isStarred;
        }
        if (state is EmailStarSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successMesssage, Colors.green),
          );
        } else if (state is EmailStarFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMesssage, Colors.redAccent),
          );
        }
      },

      builder: (context, state) {
        if (state is EmailSingleGetLoading || singleEmail == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          backgroundColor: colors.backgroundColor,

          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: colors.titleColor,

            title: const Text("MailFlow"),

            leading: const BackButton(),

            actions: [
              InkWell(
                onTap: () {
                  final String token =
                      BlocProvider.of<AuthCubit>(context).token;

                  BlocProvider.of<EmailCubit>(context).deleteEmailUpdate(
                    token: token,
                    id: widget.mailDetails.id.toString(),
                  );
                },

                child: const Icon(
                  Icons.delete_outline,
                  color: Colors.redAccent,
                ),
              ),

              const SizedBox(width: 12),
            ],
          ),

          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),

                    children: [
                      /// SUBJECT
                      Text(
                        singleEmail!.subject,

                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// SENDER INFO
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          /// AVATAR
                          CircleAvatar(
                            radius: 22,

                            backgroundColor: getAvatarColor(
                              singleEmail!.senderName,
                            ),

                            child: Text(
                              singleEmail!.senderName.isNotEmpty
                                  ? singleEmail!.senderName[0].toUpperCase()
                                  : "?",

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        singleEmail!.senderName,

                                        overflow: TextOverflow.ellipsis,

                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),

                                    const SizedBox(width: 8),

                                    Text(
                                      singleEmail!.timestamp
                                          .toLocal()
                                          .toString()
                                          .substring(0, 16),

                                      style: TextStyle(
                                        color: Colors.grey.shade600,

                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),

                                popdown(),
                              ],
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              setState(() {
                                _isStared = !_isStared;
                              });

                              final String token =
                                  BlocProvider.of<AuthCubit>(context).token;

                              BlocProvider.of<EmailCubit>(
                                context,
                              ).starEmailUpdate(
                                token: token,
                                id: widget.mailDetails.id.toString(),
                                stared: _isStared,
                              );
                            },

                            icon:
                                _isStared
                                    ? const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                    )
                                    : const Icon(Icons.star_border),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// EMAIL BODY
                      Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(16),

                        decoration: BoxDecoration(
                          color: colors.backgroundColorcard,
                          border: Border.all(color: colors.borderColor),
                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: HtmlWidget(
                          cleanEmailHtml(singleEmail!.body),

                          renderMode: RenderMode.column,

                          enableCaching: true,

                          textStyle: TextStyle(
                            fontSize: 15,
                            color: colors.tileTitleColor,
                            height: 1.6,
                          ),

                          customStylesBuilder: (element) {
                            /// TABLE FIX
                            if (element.localName == 'table') {
                              element.attributes.remove('width');

                              return {
                                'width': '100%',
                                'max-width': '100%',
                                'display': 'block',
                              };
                            }

                            /// TD FIX
                            if (element.localName == 'td') {
                              element.attributes.remove('width');

                              return {
                                'width': 'auto',
                                'max-width': '100%',
                                'white-space': 'normal',
                                'word-break': 'break-word',
                              };
                            }

                            /// TR FIX
                            if (element.localName == 'tr') {
                              return {'width': '100%'};
                            }

                            /// IMAGE FIX
                            if (element.localName == 'img') {
                              return {'max-width': '100%', 'height': 'auto'};
                            }

                            return {
                              'max-width': '100%',
                              'white-space': 'normal',
                            };
                          },

                          onTapUrl: (url) {
                            return true;
                          },
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),

                /// BOTTOM ACTION BAR
                Container(
                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: colors.backgroundColorcard,
                    boxShadow: [
                      BoxShadow(blurRadius: 10, color: Colors.black12),
                    ],
                  ),

                  child: Row(
                    children: [
                      Expanded(
                        child: NexusElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder:
                                    (ctx) => SendMailScreen(
                                      singleEmail: singleEmail!,
                                      reply: 'reply',
                                    ),
                              ),
                            );
                          },

                          labeltext: Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: const [
                              Icon(Icons.reply_outlined, color: Colors.white),

                              SizedBox(width: 8),

                              Text(
                                "Reply",

                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: NexusElevatedButton(
                          backgroundColor: MyColors.myLightBlue,

                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder:
                                    (ctx) => SendMailScreen(
                                      singleEmail: singleEmail!,
                                      reply: 'replyall',
                                    ),
                              ),
                            );
                          },

                          labeltext: Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Icon(Icons.reply_all, color: MyColors.myBlue),

                              const SizedBox(width: 8),

                              Text(
                                "Reply All",

                                style: TextStyle(color: MyColors.myBlue),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// MENU
  MenuAnchor popdown() {
    return MenuAnchor(
      builder: (context, controller, child) {
        return GestureDetector(
          onTap: () {
            controller.isOpen ? controller.close() : controller.open();
          },

          child: Row(
            mainAxisSize: MainAxisSize.min,

            children: [
              const Text("To: Me,", style: TextStyle(fontSize: 14)),

              const SizedBox(width: 4),

              Icon(
                controller.isOpen
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,

                size: 18,
                color: Colors.blue,
              ),
            ],
          ),
        );
      },

      menuChildren: [
        _buildPersonTile(tag: 'from', email: singleEmail!.senderEmail),

        _buildPersonTile(
          tag: 'to',

          email:
              singleEmail!.to.isNotEmpty ? singleEmail!.to[0].toString() : '',
        ),
      ],
    );
  }

  /// PERSON TILE
  Widget _buildPersonTile({required String tag, required String email}) {
    return Container(
      width: 320,

      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black),

          children: [
            TextSpan(
              text: "$tag: ",

              style: const TextStyle(fontWeight: FontWeight.w500),
            ),

            TextSpan(text: email, style: const TextStyle(color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}
