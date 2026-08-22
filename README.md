# Dynamic Notch - AI Agent Prompt Engineering System

## Mục tiêu

Hệ thống prompt kỹ cao này được thiết kế để **hướng dẫn một AI coding agent** nghiên cứu, reverse-engineer, thiết kế, implement, test, debug và hoàn thiện **Dynamic Notch** cho iPhone A12/A13 chạy iOS 27.

**Không phải Clone Dynamic Island.** Mục tiêu là tạo một **Dynamic Notch** dành riêng cho thiết bị có physical notch.

## Cấu trúc

- `README.md` - Bạn đang đọc
- `AGENTS.md` - Agent roles (14 agents)
- `PROJECT_SPEC.md` - Specification
- `QUALITY_GATE.md` - Release criteria
- `WORKFLOW.md` - Phase workflow
- `CHANGELOG.md` - Version history
- `docs/` - Technical documentation
- `decisions/` - Architecture Decision Records
- `phases/` - Phase-by-phase guides
- `prompts/` - AI prompts (MASTER + 14 specialists)
- `templates/` - Document templates
- `output/` - Build artifacts

## Bắt đầu

1. Đọc `README.md` (file này)
2. Đọc `PROJECT_SPEC.md` để hiểu requirements
3. Đọc `AGENTS.md` để hiểu agent roles
4. Bắt đầu với `prompts/MASTER.md`
5. Theo workflow trong `WORKFLOW.md`

## Nguyên tắc Chính

✅ **Evidence before claims** - All findings must be supported  
✅ **Confidence explicit** - VERIFIED/HIGH/MEDIUM/LOW/UNKNOWN  
✅ **No phase skipping** - MASTER enforces order  
✅ **Crash safety ≥ 9/10** - Non-negotiable gate  
✅ **Architecture layered** - 5+ layers required  

## Quality Gate

- Architecture: ≥ 8/10
- Code Quality: ≥ 8/10
- Compatibility: ≥ 8/10
- **Crash Safety: ≥ 9/10** (strict)
- Performance: ≥ 8/10
- Testing: ≥ 8/10
- Documentation: ≥ 8/10
- Rev. Eng.: ≥ 8/10

---

**Version:** 1.0  
**Status:** Ready for AI Agent Execution  
**Last Updated:** August 2026
