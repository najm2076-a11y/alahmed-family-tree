# إعداد قاعدة البيانات المركزية — شجرة عائلة الأحمد

## ما الذي يتيحه هذا الإعداد؟
- بيانات الشجرة في سجل مركزي واحد داخل Supabase بدلاً من الاعتماد على localStorage.
- لا يمكن قراءة الشجرة إلا بعد تسجيل الدخول بحساب عضو عائلة.
- دور viewer للعرض فقط.
- دور admin للمشرف، وهو الوحيد المسموح له بإضافة/تحديث بيانات الشجرة.
- لا تضع Service Role Key في ملفات الموقع أو GitHub.

## خطوات إعداد المشروع
1. أنشئ مشروعاً جديداً في Supabase من https://supabase.com/dashboard .
2. افتح SQL Editor ثم New query.
3. انسخ محتوى الملف schema.sql بالكامل وشغّله.
4. من Authentication > Providers تأكد من تفعيل Email.
5. من Authentication > Users أنشئ حساب المشرف بالبريد وكلمة المرور.
6. بعد إنشاء المستخدم، افتح SQL Editor ونفّذ الأمر التالي مع استبدال القيم:
   
   `insert into public.family_members (user_id, display_name, role) values ('USER_UUID', 'مشرف العائلة', 'admin');`

   خذ USER_UUID من صفحة Authentication > Users.
7. أرسل للمطوّر Project URL و anon/public key من Project Settings > API. لا ترسل Service Role Key مطلقاً.
8. أضف حسابات أفراد العائلة بالطريقة نفسها بدور viewer.

## تنبيه خصوصية
لا تجعل قاعدة البيانات تسمح بالقراءة المجهولة (anon). سيحتاج كل فرد إلى تسجيل الدخول. لا تضع أرقام الهواتف أو الصور الخاصة في مستودع GitHub عام أو داخل ملفات HTML عامة. مفتاح anon/public مصمم للاستخدام في المتصفح مع سياسات RLS مفعّلة؛ أما Service Role Key فهو سري تماماً.

## الحالة الحالية
هذا المجلد يجهّز بنية قاعدة البيانات وسياسات الصلاحيات. ربط الواجهة الحي يحتاج Project URL و anon/public key بعد إنشاء مشروع Supabase؛ لم تُدرج أي مفاتيح سرية في المستودع.
