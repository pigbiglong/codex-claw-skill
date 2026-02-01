---
name: codex-claw
description: Integrate Codex CLI with OpenClaw for spec-driven development and AI coding
metadata:
  {
    "openclaw":
      {
        "emoji": "🤖",
        "requires": { "bins": ["codex"] },
      },
  }
---

# 🤖 Codex-Claw Skill

Integrate Codex CLI with OpenClaw for seamless spec-driven AI coding.

## Overview

This skill provides OpenClaw integration with Codex, enabling:
- Spec-driven development workflows
- AI-assisted code generation and refactoring
- Code review automation
- Multi-file implementation tasks

## Requirements

- **Codex CLI**: Installed via gaccode.com
  ```bash
  # Codex is installed at: /Users/zyjk/codex-0.80.0
  which codex  # Verify installation
  ```

- **Git Repository**: Codex requires a git repo to work

## Commands

### Basic Usage

**Trigger phrases:**
- "用 Codex"
- "codex"
- "Codex 生成代码"
- "codex review"

**Examples:**
```
用 Codex 生成一个登录模块
codex review 检查这段代码
用 Codex 重构这个函数
```

### Sandbox Modes

| Mode | Flag | Description |
|------|------|-------------|
| Read-only | `--sandbox read-only` | Cannot write files |
| Workspace | `--sandbox workspace-write` | Can write to project (default) |
| Danger | `--sandbox danger-full-access` | Full disk access (use with caution) |

### Execution Modes

| Mode | Flag | Behavior |
|------|------|----------|
| Auto-approve | `--full-auto` | Sandbox + auto-approve workspace writes |
| YOLO | `--dangerously-bypass-approvals-and-sandbox` | No restrictions (dangerous!) |
| Vanilla | (none) | Interactive, requires approval |

## Workflows

### 1. Spec-Driven Development

```
/codex:spec 描述需求
/codex:generate 生成代码
/codex:review 审查代码
/codex:apply 应用变更
```

### 2. Quick Code Generation

```bash
# Single task
codex exec --full-auto "Write a Python function for fibonacci"

# Multi-step task
codex exec "Create a REST API with CRUD endpoints"
```

### 3. Code Review

```bash
# Review current changes
codex review --base origin/main

# Review specific PR
codex exec "Review PR #123"
```

### 4. Refactoring

```bash
codex exec --full-auto "Refactor the auth module to use JWT"
```

## Integration with OpenClaw

### From OpenClaw

```bash
# Direct execution
bash pty:true workdir:~/project command:"codex exec --full-auto '任务'"

# Background execution
bash pty:true workdir:~/project background:true command:"codex exec --full-auto '任务'"
```

### Prompt Pattern

For best results with Codex:

1. **Be specific about the goal**
   ```
   ✅ "Create a user authentication module with JWT tokens"
   ❌ "Fix the code"
   ```

2. **Provide context**
   ```
   ✅ "In file auth.py, add password hashing using bcrypt"
   ```

3. **Define constraints**
   ```
   ✅ "Use TypeScript, follow existing code style, add tests"
   ```

## Configuration

### Profile Selection

```bash
# Use specific profile
codex exec --profile production "task"

# Create profile in ~/.codex/config.toml
[profiles.production]
model = "gpt-5.2-codex"
sandbox = "workspace-write"
```

### Model Selection

```bash
# Use specific model
codex exec -m "gpt-5.2-codex" "task"

# Use open-source model
codex exec --oss --local-provider ollama "task"
```

## Best Practices

### 1. Git Commits First

Always ensure changes are committed before running Codex:

```bash
git add -A && git commit -m "WIP: Before Codex"
codex exec --full-auto "Refactor auth"
```

### 2. Use Workdir

Focus Codex on specific directory:

```bash
codex exec -C src/api "Implement the API endpoints"
```

### 3. Review Before Apply

For critical changes, use vanilla mode:

```bash
codex exec "Implement login feature"
# Review changes
git diff
# Apply if满意
```

### 4. Handle Errors

If Codex fails:
1. Check git status for partial changes
2. Use `--resume` to continue
3. Clear state: `codex resume --last` then Ctrl+C

## Troubleshooting

### "unexpected argument" Error

If prompt contains spaces, wrap in single quotes:
```bash
✅ codex exec --full-auto "'Refactor the code'"
❌ codex exec --full-auto "Refactor the code"
```

### Stuck at Announcement

Codex shows announcement on each startup. Just press Enter to continue.

### Sandbox Issues

If file operations fail:
```bash
# Check sandbox mode
codex exec --sandbox read-only "task"  # fails if needs write

# Use workspace-write
codex exec --full-auto "task"
```

## Integration with OpenSpec

This skill works great with OpenSpec:

```bash
# In OpenClaw
openspec init --tools codex
codex exec "/opsx:new 开发用户模块"
```

## Output Examples

### Success
```
✓ Created user.py
✓ Created auth.py
✓ Added tests/user_test.py
All files created successfully!
```

### Review Output
```
File: src/auth.py
Issues found:
- Missing input validation on line 45
- Consider using bcrypt for password hashing
```

## Performance Tips

1. **Keep prompts focused** - One task at a time
2. **Use workdir** - Reduces context window usage
3. **Cache results** - Codex remembers session context
4. **Parallel tasks** - Run multiple Codex instances for independent tasks

## See Also

- [Codex CLI Help](codex exec --help)
- [OpenSpec](https://github.com/Fission-AI/OpenSpec)
- [gaccode.com](https://gaccode.com)
