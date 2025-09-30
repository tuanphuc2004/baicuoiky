import '../models/roadmap.dart';

class SampleData {
  static List<Roadmap> getSampleRoadmaps() {
    return [
      _getFlutterRoadmap(),
      _getReactRoadmap(),
      _getPythonRoadmap(),
      _getJavaScriptRoadmap(),
      _getAndroidRoadmap(),
      _getIOSRoadmap(),
    ];
  }

  static Roadmap _getFlutterRoadmap() {
    return Roadmap(
      id: 'flutter',
      title: 'Lập trình viên Flutter',
      description: 'Học phát triển Flutter từ cơ bản đến nâng cao, gồm quản lý trạng thái, kiểm thử và triển khai.',
      category: 'Phát triển di động',
      difficulty: 'Beginner',
      estimatedHours: 120,
      imageUrl: 'data:image/png;base64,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',
      prerequisites: ['Kiến thức lập trình cơ bản', 'Hiểu khái niệm OOP'],
      tags: ['Flutter', 'Dart', 'Di động', 'Đa nền tảng', 'UI/UX'],
      steps: [
        RoadmapStep(
          id: 'flutter-1',
          title: 'Cơ bản ngôn ngữ Dart',
          description: 'Nắm vững các nền tảng của ngôn ngữ Dart',
          type: 'concept',
          estimatedHours: 20,
          skills: ['Cú pháp Dart', 'Biến', 'Hàm', 'Lớp'],
          resources: [
            Resource(
              id: 'dart-docs',
              title: 'Tổng quan ngôn ngữ Dart',
              url: 'https://dart.dev/guides/language/language-tour',
              type: 'article',
              description: 'Tài liệu chính thức về ngôn ngữ Dart',
            ),
            Resource(
              id: 'dart-course',
              title: 'Khóa học lập trình Dart',
              url: 'https://www.youtube.com/watch?v=Ej_Pcr4uC2Q',
              type: 'video',
              description: 'Khóa học lập trình Dart đầy đủ',
            ),
          ],
        ),
        RoadmapStep(
          id: 'flutter-2',
          title: 'Widget trong Flutter',
          description: 'Hiểu hệ thống widget và xây dựng thành phần giao diện',
          type: 'concept',
          estimatedHours: 25,
          skills: ['Widget', 'Bố cục', 'Trang trí', 'Material Design'],
          resources: [
            Resource(
              id: 'flutter-widgets',
              title: 'Danh mục Widget Flutter',
              url: 'https://flutter.dev/docs/development/ui/widgets',
              type: 'article',
              description: 'Danh mục widget đầy đủ kèm ví dụ',
            ),
          ],
        ),
        RoadmapStep(
          id: 'flutter-3',
          title: 'Quản lý trạng thái',
          description: 'Tìm hiểu các cách quản lý trạng thái trong Flutter',
          type: 'concept',
          estimatedHours: 30,
          skills: ['setState', 'Provider', 'Bloc', 'Riverpod'],
          resources: [
            Resource(
              id: 'provider-guide',
              title: 'Hướng dẫn gói Provider',
              url: 'https://pub.dev/packages/provider',
              type: 'article',
              description: 'Tài liệu chính thức về gói Provider',
            ),
          ],
        ),
        RoadmapStep(
          id: 'flutter-4',
          title: 'Xây dựng ứng dụng đầu tiên',
          description: 'Tạo một ứng dụng Flutter hoàn chỉnh',
          type: 'project',
          estimatedHours: 35,
          skills: ['Kiến trúc ứng dụng', 'Điều hướng', 'Tích hợp API'],
          resources: [
            Resource(
              id: 'flutter-tutorial',
              title: 'Hướng dẫn Flutter',
              url: 'https://flutter.dev/docs/get-started/codelab',
              type: 'course',
              description: 'Hướng dẫn chính thức của Flutter',
            ),
          ],
        ),
        RoadmapStep(
          id: 'flutter-5',
          title: 'Kiểm thử & Triển khai',
          description: 'Học chiến lược kiểm thử và triển khai ứng dụng',
          type: 'practice',
          estimatedHours: 10,
          skills: ['Unit test', 'Kiểm thử Widget', 'App Store', 'Play Store'],
          resources: [
            Resource(
              id: 'flutter-testing',
              title: 'Kiểm thử ứng dụng Flutter',
              url: 'https://flutter.dev/docs/testing',
              type: 'article',
              description: 'Hướng dẫn kiểm thử toàn diện',
            ),
          ],
        ),
      ],
    );
  }

  static Roadmap _getReactRoadmap() {
    return Roadmap(
      id: 'react',
      title: 'Lập trình viên React',
      description: 'Thành thạo phát triển React gồm hooks, context và các mẫu hiện đại.',
      category: 'Phát triển web',
      difficulty: 'Intermediate',
      estimatedHours: 100,
      imageUrl: 'data:image/png;base64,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',
      prerequisites: ['JavaScript ES6+', 'HTML/CSS', 'Khái niệm lập trình cơ bản'],
      tags: ['React', 'JavaScript', 'Frontend', 'Web', 'Thành phần'],
      steps: [
        RoadmapStep(
          id: 'react-1',
          title: 'Nền tảng React',
          description: 'Học các kiến thức cơ bản gồm component, props và JSX',
          type: 'concept',
          estimatedHours: 20,
          skills: ['Component', 'Props', 'JSX', 'Virtual DOM'],
          resources: [
            Resource(
              id: 'react-docs',
              title: 'Tài liệu React',
              url: 'https://react.dev/',
              type: 'article',
              description: 'Tài liệu chính thức của React',
            ),
          ],
        ),
        RoadmapStep(
          id: 'react-2',
          title: 'React Hooks',
          description: 'Nắm vững hooks cho quản lý trạng thái và vòng đời',
          type: 'concept',
          estimatedHours: 25,
          skills: ['useState', 'useEffect', 'Custom Hooks', 'useContext'],
          resources: [
            Resource(
              id: 'hooks-guide',
              title: 'Hướng dẫn React Hooks',
              url: 'https://react.dev/reference/react',
              type: 'article',
              description: 'Tham khảo đầy đủ về hooks',
            ),
          ],
        ),
        RoadmapStep(
          id: 'react-3',
          title: 'Quản lý trạng thái',
          description: 'Tìm hiểu Redux, Context API và các giải pháp khác',
          type: 'concept',
          estimatedHours: 30,
          skills: ['Redux', 'Context API', 'Zustand', 'Recoil'],
          resources: [
            Resource(
              id: 'redux-guide',
              title: 'Hướng dẫn Redux Toolkit',
              url: 'https://redux-toolkit.js.org/',
              type: 'article',
              description: 'Redux hiện đại với Redux Toolkit',
            ),
          ],
        ),
        RoadmapStep(
          id: 'react-4',
          title: 'Xây dựng dự án React',
          description: 'Tạo một ứng dụng React đầy đủ tính năng',
          type: 'project',
          estimatedHours: 25,
          skills: ['Định tuyến', 'Tích hợp API', 'Xác thực'],
          resources: [
            Resource(
              id: 'react-router',
              title: 'Hướng dẫn React Router',
              url: 'https://reactrouter.com/',
              type: 'article',
              description: 'Định tuyến phía client cho React',
            ),
          ],
        ),
      ],
    );
  }

  static Roadmap _getPythonRoadmap() {
    return Roadmap(
      id: 'python',
      title: 'Lập trình viên Python',
      description: 'Trở thành lập trình viên Python, tập trung web, khoa học dữ liệu hoặc tự động hóa.',
      category: 'Phát triển Backend',
      difficulty: 'Beginner',
      estimatedHours: 150,
      imageUrl: 'data:image/jpeg;base64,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',
      prerequisites: ['Khái niệm lập trình cơ bản'],
      tags: ['Python', 'Backend', 'Khoa học dữ liệu', 'Tự động hóa', 'Web'],
      steps: [
        RoadmapStep(
          id: 'python-1',
          title: 'Cơ bản Python',
          description: 'Học cú pháp, kiểu dữ liệu và cấu trúc điều khiển',
          type: 'concept',
          estimatedHours: 30,
          skills: ['Cú pháp', 'Kiểu dữ liệu', 'Luồng điều khiển', 'Hàm'],
          resources: [
            Resource(
              id: 'python-tutorial',
              title: 'Hướng dẫn Python',
              url: 'https://docs.python.org/3/tutorial/',
              type: 'article',
              description: 'Hướng dẫn chính thức của Python',
            ),
          ],
        ),
        RoadmapStep(
          id: 'python-2',
          title: 'Lập trình hướng đối tượng',
          description: 'Nắm vững các khái niệm OOP trong Python',
          type: 'concept',
          estimatedHours: 25,
          skills: ['Lớp', 'Kế thừa', 'Đa hình', 'Đóng gói'],
          resources: [
            Resource(
              id: 'python-oop',
              title: 'Hướng dẫn OOP Python',
              url: 'https://docs.python.org/3/tutorial/classes.html',
              type: 'article',
              description: 'Tài liệu OOP chính thức',
            ),
          ],
        ),
        RoadmapStep(
          id: 'python-3',
          title: 'Phát triển web',
          description: 'Xây dựng ứng dụng web với Django hoặc Flask',
          type: 'project',
          estimatedHours: 40,
          skills: ['Django', 'Flask', 'REST API', 'Cơ sở dữ liệu'],
          resources: [
            Resource(
              id: 'django-docs',
              title: 'Tài liệu Django',
              url: 'https://docs.djangoproject.com/',
              type: 'article',
              description: 'Tài liệu chính thức của Django',
            ),
          ],
        ),
        RoadmapStep(
          id: 'python-4',
          title: 'Khoa học dữ liệu',
          description: 'Học phân tích và trực quan hóa dữ liệu với Python',
          type: 'concept',
          estimatedHours: 35,
          skills: ['Pandas', 'NumPy', 'Matplotlib', 'Jupyter'],
          resources: [
            Resource(
              id: 'pandas-guide',
              title: 'Tài liệu Pandas',
              url: 'https://pandas.pydata.org/docs/',
              type: 'article',
              description: 'Hướng dẫn Pandas đầy đủ',
            ),
          ],
        ),
        RoadmapStep(
          id: 'python-5',
          title: 'Kiểm thử & Triển khai',
          description: 'Học chiến lược kiểm thử và triển khai',
          type: 'practice',
          estimatedHours: 20,
          skills: ['Unit test', 'pytest', 'Docker', 'Triển khai đám mây'],
          resources: [
            Resource(
              id: 'pytest-guide',
              title: 'Tài liệu pytest',
              url: 'https://docs.pytest.org/',
              type: 'article',
              description: 'Hướng dẫn framework kiểm thử',
            ),
          ],
        ),
      ],
    );
  }

  static Roadmap _getJavaScriptRoadmap() {
    return Roadmap(
      id: 'javascript',
      title: 'Lập trình viên JavaScript',
      description: 'Thành thạo JavaScript cho cả frontend và backend.',
      category: 'Phát triển web',
      difficulty: 'Beginner',
      estimatedHours: 80,
      imageUrl: 'data:image/jpeg;base64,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',
      prerequisites: ['Kiến thức cơ bản HTML/CSS'],
      tags: ['JavaScript', 'ES6+', 'Frontend', 'Backend', 'Node.js'],
      steps: [
        RoadmapStep(
          id: 'js-1',
          title: 'Nền tảng JavaScript',
          description: 'Học kiến thức cơ bản và các tính năng ES6+',
          type: 'concept',
          estimatedHours: 25,
          skills: ['Biến', 'Hàm', 'Đối tượng', 'Mảng', 'ES6+'],
          resources: [
            Resource(
              id: 'js-mdn',
              title: 'Hướng dẫn JavaScript của MDN',
              url: 'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide',
              type: 'article',
              description: 'Hướng dẫn JavaScript toàn diện',
            ),
          ],
        ),
        RoadmapStep(
          id: 'js-2',
          title: 'Tương tác DOM',
          description: 'Học tương tác phần tử HTML bằng JavaScript',
          type: 'concept',
          estimatedHours: 20,
          skills: ['DOM', 'Sự kiện', 'Bộ chọn', 'Thao tác'],
          resources: [
            Resource(
              id: 'dom-guide',
              title: 'Hướng dẫn DOM',
              url: 'https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model',
              type: 'article',
              description: 'Tài liệu DOM API',
            ),
          ],
        ),
        RoadmapStep(
          id: 'js-3',
          title: 'JavaScript bất đồng bộ',
          description: 'Thành thạo lập trình bất đồng bộ với Promise và async/await',
          type: 'concept',
          estimatedHours: 20,
          skills: ['Promise', 'async/await', 'Fetch API', 'Xử lý lỗi'],
          resources: [
            Resource(
              id: 'async-guide',
              title: 'Hướng dẫn JavaScript bất đồng bộ',
              url: 'https://developer.mozilla.org/en-US/docs/Learn/JavaScript/Asynchronous',
              type: 'article',
              description: 'Hướng dẫn lập trình bất đồng bộ',
            ),
          ],
        ),
        RoadmapStep(
          id: 'js-4',
          title: 'Backend với Node.js',
          description: 'Xây dựng ứng dụng phía server với Node.js',
          type: 'project',
          estimatedHours: 15,
          skills: ['Node.js', 'Express', 'REST API', 'npm'],
          resources: [
            Resource(
              id: 'node-guide',
              title: 'Hướng dẫn Node.js',
              url: 'https://nodejs.org/en/docs/',
              type: 'article',
              description: 'Tài liệu chính thức Node.js',
            ),
          ],
        ),
      ],
    );
  }

  static Roadmap _getAndroidRoadmap() {
    return Roadmap(
      id: 'android',
      title: 'Lập trình viên Android',
      description: 'Học phát triển Android native với Java/Kotlin.',
      category: 'Phát triển di động',
      difficulty: 'Intermediate',
      estimatedHours: 140,
      imageUrl: 'data:image/jpeg;base64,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',
      prerequisites: ['Cơ bản Java hoặc Kotlin', 'Khái niệm OOP'],
      tags: ['Android', 'Kotlin', 'Java', 'Di động', 'Native'],
      steps: [
        RoadmapStep(
          id: 'android-1',
          title: 'Ngôn ngữ Kotlin',
          description: 'Học ngôn ngữ lập trình Kotlin',
          type: 'concept',
          estimatedHours: 30,
          skills: ['Cú pháp Kotlin', 'Null safety', 'Coroutines', 'Extensions'],
          resources: [
            Resource(
              id: 'kotlin-docs',
              title: 'Tài liệu Kotlin',
              url: 'https://kotlinlang.org/docs/',
              type: 'article',
              description: 'Tài liệu chính thức về Kotlin',
            ),
          ],
        ),
        RoadmapStep(
          id: 'android-2',
          title: 'Cơ bản Android',
          description: 'Học các nền tảng phát triển Android',
          type: 'concept',
          estimatedHours: 35,
          skills: ['Activity', 'Fragment', 'Layout', 'Resources'],
          resources: [
            Resource(
              id: 'android-guide',
              title: 'Hướng dẫn nhà phát triển Android',
              url: 'https://developer.android.com/guide',
              type: 'article',
              description: 'Hướng dẫn phát triển Android chính thức',
            ),
          ],
        ),
        RoadmapStep(
          id: 'android-3',
          title: 'Phát triển giao diện',
          description: 'Xây dựng giao diện người dùng Android linh hoạt',
          type: 'concept',
          estimatedHours: 25,
          skills: ['Material Design', 'Custom View', 'Animation', 'Responsive UI'],
          resources: [
            Resource(
              id: 'material-design',
              title: 'Hướng dẫn Material Design',
              url: 'https://material.io/design',
              type: 'article',
              description: 'Tài liệu hướng dẫn Material Design',
            ),
          ],
        ),
        RoadmapStep(
          id: 'android-4',
          title: 'Dữ liệu & Mạng',
          description: 'Xử lý lưu trữ dữ liệu và tác vụ mạng',
          type: 'concept',
          estimatedHours: 30,
          skills: ['CSDL Room', 'Retrofit', 'SharedPreferences', 'JSON'],
          resources: [
            Resource(
              id: 'room-guide',
              title: 'Hướng dẫn Room Database',
              url: 'https://developer.android.com/training/data-storage/room',
              type: 'article',
              description: 'Cơ sở dữ liệu cục bộ với Room',
            ),
          ],
        ),
        RoadmapStep(
          id: 'android-5',
          title: 'Xây dựng & Phát hành ứng dụng',
          description: 'Xây dựng và phát hành ứng dụng Android',
          type: 'project',
          estimatedHours: 20,
          skills: ['Gradle', 'Kiểm thử', 'Play Store', 'Ký ứng dụng'],
          resources: [
            Resource(
              id: 'play-console',
              title: 'Google Play Console',
              url: 'https://support.google.com/googleplay/android-developer/',
              type: 'article',
              description: 'Hướng dẫn phát hành trên Play Store',
            ),
          ],
        ),
      ],
    );
  }

  static Roadmap _getIOSRoadmap() {
    return Roadmap(
      id: 'ios',
      title: 'Lập trình viên iOS',
      description: 'Học phát triển iOS với Swift và SwiftUI.',
      category: 'Phát triển di động',
      difficulty: 'Intermediate',
      estimatedHours: 130,
      imageUrl: 'data:image/jpeg;base64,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',
      prerequisites: ['Kiến thức lập trình cơ bản', 'Môi trường macOS'],
      tags: ['iOS', 'Swift', 'SwiftUI', 'Di động', 'Apple'],
      steps: [
        RoadmapStep(
          id: 'ios-1',
          title: 'Ngôn ngữ Swift',
          description: 'Học ngôn ngữ lập trình Swift',
          type: 'concept',
          estimatedHours: 25,
          skills: ['Cú pháp Swift', 'Optionals', 'Protocol', 'Extension'],
          resources: [
            Resource(
              id: 'swift-docs',
              title: 'Tài liệu Swift',
              url: 'https://docs.swift.org/swift-book/',
              type: 'article',
              description: 'Tài liệu chính thức về Swift',
            ),
          ],
        ),
        RoadmapStep(
          id: 'ios-2',
          title: 'Cấu trúc ứng dụng iOS',
          description: 'Hiểu kiến trúc và vòng đời ứng dụng iOS',
          type: 'concept',
          estimatedHours: 30,
          skills: ['Vòng đời ứng dụng', 'View Controller', 'Điều hướng', 'Ủy quyền'],
          resources: [
            Resource(
              id: 'ios-guide',
              title: 'Hướng dẫn phát triển iOS',
              url: 'https://developer.apple.com/documentation/swiftui/',
              type: 'article',
              description: 'Hướng dẫn phát triển iOS chính thức',
            ),
          ],
        ),
        RoadmapStep(
          id: 'ios-3',
          title: 'Framework SwiftUI',
          description: 'Xây dựng giao diện iOS hiện đại với SwiftUI',
          type: 'concept',
          estimatedHours: 35,
          skills: ['SwiftUI', 'Quản lý trạng thái', 'Điều hướng', 'Custom View'],
          resources: [
            Resource(
              id: 'swiftui-guide',
              title: 'Hướng dẫn SwiftUI',
              url: 'https://developer.apple.com/tutorials/swiftui',
              type: 'course',
              description: 'Hướng dẫn chính thức về SwiftUI',
            ),
          ],
        ),
        RoadmapStep(
          id: 'ios-4',
          title: 'Dữ liệu & Core Data',
          description: 'Xử lý lưu trữ dữ liệu trong ứng dụng iOS',
          type: 'concept',
          estimatedHours: 25,
          skills: ['Core Data', 'UserDefaults', 'Keychain', 'JSON'],
          resources: [
            Resource(
              id: 'core-data',
              title: 'Hướng dẫn Core Data',
              url: 'https://developer.apple.com/documentation/coredata',
              type: 'article',
              description: 'Tài liệu Core Data',
            ),
          ],
        ),
        RoadmapStep(
          id: 'ios-5',
          title: 'Đăng tải lên App Store',
          description: 'Chuẩn bị và gửi ứng dụng lên App Store',
          type: 'project',
          estimatedHours: 15,
          skills: ['App Store Connect', 'TestFlight', 'Duyệt ứng dụng', 'Phân phối'],
          resources: [
            Resource(
              id: 'app-store-guide',
              title: 'Hướng dẫn App Store Connect',
              url: 'https://developer.apple.com/app-store-connect/',
              type: 'article',
              description: 'Hướng dẫn gửi ứng dụng lên App Store',
            ),
          ],
        ),
      ],
    );
  }
}


