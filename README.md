# Flutter Cubit Test App
> **기술 스택:** Flutter · BLoC(Cubit) · AutoRoute · Dio · Freezed

## 개요

이 프로젝트는 **Flutter**를 기반으로 한 클린 아키텍처 구조의 앱으로,  
`BLoC(Cubit)`을 통한 상태 관리, `AutoRoute`를 이용한 타입 안전 라우팅,  
`Dio` 기반 네트워크 통신, 그리고 `Freezed`를 활용한 불변 데이터 모델링을 포함하고 있습니다.

---

## 주요 기능

- **도서 검색 / 상세 조회** – 구글 API 연동을 통한 도서 목록 및 상세 정보 제공
- **즐겨찾기 관리** – 관심 도서를 즐겨찾기 등록 및 조회
- **스캐너 기능** – QR/바코드 기반의 도서 검색 지원 (라우트 이동 구현)
- **결제 처리** – 안드로이드 외부 결제 앱과 연동된 결제 요청 및 결과 확인
- **탭 네비게이션 및 라우팅** – `auto_route`를 통한 화면 이동

---

## 아키텍처 구조

본 프로젝트는 **DDD 계층 분리** 원칙을 적용합니다:

```
lib/
├─ data/              # 외부 데이터 계층 (API, DB, DTO 등)
│  ├─ datasources/
│  ├─ mappers/
│  ├─ models/
│  └─ network/
│     └─ interceptors/
│
├─ domain/           # 비즈니스 로직 계층
│  ├─ entities/       # 핵심 도메인 모델
│  ├─ repositories/   # 추상화된 저장소 인터페이스 및 구현
│  └─ usecases/       # 유스케이스 (비즈니스 규칙)
│
├─ presentation/     # UI 계층
│  ├─ book_detail/
│  ├─ book/
│  ├─ dashboard/
│  ├─ detail/
│  ├─ favorites/
│  ├─ scanner/
│  ├─ search/
│  ├─ tabs/
│
├─ di/               # 의존성 주입 설정
├─ app_router.dart   # AutoRoute 라우터 정의
└─ main.dart         # 앱 진입점
```

### 계층 역할 요약

| 계층 | 설명 |
|------|------|
| **data** | 외부 데이터와 통신하며, DTO 및 Mapper를 통해 Domain 모델로 변환 |
| **domain** | 앱의 핵심 로직을 포함하며, 비즈니스 규칙과 유스케이스를 정의 |
| **presentation** | UI 및 상태 관리 계층으로, BLoC(Cubit) 기반 화면 로직을 담당 |
| **di** | `get_it`을 이용한 의존성 주입 설정 |
| **router** | `auto_route`를 통한 화면 이동 관리 |

---

## 기술 스택

| 기술 | 역할 |
|------|------|
| **Flutter** | UI 프레임워크 |
| **BLoC / Cubit** | 상태 관리 |
| **AutoRoute** | 타입 안전한 라우팅 |
| **Dio** | HTTP 클라이언트 |
| **Freezed / json_serializable** | 불변 데이터 모델 생성 및 직렬화 |
| **get_it** | 의존성 주입 |

---

## 설치 및 실행



1. 패키지 설치
```bash
flutter pub get
```

2. 코드 생성
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. 앱 실행
```bash
flutter run
```

