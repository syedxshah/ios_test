```text 
lib/
│
├── main.dart
│
├── app/
│   ├── app.dart
│   │
│   ├── router/
│   │   ├── app_router.dart
│   │   └── route_names.dart
│   │
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_dimensions.dart
│   │
│   └── config/
│       ├── app_config.dart
│       └── environment.dart
│
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   └── api_constants.dart
│   │
│   ├── network/
│   │   ├── api_client.dart
│   │   ├── api_response.dart
│   │   └── network_exception.dart
│   │
│   ├── storage/
│   │   ├── local_storage.dart
│   │   └── secure_storage.dart
│   │
│   ├── utils/
│   │   ├── validators.dart
│   │   ├── date_utils.dart
│   │   └── formatters.dart
│   │
│   └── widgets/
│       ├── app_button.dart
│       ├── app_text_field.dart
│       ├── app_dropdown.dart
│       ├── app_card.dart
│       ├── app_table.dart
│       ├── app_dialog.dart
│       ├── app_loader.dart
│       └── app_empty_state.dart
│
├── features/
│   │
│   ├── auth/
│   │   ├── data/
│   │   ├── models/
│   │   ├── providers/
│   │   └── presentation/
│   │       ├── login/
│   │       ├── forgot_password/
│   │       └── otp/
│   │
│   ├── dashboard/
│   │   ├── models/
│   │   ├── providers/
│   │   └── presentation/
│   │       ├── admin_dashboard/
│   │       ├── teacher_dashboard/
│   │       ├── parent_dashboard/
│   │       └── student_dashboard/
│   │
│   ├── students/
│   │   ├── data/
│   │   ├── models/
│   │   ├── providers/
│   │   └── presentation/
│   │       ├── student_list/
│   │       ├── add_student/
│   │       ├── edit_student/
│   │       ├── student_detail/
│   │       └── student_documents/
│   │
│   ├── parents/
│   ├── staff/
│   ├── classes/
│   ├── subjects/
│   ├── fees/
│   ├── accounts/
│   ├── examinations/
│   ├── attendance/
│   ├── library/
│   ├── inventory/
│   ├── notifications/
│   ├── reports/
│   ├── settings/
│   ├── nfc/
│   └── biometric/
│
└── shared/
    ├── models/
    ├── enums/
    └── extensions/