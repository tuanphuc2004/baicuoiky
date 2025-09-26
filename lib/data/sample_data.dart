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
      imageUrl: '',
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
      imageUrl: '',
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
      imageUrl: '',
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
      imageUrl: '',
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
      imageUrl: '',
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
      imageUrl: '',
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


