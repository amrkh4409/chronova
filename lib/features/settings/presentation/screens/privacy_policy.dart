import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/features/settings/presentation/components/custom_settings_appbar.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  Map<String, String> _getContent(BuildContext context) {
    final isArabic = LanguageService.languageCode == 'ar';
    
    if (isArabic) {
      return {
        'title1': 'مقدمة',
        'content1': 'مرحباً بك في كرنوفا. توضح سياسة الخصوصية هذه كيفية جمعنا واستخدامنا والكشف عن معلوماتك وحمايتها عند استخدام تطبيق الهاتف المحمول الخاص بنا. يرجى قراءة سياسة الخصوصية هذه بعناية.',
        
        'title2': 'المعلومات التي نجمعها',
        'content2': 'قد نجمع معلومات عنك بطرق متنوعة. المعلومات التي قد نجمعها عبر التطبيق تشمل:\n\n'
            '• البيانات الشخصية: المعلومات الديموغرافية والمعلومات الشخصية الأخرى (مثل اسمك وعنوان بريدك الإلكتروني) التي تقدمها لنا طوعاً عند اختيار المشاركة في الأنشطة المختلفة المتعلقة بالتطبيق.\n\n'
            '• بيانات العمل: معلومات حول ساعات عملك والراتب والإجازات وسجلات الحضور التي تدخلها في التطبيق.\n\n'
            '• بيانات الجهاز: معلومات حول جهازك المحمول، بما في ذلك معرف الجهاز ونظام التشغيل وإصدار التطبيق.',
        
        'title3': 'استخدام معلوماتك',
        'content3': 'إن وجود معلومات دقيقة عنك يسمح لنا بتزويدك بتجربة سلسة وفعالة ومخصصة. على وجه التحديد، قد نستخدم المعلومات التي تم جمعها عنك عبر التطبيق من أجل:\n\n'
            '• إنشاء وإدارة حسابك\n'
            '• تتبع ساعات عملك وحساب راتبك\n'
            '• إرسال إشعارات لك حول جدول عملك\n'
            '• تحسين تطبيقنا وتطوير ميزات جديدة\n'
            '• الرد على استفساراتك وطلبات الدعم',
        
        'title4': 'الإفصاح عن معلوماتك',
        'content4': 'نحن لا نبيع أو نتاجر أو ننقل معلوماتك الشخصية إلى أطراف خارجية. يتم تخزين بياناتك محلياً على جهازك ولا تتم مشاركتها مع أطراف ثالثة ما لم تختر صراحة مزامنة بياناتك مع خوادمنا.',
        
        'title5': 'أمن البيانات',
        'content5': 'نحن نستخدم تدابير أمنية إدارية وتقنية ومادية للمساعدة في حماية معلوماتك الشخصية. بينما اتخذنا خطوات معقولة لتأمين المعلومات الشخصية التي تقدمها لنا، يرجى العلم أنه على الرغم من جهودنا، لا توجد إجراءات أمنية مثالية أو لا يمكن اختراقها.',
        
        'title6': 'الاحتفاظ بالبيانات',
        'content6': 'يتم تخزين بياناتك محلياً على جهازك. يمكنك حذف بياناتك في أي وقت عن طريق إلغاء تثبيت التطبيق أو مسح بيانات التطبيق من إعدادات جهازك.',
        
        'title7': 'حقوقك',
        'content7': 'لديك الحق في:\n\n'
            '• الوصول إلى بياناتك الشخصية\n'
            '• تصحيح البيانات غير الدقيقة\n'
            '• حذف بياناتك\n'
            '• تصدير بياناتك\n'
            '• سحب الموافقة على معالجة البيانات',
        
        'title8': 'التغييرات على سياسة الخصوصية هذه',
        'content8': 'قد نقوم بتحديث سياسة الخصوصية هذه من وقت لآخر. سنقوم بإخطارك بأي تغييرات عن طريق نشر سياسة الخصوصية الجديدة على هذه الصفحة وتحديث تاريخ "آخر تحديث".',
        
        'title9': 'اتصل بنا',
        'content9': 'إذا كان لديك أسئلة أو تعليقات حول سياسة الخصوصية هذه، يرجى الاتصال بنا على:\n\n'
            'البريد الإلكتروني: support@chronova.com\n'
            'الموقع الإلكتروني: www.chronova.com',
        
        'lastUpdated': 'آخر تحديث:',
      };
    } else {
      return {
        'title1': 'Introduction',
        'content1': 'Welcome to Chronova. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile application. Please read this privacy policy carefully.',
        
        'title2': 'Information We Collect',
        'content2': 'We may collect information about you in a variety of ways. The information we may collect via the app includes:\n\n'
            '• Personal Data: Demographic and other personally identifiable information (such as your name and email address) that you voluntarily give to us when choosing to participate in various activities related to the app.\n\n'
            '• Work Data: Information about your work hours, salary, holidays, and attendance records that you input into the app.\n\n'
            '• Device Data: Information about your mobile device, including device ID, operating system, and app version.',
        
        'title3': 'Use of Your Information',
        'content3': 'Having accurate information about you permits us to provide you with a smooth, efficient, and customized experience. Specifically, we may use information collected about you via the app to:\n\n'
            '• Create and manage your account\n'
            '• Track your work hours and calculate your salary\n'
            '• Send you notifications about your work schedule\n'
            '• Improve our app and develop new features\n'
            '• Respond to your inquiries and support requests',
        
        'title4': 'Disclosure of Your Information',
        'content4': 'We do not sell, trade, or otherwise transfer your personally identifiable information to outside parties. Your data is stored locally on your device and is not shared with third parties unless you explicitly choose to sync your data with our servers.',
        
        'title5': 'Data Security',
        'content5': 'We use administrative, technical, and physical security measures to help protect your personal information. While we have taken reasonable steps to secure the personal information you provide to us, please be aware that despite our efforts, no security measures are perfect or impenetrable.',
        
        'title6': 'Data Retention',
        'content6': 'Your data is stored locally on your device. You can delete your data at any time by uninstalling the app or clearing the app data from your device settings.',
        
        'title7': 'Your Rights',
        'content7': 'You have the right to:\n\n'
            '• Access your personal data\n'
            '• Correct inaccurate data\n'
            '• Delete your data\n'
            '• Export your data\n'
            '• Withdraw consent for data processing',
        
        'title8': 'Changes to This Privacy Policy',
        'content8': 'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page and updating the "Last Updated" date.',
        
        'title9': 'Contact Us',
        'content9': 'If you have questions or comments about this Privacy Policy, please contact us at:\n\n'
            'Email: support@chronova.com\n'
            'Website: www.chronova.com',
        
        'lastUpdated': 'Last Updated:',
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = _getContent(context);
    
    return Scaffold(
      appBar: CustomSettingsAppBar(title: S.of(context).privacy_policy),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).privacy_policy,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 20),
            _buildSection(context, content['title1']!, content['content1']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title2']!, content['content2']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title3']!, content['content3']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title4']!, content['content4']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title5']!, content['content5']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title6']!, content['content6']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title7']!, content['content7']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title8']!, content['content8']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title9']!, content['content9']!),
            const SizedBox(height: 20),
            Center(
              child: Text(
                '${content['lastUpdated']} ${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                    ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.6,
              ),
        ),
      ],
    );
  }
}
