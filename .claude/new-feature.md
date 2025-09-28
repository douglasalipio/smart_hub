# NEW FEATURE - Clean Architecture + SOLID

## OBJECTIVE:
- Create complete feature structure: Domain/Data/Presentation
- Apply SOLID principles rigorously
- Implement responsive and accessible UI
- Follow Flutter best practices

## MANDATORY REQUIREMENTS:

### ARCHITECTURE:
- Clean Architecture layers strictly separated
- Mappers mandatory in `/data/mappers/`
- Dependency Inversion with interfaces
- Single Responsibility per class
- BLoC/Cubit for state management
- GetIt for dependency injection

### FOLDER STRUCTURE:
```
features/[feature_name]/
├── data/
│   ├── datasources/
│   ├── models/
│   ├── mappers/        ← MANDATORY
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── bloc/
    ├── pages/
    └── widgets/
```

### UI REQUIREMENTS:
- Responsive design (mobile/tablet/desktop)
- Material Design 3
- Accessibility (Semantics, contrast, minimum sizes)
- Performance (const constructors, ListView.builder)
- Consistent Design System
- Loading/error/empty states

### CODE STANDARDS:
- const constructors when possible
- Proper imports organization (flutter → packages → relative)
- Trailing commas
- Max 100 characters per line
- Extract complex widgets (>50 lines)

## MANDATORY OUTPUT:

### NULL SAFETY ENFORCEMENT:
- Use nullable types (`String?`) only when necessary
- Prefer non-nullable types by default
- Use null-aware operators (`?.`, `??`, `??=`) appropriately
- Avoid `!` operator unless absolutely certain value is non-null
- Initialize all non-nullable fields in constructors
- Use `late` keyword sparingly and only when initialization is guaranteed
- Handle null cases explicitly with proper error states
- Use `required` parameter for mandatory constructor arguments

```markdown
## 📋 FEATURE IMPLEMENTATION PLAN

### 📁 NEW FILES TO CREATE:
- file_name.dart (Responsibility: X)

### 🔄 MAPPERS REQUIRED:
- entity_mapper.dart (Conversions: Model ↔ Entity, JSON ↔ Model)

### 🎯 SOLID COMPLIANCE:
- SRP: [explanation]
- OCP: [explanation]
- DIP: [explanation]

### 📱 UI COMPONENTS:
- [List of widgets/pages to create]
```