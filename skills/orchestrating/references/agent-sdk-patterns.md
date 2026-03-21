# Agent SDK Patterns

Reference document for patterns used when building agents with the Claude Agent SDK.

## Structured Outputs with Schemas

Define a JSON Schema for the agent's output to get predictable, parseable results:

```python
from claude_agent_sdk import Agent

feature_plan_schema = {
    "type": "object",
    "required": ["title", "tasks", "risk_level"],
    "properties": {
        "title": {"type": "string"},
        "tasks": {
            "type": "array",
            "items": {
                "type": "object",
                "required": ["description", "files", "estimated_complexity"],
                "properties": {
                    "description": {"type": "string"},
                    "files": {"type": "array", "items": {"type": "string"}},
                    "estimated_complexity": {
                        "type": "string",
                        "enum": ["low", "medium", "high"]
                    }
                }
            }
        },
        "risk_level": {
            "type": "string",
            "enum": ["low", "medium", "high"]
        }
    }
}

agent = Agent(
    prompt="Analyze the codebase and create a feature plan for: {feature}",
    output_schema=feature_plan_schema
)
```

## Subagent Definitions with Tool Restrictions

Restrict tools per agent role to enforce the principle of least privilege:

```python
reviewer = Agent(
    name="spec-reviewer",
    prompt="Review implementation against spec...",
    tools=["Read", "Grep", "Glob"],  # read-only
)

implementer = Agent(
    name="implementer",
    prompt="Implement the following task...",
    tools=["Read", "Edit", "Write", "Bash", "Grep", "Glob"],  # full access
)

test_runner = Agent(
    name="test-runner",
    prompt="Run tests and analyze results...",
    tools=["Bash", "Read", "Grep"],  # execute + analyze
)
```

## Dynamic Agent Configuration (Factory Pattern)

Create agents dynamically based on task characteristics:

```python
def create_implementer(task):
    model = select_model(task.complexity)
    tools = base_tools + (["Bash"] if task.needs_execution else [])

    return Agent(
        name=f"impl-{task.id}",
        model=model,
        tools=tools,
        prompt=build_prompt(task),
    )

def select_model(complexity):
    if complexity == "low":
        return "haiku"
    elif complexity == "medium":
        return "sonnet"
    else:
        return "opus"
```

## Common Tool Combinations

| Role | Tools | Use Case |
|------|-------|----------|
| Read-only reviewer | `Read`, `Grep`, `Glob` | Code review, spec compliance, auditing |
| Implementer | `Read`, `Edit`, `Write`, `Bash`, `Grep`, `Glob` | Feature implementation, bug fixes |
| Test runner | `Bash`, `Read`, `Grep` | Run tests, analyze failures |
| Explorer | `Read`, `Grep`, `Glob`, `Bash` | Codebase exploration, dependency analysis |
| Planner | `Read`, `Grep`, `Glob` | Architecture planning, task breakdown |
| Documenter | `Read`, `Grep`, `Glob`, `Write` | Generate docs from code |
