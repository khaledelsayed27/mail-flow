import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/routes.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/home/presentation/viewModel/Email/email_cubit.dart';
import 'package:mail_flow/features/home/presentation/viewModel/mail_Class.dart';
import 'package:mail_flow/features/home/widgets/myDrawer.dart';
import 'package:mail_flow/generated/l10n.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.selectedFilter});
  final String selectedFilter;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<EmailModel> _primaryMessages = [];
  bool isSearching = false;

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final String token = BlocProvider.of<AuthCubit>(context).token;

    BlocProvider.of<EmailCubit>(
      context,
    ).emailsListGet(token: token, filter: widget.selectedFilter);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return BlocConsumer<EmailCubit, EmailState>(
      listener: (context, state) {
        if (state is EmailGetSuccess) {
          _primaryMessages.clear();
          _primaryMessages.addAll(state.emailsList);
        } else if (state is EmailGetFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is EmailGetLoading,
          child: Scaffold(
            backgroundColor: colors.backgroundColor,
            drawer: Mydrawer(selectedItem: widget.selectedFilter),
            appBar: AppBar(
              leading: Builder(
                builder:
                    (context) => IconButton(
                      icon: const Icon(Icons.menu),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
              ),
              title:
                  isSearching
                      ? TextField(
                        controller: _searchController,
                        autofocus: true,
                        decoration: InputDecoration(
                          hintText: S.of(context).Search,
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: Colors.grey.shade500),
                        ),
                        style: TextStyle(
                          color: colors.titleColor,
                          fontSize: 18,
                        ),
                        onChanged: (value) {
                          final String token =
                              BlocProvider.of<AuthCubit>(context).token;

                          BlocProvider.of<EmailCubit>(context).emailsListGet(
                            token: token,
                            filter: widget.selectedFilter,
                            search: _searchController.text,
                          );
                        },
                      )
                      : const Text("MailFlow"),
              actions: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (isSearching) {
                        isSearching = false;
                        _searchController.clear();

                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<EmailCubit>(context).emailsListGet(
                          token: token,
                          filter: widget.selectedFilter,
                        );
                      } else {
                        isSearching = true;
                      }
                    });
                  },
                  icon: Icon(isSearching ? Icons.close : Icons.search),
                ),
                if (!isSearching)
                  InkWell(
                    child: Image.asset(
                      'assets/images/profile_Logo.png',
                      width: 35,
                      height: 35,
                    ),
                    onTap: () {
                      Navigator.pushNamed(context, profileScreenRoute);
                    },
                  ),
                const SizedBox(width: 20),
              ],
              backgroundColor: colors.backgroundColor,
              foregroundColor: colors.titleColor,
              elevation: 0,
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                Navigator.pushNamed(context, sendMailScreenRoute);
              },
              backgroundColor: MyColors.myBlue,
              child: const Icon(Icons.edit_outlined, color: Colors.white),
            ),
            body: BlocBuilder<EmailCubit, EmailState>(
              builder: (context, state) {
                if (_primaryMessages.isNotEmpty) {
                  return _buildPrimaryTab();
                } else if (state is EmailGetSuccess &&
                    state.emailsList.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 45),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 100),
                        Image.asset('assets/images/empty_emails.png'),
                        const SizedBox(height: 20),
                        const Text(
                          'No emails yet',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Your inbox is clear. Enjoy the peace and quiet. Tap below to check for new messages manually.',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: MyColors.myGrey,
                          ),
                        ),
                      ],
                    ),
                  );
                } else if (state is EmailGetFailure) {
                  return Center(
                    child: Column(
                      children: [
                        Image.asset('assets/images/error.png'),
                        SizedBox(height: 10),
                        Text(
                          'Something went wrong',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return Container();
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildPrimaryTab() {
    final colors = context.appColors;
    final isdark = Theme.of(context).brightness == Brightness.dark;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
      itemCount: _primaryMessages.length,
      itemBuilder: (context, index) {
        final message = _primaryMessages[index];

        return GestureDetector(
          onTap: () {
            final String token = BlocProvider.of<AuthCubit>(context).token;

            BlocProvider.of<EmailCubit>(
              context,
            ).markEmailUpdate(token: token, id: message.id.toString());

            Navigator.pushNamed(
              context,
              emailDetailsScreenRoute,
              arguments: message,
            );

            setState(() {});
          },
          child: Container(
            margin: EdgeInsets.only(
              bottom: index == _primaryMessages.length - 1 ? 0 : 10,
            ),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.backgroundColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: colors.borderColor),
              boxShadow:
                  isdark
                      ? []
                      : [
                        BoxShadow(
                          color: MyColors.myLightGrey.withAlpha(100),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (!message.isRead)
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: const BoxDecoration(
                          color: MyColors.myBlue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        message.senderName,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight:
                              message.isRead
                                  ? FontWeight.w600
                                  : FontWeight.w700,
                          color:
                              message.isRead
                                  ? colors.sectionTextColor
                                  : colors.titleColor,
                          height: 1.1,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      message.timestamp.toLocal().toString().substring(0, 16),
                      style: TextStyle(
                        fontSize: 14,
                        color: colors.sectionTextColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  message.subject,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                        message.isRead ? FontWeight.w600 : FontWeight.w800,
                    height: 1.05,
                    color:
                        message.isRead
                            ? colors.sectionTextColor
                            : colors.titleColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  message.snippet,
                  style: TextStyle(
                    fontSize: 16,
                    color:
                        message.isRead
                            ? colors.sectionTextColor.withValues(alpha: 0.7)
                            : colors.sectionTextColor,
                    height: 1.2,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
