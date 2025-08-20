import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/features/profile/presentation/widget/setting_button.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/widget/section/content_section_primary_widget.dart';
import 'package:ren_ang/general/widget/section/section_primary_widget.dart';
import 'package:ren_ang/general/widget/section/section_secondary_widget.dart';
import 'package:ren_ang/router/path.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SectionPrimaryWidget(
            title: 'Profile',
            childrens: [
              ContentSectionPrimaryWidget(
                  content: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.account_circle,
                          size: 56, color: ColorPallete.primary),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('User-190',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: ColorPallete.primary)),
                            SizedBox(height: 4),
                            Text('+62000012312',
                                style: TextStyle(
                                    fontSize: 16, color: ColorPallete.primary)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  action: const Icon(Icons.exit_to_app,
                      size: 24, color: Colors.red),
                  onTapAction: () {
                    context.go(Paths.login);
                  })
            ],
          ),
          SectionSecondaryWidget(
            icon: Icons.settings,
            title: 'Settings',
            childrens: [
              SettingButton(
                icon: Icons.edit_note,
                title: 'Change profile',
                subtitle: 'make sure your data is correct',
                onTap: () {
                  context.push(Paths.changeProfile);
                },
              ),
              SettingButton(
                icon: Icons.help_outline,
                title: 'FAQ',
                subtitle: 'see info you may have missed',
                onTap: () {},
              ),
              SettingButton(
                icon: Icons.chat_bubble_outline,
                title: 'Feedback',
                subtitle: 'Tell us anything that bothers you',
                onTap: () {},
              ),
              SettingButton(
                icon: Icons.call,
                title: 'Contact Form',
                subtitle: 'contact us whatever you want to ask',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
