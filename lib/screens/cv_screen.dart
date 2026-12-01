import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/cv_data.dart';
import '../theme/app_tokens.dart';
import '../widgets/app_button.dart';
import '../widgets/app_list_tile.dart';
import '../widgets/app_section.dart';
import '../widgets/key_value_row.dart';
import '../widgets/profile_avatar.dart';

class CvScreen extends StatelessWidget {
  const CvScreen({super.key});

  Future<void> _copy(
    BuildContext context,
    String value,
    String label,
  ) async {
    try {
      await Clipboard.setData(ClipboardData(text: value));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('$label copied')));
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: AppColors.error,
            content: Text("Couldn't copy $label. Try again."),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Curriculum Vitae')),
      body: SafeArea(
        top: false,
        child: Column(
          children: <Widget>[
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.xl,
                  AppSpacing.screenPadding,
                  AppSpacing.xxl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _header(context),
                    AppSection(
                      title: 'Contact',
                      children: <Widget>[
                        AppListTile(
                          icon: Icons.phone,
                          title: CvData.phone,
                          subtitle: 'Phone',
                          showCopyIcon: true,
                          showDivider: true,
                          onTap: () => _copy(context, CvData.phone, 'Phone'),
                        ),
                        AppListTile(
                          icon: Icons.mail,
                          title: CvData.email,
                          subtitle: 'Email',
                          showCopyIcon: true,
                          showDivider: true,
                          onTap: () => _copy(context, CvData.email, 'Email'),
                        ),
                        AppListTile(
                          icon: Icons.link,
                          title: CvData.facebook,
                          subtitle: 'Facebook',
                          showCopyIcon: true,
                          onTap: () =>
                              _copy(context, CvData.facebook, 'Facebook link'),
                        ),
                      ],
                    ),
                    AppSection(
                      title: 'About Me',
                      children: <Widget>[
                        Text(CvData.about, style: AppTextStyles.body),
                      ],
                    ),
                    AppSection(
                      title: 'Education',
                      children: <Widget>[
                        for (int i = 0; i < CvData.education.length; i++)
                          KeyValueRow(
                            label: CvData.education[i].period,
                            value: CvData.education[i].text,
                            showDivider: i < CvData.education.length - 1,
                          ),
                      ],
                    ),
                    AppSection(
                      title: 'Work Experience',
                      children: <Widget>[
                        for (int i = 0; i < CvData.work.length; i++)
                          KeyValueRow(
                            label: CvData.work[i].period,
                            value: CvData.work[i].text,
                            showDivider: i < CvData.work.length - 1,
                          ),
                      ],
                    ),
                    AppSection(
                      title: 'Skills',
                      children: <Widget>[
                        Wrap(
                          spacing: AppSpacing.lg,
                          runSpacing: AppSpacing.sm,
                          children: <Widget>[
                            for (final String skill in CvData.skills)
                              Text(skill, style: AppTextStyles.body),
                          ],
                        ),
                      ],
                    ),
                    AppSection(
                      title: 'Certificates',
                      children: <Widget>[
                        for (int i = 0; i < CvData.certificates.length; i++)
                          KeyValueRow(
                            label: CvData.certificates[i].period,
                            value: CvData.certificates[i].text,
                            showDivider: i < CvData.certificates.length - 1,
                          ),
                      ],
                    ),
                    AppSection(
                      title: 'References',
                      children: <Widget>[
                        for (int i = 0; i < CvData.references.length; i++) ...<Widget>[
                          if (i > 0) const SizedBox(height: AppSpacing.xl),
                          Text(CvData.references[i].name,
                              style: AppTextStyles.bodyStrong),
                          const SizedBox(height: AppSpacing.xs),
                          Text(CvData.references[i].role,
                              style: AppTextStyles.caption),
                          const SizedBox(height: AppSpacing.sm),
                          AppListTile(
                            icon: Icons.mail,
                            title: CvData.references[i].email,
                            subtitle: 'Email',
                            showCopyIcon: true,
                            showDivider: CvData.references[i].phone != null,
                            onTap: () => _copy(
                              context,
                              CvData.references[i].email,
                              'Email',
                            ),
                          ),
                          if (CvData.references[i].phone != null)
                            AppListTile(
                              icon: Icons.phone,
                              title: CvData.references[i].phone!,
                              subtitle: 'Phone',
                              showCopyIcon: true,
                              onTap: () => _copy(
                                context,
                                CvData.references[i].phone!,
                                'Phone',
                              ),
                            ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.lg,
                AppSpacing.screenPadding,
                AppSpacing.lg,
              ),
              child: AppButton(
                label: 'Email me',
                icon: Icons.mail,
                onPressed: () => _copy(context, CvData.email, 'Email'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const ProfileAvatar(),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(CvData.name, style: AppTextStyles.display),
                  const SizedBox(height: AppSpacing.xs),
                  Text(CvData.title, style: AppTextStyles.subtitle),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}
