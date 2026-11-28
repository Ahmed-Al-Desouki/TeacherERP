---
name: backend-feature-sync
description: Automatically inspects .NET backend commands, queries, DTOs, and validators for the active Flutter feature before building data models, state management, and UI forms.
---

# Backend-Driven Feature Execution Protocol

Whenever starting a feature task from `.ai/PLAN.md`, follow this exact autonomous discovery sequence BEFORE writing any Dart code:

1. **Locate Backend Symbols:** Check `.ai/API_CONTRACT.md` for all endpoints belonging to the current feature.
2. **Graphify & Targeted Symbol Search First:** When inspecting `../TeacherERP System` for a feature, use its graph at `../TeacherERP System/graphify-out` (if Graphify is available in the workspace/tools) to trace endpoint-to-command/validator relationships, and use fast targeted file/symbol search (`rg` / exact filename search) to locate ONLY the exact C# Command, Query, DTO, and Validator files named in `.ai/API_CONTRACT.md`. Never list or read entire backend directories.
**Read Once, Cache Forever:** Once you extract the exact request/response fields and validation rules for a feature's endpoints, append those confirmed schemas into `.ai/API_CONTRACT.md` under that feature's section so future tasks never need to re-inspect those backend files again.
3. **Extract UI & Business Requirements Automatically:**
   - **Form Fields & Types:** Map every property in the C# Command/Request to an appropriate input widget (e.g., `string` -> `AppTextField`, `Enum` -> Dropdown/SegmentedButton, `DateTime` -> Date/Time Picker, `IFormFile` -> File/Image Picker).
   - **Validation Rules:** Read the C# Validator (`NotEmpty`, `MaximumLength`, `EmailAddress`, `RegularExpression`, `GreaterThan`) and replicate the exact same validation rules in Flutter form validators.
   - **Conditional UI & Permissions:** Check controller policies (`TenantOwner`, `TenantFinance`, `TenantStaff`, `TenantStudent`, `AdministratorOnly`) and response flags (e.g., `RequiresProfileCompletion`, `RequiresPasswordSetup`) to automatically build conditional navigation, route guards, and visible/hidden action buttons.
4. **End-to-End Wiring:** Build the feature completely from bottom to top in one cohesive flow:
   - `data/`: Typed DTOs (`fromJson`/`toJson` with zero `dynamic`), RemoteDataSource using `Dio`, Repository implementation.
   - `domain/`: Clean entities, repository interfaces, failure handling.
   - `presentation/`: `Bloc`/`Cubit` handling all 4 states (`Loading`, `Empty`, `Error`, `Success`) + clean modular Widgets wired directly to the Cubit.
5. **Zero Unnecessary Questions:** Do not stop to ask the user what fields, validations, or buttons a screen needs if the answer already exists in the backend DTOs, validators, or business logic. Infer the complete UX from the backend contract and build it directly.
