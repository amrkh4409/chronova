import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/features/settings/presentation/components/custom_settings_appbar.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  Map<String, String> _getContent(BuildContext context) {
    final isArabic = LanguageService.languageCode == 'ar';
    
    if (isArabic) {
      return {
        'title1': 'الموافقة على الشروط',
        'content1': 'من خلال الوصول إلى تطبيق كرنوفا واستخدامه، فإنك تقبل وتوافق على الالتزام بشروط وأحكام هذه الاتفاقية. إذا كنت لا توافق على هذه الشروط، يرجى عدم استخدام تطبيقنا.',
        
        'title2': 'ترخيص الاستخدام',
        'content2': 'يتم منح الإذن بتنزيل نسخة واحدة مؤقتة من تطبيق كرنوفا لكل جهاز للعرض الشخصي غير التجاري المؤقت فقط. هذا منح ترخيص وليس نقل ملكية، وبموجب هذا الترخيص لا يجوز لك:\n\n'
            '• تعديل أو نسخ مواد التطبيق\n'
            '• استخدام المواد لأي غرض تجاري\n'
            '• محاولة عكس هندسة أي برنامج موجود في التطبيق\n'
            '• إزالة أي حقوق نشر أو ملاحظات ملكية أخرى\n'
            '• نقل المواد إلى شخص آخر أو "نسخ" المواد على أي خادم آخر',
        
        'title3': 'حسابات المستخدمين',
        'content3': 'عند إنشاء حساب معنا، يجب عليك تقديم معلومات دقيقة وكاملة وحديثة في جميع الأوقات. يشكل عدم القيام بذلك انتهاكاً للشروط، مما قد يؤدي إلى إنهاء فوري لحسابك.\n\n'
            'أنت مسؤول عن حماية كلمة المرور التي تستخدمها للوصول إلى التطبيق وعن أي أنشطة أو إجراءات تتم بموجب كلمة المرور الخاصة بك.',
        
        'title4': 'الاستخدام المقبول',
        'content4': 'أنت توافق على استخدام التطبيق فقط لأغراض قانونية وبطريقة لا تنتهك حقوق أو تقيد أو تمنع استخدام أي شخص آخر والتمتع بالتطبيق.\n\n'
            'السلوك المحظور يشمل:\n'
            '• مضايقة أو التسبب في ضيق أو إزعاج لأي مستخدم آخر\n'
            '• نقل محتوى فاحش أو مسيء\n'
            '• تعطيل التدفق الطبيعي للحوار داخل التطبيق\n'
            '• استخدام التطبيق بأي طريقة يمكن أن تلحق الضرر أو تعطل أو تضعف التطبيق',
        
        'title5': 'دقة البيانات',
        'content5': 'بينما نسعى جاهدين لتوفير حسابات راتب دقيقة وتتبع ساعات العمل، لا يمكننا ضمان الدقة الكاملة. أنت مسؤول عن التحقق من دقة جميع البيانات المدخلة والمحسوبة بواسطة التطبيق.\n\n'
            'تم تصميم التطبيق للمساعدة في إدارة الوقت والراتب ولكن لا ينبغي اعتباره بديلاً عن المشورة المحاسبية أو القانونية المهنية.',
        
        'title6': 'الملكية الفكرية',
        'content6': 'التطبيق ومحتواه الأصلي وميزاته ووظائفه مملوكة لكرنوفا ومحمية بموجب قوانين حقوق النشر والعلامات التجارية وبراءات الاختراع والأسرار التجارية وقوانين الملكية الفكرية الأخرى.',
        
        'title7': 'حدود المسؤولية',
        'content7': 'لن تكون كرنوفا ولا مديريها أو موظفيها أو شركائها أو وكلائها أو مورديها أو الشركات التابعة لها مسؤولة في أي حال عن أي أضرار غير مباشرة أو عرضية أو خاصة أو تبعية أو عقابية، بما في ذلك على سبيل المثال لا الحصر، خسارة الأرباح أو البيانات أو الاستخدام أو حسن النية أو الخسائر غير الملموسة الأخرى، الناتجة عن:\n\n'
            '• وصولك إلى التطبيق أو استخدامك له أو عدم قدرتك على الوصول إليه أو استخدامه\n'
            '• أي سلوك أو محتوى لأي طرف ثالث على التطبيق\n'
            '• أي محتوى تم الحصول عليه من التطبيق\n'
            '• الوصول غير المصرح به أو الاستخدام أو التغيير لنقل بياناتك أو محتواك',
        
        'title8': 'إخلاء المسؤولية',
        'content8': 'يتم توفير التطبيق على أساس "كما هو" و"حسب التوافر". يتم توفير التطبيق دون ضمانات من أي نوع، سواء كانت صريحة أو ضمنية، بما في ذلك، على سبيل المثال لا الحصر، الضمانات الضمنية لقابلية التسويق والملاءمة لغرض معين وعدم الانتهاك أو الأداء.',
        
        'title9': 'الإنهاء',
        'content9': 'يجوز لنا إنهاء أو تعليق حسابك على الفور، دون إشعار مسبق أو مسؤولية، لأي سبب كان، بما في ذلك دون حصر إذا كنت تنتهك الشروط.\n\n'
            'عند الإنهاء، سيتوقف حقك في استخدام التطبيق على الفور.',
        
        'title10': 'التغييرات على الشروط',
        'content10': 'نحتفظ بالحق، وفقاً لتقديرنا الخاص، في تعديل أو استبدال هذه الشروط في أي وقت. إذا كانت المراجعة جوهرية، فسنحاول تقديم إشعار قبل 30 يوماً على الأقل قبل أن تصبح أي شروط جديدة سارية المفعول.',
        
        'title11': 'القانون الحاكم',
        'content11': 'تخضع هذه الشروط وتفسر وفقاً لقوانين الولاية القضائية التي تعمل فيها كرنوفا، دون مراعاة أحكام تعارض القوانين الخاصة بها.',
        
        'title12': 'معلومات الاتصال',
        'content12': 'إذا كان لديك أي أسئلة حول هذه الشروط، يرجى الاتصال بنا على:\n\n'
            'البريد الإلكتروني: legal@chronova.com\n'
            'الموقع الإلكتروني: www.chronova.com',
        
        'lastUpdated': 'آخر تحديث:',
      };
    } else {
      return {
        'title1': 'Agreement to Terms',
        'content1': 'By accessing and using the Chronova mobile application, you accept and agree to be bound by the terms and provision of this agreement. If you do not agree to these terms, please do not use our app.',
        
        'title2': 'Use License',
        'content2': 'Permission is granted to temporarily download one copy of the Chronova app per device for personal, non-commercial transitory viewing only. This is the grant of a license, not a transfer of title, and under this license you may not:\n\n'
            '• Modify or copy the app materials\n'
            '• Use the materials for any commercial purpose\n'
            '• Attempt to reverse engineer any software contained in the app\n'
            '• Remove any copyright or other proprietary notations\n'
            '• Transfer the materials to another person or "mirror" the materials on any other server',
        
        'title3': 'User Accounts',
        'content3': 'When you create an account with us, you must provide accurate, complete, and current information at all times. Failure to do so constitutes a breach of the Terms, which may result in immediate termination of your account.\n\n'
            'You are responsible for safeguarding the password that you use to access the app and for any activities or actions under your password.',
        
        'title4': 'Acceptable Use',
        'content4': 'You agree to use the app only for lawful purposes and in a way that does not infringe the rights of, restrict or inhibit anyone else\'s use and enjoyment of the app.\n\n'
            'Prohibited behavior includes:\n'
            '• Harassing or causing distress or inconvenience to any other user\n'
            '• Transmitting obscene or offensive content\n'
            '• Disrupting the normal flow of dialogue within the app\n'
            '• Using the app in any way that could damage, disable, or impair the app',
        
        'title5': 'Data Accuracy',
        'content5': 'While we strive to provide accurate salary calculations and work hour tracking, we cannot guarantee complete accuracy. You are responsible for verifying the accuracy of all data entered into and calculated by the app.\n\n'
            'The app is designed to assist with time and salary management but should not be considered a substitute for professional accounting or legal advice.',
        
        'title6': 'Intellectual Property',
        'content6': 'The app and its original content, features, and functionality are owned by Chronova and are protected by international copyright, trademark, patent, trade secret, and other intellectual property laws.',
        
        'title7': 'Limitation of Liability',
        'content7': 'In no event shall Chronova, nor its directors, employees, partners, agents, suppliers, or affiliates, be liable for any indirect, incidental, special, consequential or punitive damages, including without limitation, loss of profits, data, use, goodwill, or other intangible losses, resulting from:\n\n'
            '• Your access to or use of or inability to access or use the app\n'
            '• Any conduct or content of any third party on the app\n'
            '• Any content obtained from the app\n'
            '• Unauthorized access, use or alteration of your transmissions or content',
        
        'title8': 'Disclaimer',
        'content8': 'The app is provided on an "AS IS" and "AS AVAILABLE" basis. The app is provided without warranties of any kind, whether express or implied, including, but not limited to, implied warranties of merchantability, fitness for a particular purpose, non-infringement or course of performance.',
        
        'title9': 'Termination',
        'content9': 'We may terminate or suspend your account immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms.\n\n'
            'Upon termination, your right to use the app will immediately cease.',
        
        'title10': 'Changes to Terms',
        'content10': 'We reserve the right, at our sole discretion, to modify or replace these Terms at any time. If a revision is material, we will try to provide at least 30 days\' notice prior to any new terms taking effect.',
        
        'title11': 'Governing Law',
        'content11': 'These Terms shall be governed and construed in accordance with the laws of the jurisdiction in which Chronova operates, without regard to its conflict of law provisions.',
        
        'title12': 'Contact Information',
        'content12': 'If you have any questions about these Terms, please contact us at:\n\n'
            'Email: legal@chronova.com\n'
            'Website: www.chronova.com',
        
        'lastUpdated': 'Last Updated:',
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = _getContent(context);
    
    return Scaffold(
      appBar: CustomSettingsAppBar(title: S.of(context).terms_of_use),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).terms_of_use,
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
            const SizedBox(height: 15),
            _buildSection(context, content['title10']!, content['content10']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title11']!, content['content11']!),
            const SizedBox(height: 15),
            _buildSection(context, content['title12']!, content['content12']!),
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
