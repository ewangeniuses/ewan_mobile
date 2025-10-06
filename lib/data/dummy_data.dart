import 'package:ewan_mobile_app/data/models/TimeSlot.dart';
import 'package:ewan_mobile_app/presentation/screens/courses_screen.dart';

final dummyBanners = [
  "assets/images/6.png",
  "assets/images/7.png",
];

final List<Map<String, dynamic>> dummyTeachers = [
  {
    "id": 1,
    "name": "أحمد محمد علي",
    "profile_image": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face",
    "price_hour": 45.0,
    "rating": 4.8,
    "nationality": "saudi",
    "bio": "مدرس رياضيات خبرة 8 سنوات، متخصص في المرحلة الثانوية والجامعية",
    "subject_category": "رياضيات",
    "education_level": "الثانوية",
    "classes": ["الصف الأول الثانوي", "الصف الثاني الثانوي", "الصف الثالث الثانوي"],
    "total_students": 120,
    "years_experience": 8,
    "verified": true,
    "service": "دروس خصوصية",
    "available_times": {
      "الأحد": ["5:00 PM", "7:00 PM", "9:00 PM"],
      "الثلاثاء": ["4:00 PM", "6:00 PM", "8:00 PM"],
      "الخميس": ["5:00 PM", "7:00 PM"],
      "السبت": ["10:00 AM", "12:00 PM", "2:00 PM"]
    }
  },
  {
    "id": 2,
    "name": "فاطمة أحمد السالم",
    "profile_image": "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face",
    "price_hour": 38.0,
    "rating": 4.6,
    "nationality": "kuwait",
    "bio": "معلمة لغة إنجليزية، حاصلة على شهادة TESOL، متخصصة في تحسين مهارات المحادثة",
    "subject_category": "إنجليزي",
    "education_level": "المتوسطة",
    "classes": ["الصف الأول المتوسط", "الصف الثاني المتوسط", "الصف الثالث المتوسط"],
    "total_students": 89,
    "years_experience": 5,
    "verified": true,
    "service": "تعلم لغات",
    "available_times": {
      "الاثنين": ["3:00 PM", "5:00 PM", "7:00 PM"],
      "الأربعاء": ["4:00 PM", "6:00 PM"],
      "الجمعة": ["8:00 AM", "10:00 AM", "12:00 PM"],
      "السبت": ["9:00 AM", "11:00 AM"]
    }
  },
  {
    "id": 3,
    "name": "محمد عبدالله الراشد",
    "profile_image": "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face",
    "price_hour": 52.0,
    "rating": 4.9,
    "nationality": "uae",
    "bio": "دكتور في الفيزياء، خبرة 12 سنة في التدريس الجامعي والثانوي",
    "subject_category": "فيزياء",
    "education_level": "الثانوية",
    "classes": ["الصف الثاني الثانوي", "الصف الثالث الثانوي"],
    "total_students": 156,
    "years_experience": 12,
    "verified": true,
    "service": "تطوير قدرات",
    "available_times": {
      "الأحد": ["6:00 PM", "8:00 PM"],
      "الثلاثاء": ["7:00 PM", "9:00 PM"],
      "الخميس": ["5:00 PM", "7:00 PM", "9:00 PM"],
      "الجمعة": ["2:00 PM", "4:00 PM"]
    }
  },
  {
    "id": 4,
    "name": "سارة حسن المطيري",
    "profile_image": "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face",
    "price_hour": 35.0,
    "rating": 4.4,
    "nationality": "saudi",
    "bio": "معلمة كيمياء، متخصصة في تبسيط المفاهيم الصعبة للطلاب",
    "subject_category": "كيمياء",
    "education_level": "المتوسطة",
    "classes": ["الصف الثالث المتوسط"],
    "total_students": 67,
    "years_experience": 6,
    "verified": false,
    "service": "دروس خصوصية",
    "available_times": {
      "الاثنين": ["4:00 PM", "6:00 PM"],
      "الأربعاء": ["5:00 PM", "7:00 PM"],
      "السبت": ["10:00 AM", "12:00 PM", "2:00 PM"]
    }
  },
  {
    "id": 5,
    "name": "عمر يوسف الزهراني",
    "profile_image": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&h=150&fit=crop&crop=face",
    "price_hour": 42.0,
    "rating": 4.7,
    "nationality": "saudi",
    "bio": "مدرس لغة عربية وأدب، خبرة واسعة في تحليل النصوص والشعر",
    "subject_category": "عربي",
    "education_level": "الثانوية",
    "classes": ["الصف الأول الثانوي", "الصف الثاني الثانوي", "الصف الثالث الثانوي"],
    "total_students": 94,
    "years_experience": 9,
    "verified": true,
    "service": "تعلم لغات",
    "available_times": {
      "الأحد": ["3:00 PM", "5:00 PM"],
      "الثلاثاء": ["4:00 PM", "6:00 PM", "8:00 PM"],
      "الخميس": ["5:00 PM", "7:00 PM"],
      "الجمعة": ["9:00 AM", "11:00 AM"]
    }
  },
  {
    "id": 6,
    "name": "نورا علي القحطاني",
    "profile_image": "https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=150&h=150&fit=crop&crop=face",
    "price_hour": 29.0,
    "rating": 4.2,
    "nationality": "saudi",
    "bio": "معلمة رياضيات للمرحلة الابتدائية، متخصصة في بناء الأسس القوية",
    "subject_category": "رياضيات",
    "education_level": "الابتدائية",
    "classes": ["الصف الرابع", "الصف الخامس", "الصف السادس"],
    "total_students": 73,
    "years_experience": 4,
    "verified": true,
    "service": "دروس خصوصية",
    "available_times": {
      "الاثنين": ["4:00 PM", "6:00 PM"],
      "الأربعاء": ["3:00 PM", "5:00 PM", "7:00 PM"],
      "السبت": ["9:00 AM", "11:00 AM"]
    }
  },
  {
    "id": 7,
    "name": "خالد أحمد البلوي",
    "profile_image": "https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150&h=150&fit=crop&crop=face",
    "price_hour": 65.0,
    "rating": 4.9,
    "nationality": "saudi",
    "bio": "مدرب تطوير مهارات القيادة والإدارة، خبرة 15 سنة في مجال التدريب المؤسسي",
    "subject_category": "إدارة",
    "education_level": "التدريب المهني",
    "classes": ["مستوى مبتدئ", "مستوى متقدم"],
    "total_students": 200,
    "years_experience": 15,
    "verified": true,
    "service": "دورات تدريبية",
    "available_times": {
      "الاثنين": ["10:00 AM", "2:00 PM"],
      "الثلاثاء": ["9:00 AM", "1:00 PM"],
      "الأربعاء": ["11:00 AM", "3:00 PM"],
      "الخميس": ["10:00 AM", "2:00 PM"]
    }
  },
];

// Dummy data
final List<Map<String, String>> dummyRequests = [
  {
    "subject": "Math",
    "student": "عبدالرحمن",
    "date": "غدا , 10 ص",
    "desc" : "اريد مدرس ليساعدني في مادة الرياضيات",
    "price" : "25",
    "status": "Pending"
  },
  {
    "subject": "Physics",
    "student": "ساره",
    "date": "اليوم , 5 م",
    "desc" : "اريد مدرس ليساعدني في مادة الفيزياء",
    "price" : "40",
    "status": "urgent"
  },
  {
    "subject": "Chemistry",
    "student": "عمر",
    "date": "غير محدد",
    "desc" : "اريد مدرس ليساعدني في مادة الكيمياء",
    "price" : "20",
    "status": "Confirmed"
  },
  {
    "subject": "Biology",
    "student": "لينا",
    "date": "الجمعة , 10 ص",
    "desc" : "اريد مدرس ليساعدني في مادة الاحياء",
    "price" : "25",
    "status": "Confirmed"
  },
];

final dummyReviews = [
  "Great teacher!", "Very helpful and kind."
];

final List<Map<String, dynamic>> dummyServices = [
  {
    "id" : 1,
    "title": "دروس خصوصية",
    "description": "استفد من خبرة أفضل المدرسين في المواد الأكاديمية لتقوية مهاراتك الدراسية.",
    "icon": "assets/images/lessons.png",
  },
  {
    "id" : 2,
    "title": "قدرات و تحصيل",
    "description": "تحضير شامل لاختبارات القدرات والتحصيل مع تدريبات مكثفة وأساليب فعّالة.",
    "icon": "assets/images/math.png",
  },
  {
    "id" : 3,
    "title": "تعليم لغات",
    "description": "تعلم اللغة الإنجليزية، العربية ولغات أخرى بطريقة تفاعلية وسهلة الفهم.",
    "icon": "assets/images/lang.png",
  },
  {
    "id" : 4,
    "title": "دورات تدريبية",
    "description": "دورات عملية في البرمجة، التصميم، والتقنيات الحديثة لتطوير مهاراتك المهنية.",
    "icon": "assets/images/course.png",
  },
  {
    "id" : 5,
    "title": "الكتب الدراسية",
    "description": "احصل على جميع الكتب الدراسية",
    "icon": "assets/images/books.png",
  },
];

final List<String> dummySubjects = [
 "رياضيات", "فيزياء", "كيمياء", "عربي", "إنجليزي", "إدارة"
];

 List<Map<String, dynamic>> get todayLessons => [
        {
          "time": "9:00 ص",
          "subject": "الرياضيات",
          "level": "المتوسط",
          "subjectClass": "الثالث المتوسط",
          "lessonType": "حضوري",
          "studentCount": 3,
          "progress": 0.7,
          "price": "150",
          "studentName": "أحمد محمد",
        },
        {
          "time": "12:00 م",
          "subject": "الفيزياء",
          "level": "الثانوي",
          "subjectClass": "الثاني الثانوي",
          "lessonType": "أونلاين",
          "studentCount": 1,
          "progress": 0.4,
          "price": "200",
          "studentName": "فاطمة علي",
        },
        {
          "time": "3:00 م",
          "subject": "الكيمياء",
          "level": "الثانوي",
          "subjectClass": "الثالث الثانوي",
          "lessonType": "أونلاين",
          "studentCount": 2,
          "progress": 0.8,
          "price": "180",
          "studentName": "سارة أحمد",
        },
        {
          "time": "5:00 م",
          "subject": "اللغة الإنجليزية",
          "level": "المتوسط",
          "subjectClass": "الأول المتوسط",
          "lessonType": "حضوري",
          "studentCount": 4,
          "progress": 0.6,
          "price": "120",
          "studentName": "محمد حسن",
        },
      ];

final List<Map<String, dynamic>> dummyLessons = [
  {
    "subject": "رياضيات",
    "teacherName": "أحمد علي",
    "level": "المرحلة الابتدائية",
    "subjectClass": "الصف الخامس",
    "lessonType": "فردي",
    "studentCount": 2,
    "status": "جديد",
    "days": ["الاثنين", "الأربعاء"],
    "time_id": 1,
    "progress": 0.2,
    "price": 25.0,
  },
  {
    "subject": "كيمياء",
    "teacherName": "سارة محمد",
    "level": "المرحلة الثانوية",
    "subjectClass": "الصف الحادي عشر",
    "lessonType": "group",
    "studentCount": 5,
    
    "days": ["الثلاثاء", "الخميس"],
   "time_id": 1,
    "progress": 0.5,
    "price": 30.0,
  },
  {
    "subject": "فيزياء",
    "teacherName": "خالد محمود",
    "level": "المرحلة الثانوية",
    "subjectClass": "الصف الثاني عشر",
    "lessonType": "single",
    "studentCount": 1,
    
    "days": ["السبت"],
    "time_id": 2, // Represents 4:00 PM
    "progress": 0.71,
    "price": 40.0,
  },
  {
    "subject": "فيزياء",
    "teacherName": "خالد محمود",
    "level": "المرحلة الثانوية",
    "subjectClass": "الصف الثاني عشر",
    "lessonType": "single",
    "studentCount": 1,
    
    "days": ["السبت"],
    "time_id": 3, // Represents 4:00 PM
    "progress": 0.0,
    "price": 40.0,
  },
  {
    "subject": "فيزياء",
    "teacherName": "خالد محمود",
    "level": "المرحلة الثانوية",
    "subjectClass": "الصف الثاني عشر",
    "lessonType": "single",
    "studentCount": 1,
    
    "days": ["السبت"],
   "time_id": 1, // Represents 4:00 PM
    "progress": 0.90,
    "price": 40.0,
  },
];

final times_slots = [
  {
    "id" : 1,
    "user_id" : 1,
    "lesson_id" : 1,
      "time": DateTime(0, 0, 0, 15, 30), // Represents 4:00 PM
      "day" : 1
  },
  {
    "id" : 1,
    "user_id" : 1,
    "lesson_id" : 1,
      "time": DateTime(0, 0, 0, 17, 30), // Represents 4:00 PM
      "day" : 2
  },
  {
    "id" : 1,
    "user_id" : 1,
    "lesson_id" : 1,
      "time": DateTime(0, 0, 0, 1, 0), // Represents 4:00 PM
      "day" : 1
  },
  {
    "id" : 1,
    "user_id" : 1,
    "lesson_id" : 1,
      "time": DateTime(0, 0, 0, 21, 30), // Represents 4:00 PM
      "day" : 1
  },
];


final lessons_data = [
  {
    "level": "Level 1",
    "classes": [
      {
        "class": "Class A",
        "subjects": ["Math", "Science"]
      },
      {
        "class": "Class B",
        "subjects": ["History"]
      }
    ]
  },
  {
    "level": "Level 2",
    "classes": [
      {
        "class": "Class C",
        "subjects": ["Physics", "Chemistry"]
      }
    ]
  }
];


// Dummy Data
final List<Course> dummyCourses = [
  Course(
    id: 1,
    title: "تطوير تطبيقات Flutter المتقدمة",
    description: "تعلم بناء تطبيقات احترافية باستخدام Flutter مع أفضل الممارسات والتقنيات الحديثة",
    image: "https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=400",
    hours: 40,
    teacherName: "أحمد محمد العلي",
    seats: 30,
    enrolledStudents: 22,
    price: 899.0,
    category: "علوم الحاسب",
    rating: 4.8,
    topics: ["Flutter", "Dart", "Mobile Development", "UI/UX"],
    level: "متقدم",
    startDate: DateTime(2025, 10, 15),
  ),
  Course(
    id: 2,
    title: "إدارة المشاريع الاحترافية",
    description: "كل ما تحتاجه لتصبح مدير مشاريع محترف مع شهادة معتمدة",
    image: "https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=400",
    hours: 50,
    teacherName: "سارة أحمد الخالدي",
    seats: 25,
    enrolledStudents: 18,
    price: 1299.0,
    category: "إدارة الأعمال",
    rating: 4.9,
    topics: ["Project Management", "Agile", "Scrum", "Leadership"],
    level: "متوسط",
    startDate: DateTime(2025, 10, 20),
  ),
  Course(
    id: 3,
    title: "التسويق الرقمي المتقدم",
    description: "استراتيجيات التسويق الرقمي الحديثة وإدارة الحملات الإعلانية",
    image: "https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=400",
    hours: 35,
    teacherName: "خالد يوسف المالكي",
    seats: 40,
    enrolledStudents: 32,
    price: 799.0,
    category: "تسويق",
    rating: 4.7,
    topics: ["SEO", "Social Media", "Google Ads", "Analytics"],
    level: "مبتدئ",
    startDate: DateTime(2025, 11, 1),
  ),
  Course(
    id: 4,
    title: "تحليل البيانات باستخدام Python",
    description: "تعلم تحليل البيانات والذكاء الاصطناعي باستخدام Python ومكتباتها",
    image: "https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400",
    hours: 45,
    teacherName: "نورا عبدالله السليم",
    seats: 20,
    enrolledStudents: 15,
    price: 1099.0,
    category: "علوم الحاسب",
    rating: 4.9,
    topics: ["Python", "Data Analysis", "Machine Learning", "Pandas"],
    level: "متوسط",
    startDate: DateTime(2025, 10, 25),
  ),
  Course(
    id: 5,
    title: "التصميم الجرافيكي الاحترافي",
    description: "أساسيات ومتقدمات التصميم الجرافيكي باستخدام Adobe Suite",
    image: "https://images.unsplash.com/photo-1626785774573-4b799315345d?w=400",
    hours: 30,
    teacherName: "ليلى حسن الزهراني",
    seats: 35,
    enrolledStudents: 28,
    price: 699.0,
    category: "تصميم",
    rating: 4.6,
    topics: ["Photoshop", "Illustrator", "Design Principles", "Branding"],
    level: "مبتدئ",
    startDate: DateTime(2025, 11, 5),
  ),
  Course(
    id: 6,
    title: "المحاسبة المالية المتقدمة",
    description: "دورة شاملة في المحاسبة المالية والتقارير المالية",
    image: "https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=400",
    hours: 55,
    teacherName: "عمر فهد الدوسري",
    seats: 30,
    enrolledStudents: 20,
    price: 1199.0,
    category: "إدارة الأعمال",
    rating: 4.8,
    topics: ["Accounting", "Financial Reports", "Auditing", "Tax"],
    level: "متقدم",
    startDate: DateTime(2025, 11, 10),
  ),
  Course(
    id: 7,
    title: "تطوير مواقع الويب الكاملة",
    description: "تعلم بناء مواقع ويب كاملة من الصفر باستخدام React و Node.js",
    image: "https://images.unsplash.com/photo-1547658719-da2b51169166?w=400",
    hours: 60,
    teacherName: "محمد علي الشمري",
    seats: 25,
    enrolledStudents: 19,
    price: 1399.0,
    category: "علوم الحاسب",
    rating: 4.9,
    topics: ["React", "Node.js", "MongoDB", "API Development"],
    level: "متقدم",
    startDate: DateTime(2025, 11, 15),
  ),
];