# Playground Guide for Ideation

When the user accepts the playground offer during ideation, use the `playground` plugin to render visual artifacts in the browser. This guide covers which template to pick and when text-only is the better choice.

## Templates

### design-playground

For UI components, layouts, color palettes, and typography decisions.

**When to use:**
- Comparing layout alternatives (grid vs. sidebar, card vs. list)
- Evaluating color schemes or theme options
- Reviewing component sizing, spacing, or responsive behavior
- Presenting typography pairings

**Example triggers:** "Which layout works better?", "Compare these two card designs", "Show me the color palette options."

### concept-map

For architecture diagrams, knowledge maps, and scope visualization.

**When to use:**
- Mapping system components and their relationships
- Visualizing data flow between services
- Showing dependency graphs
- Illustrating scope boundaries for sub-projects

**Example triggers:** "How do these services connect?", "Show the data flow", "Map out the module dependencies."

### data-explorer

For data models, SQL query results, API response structures, and schema visualization.

**When to use:**
- Displaying table schemas and relationships (ERDs)
- Showing sample API request/response payloads
- Comparing data model alternatives
- Exploring query result shapes

**Example triggers:** "What does the data model look like?", "Show me the API structure", "Compare these two schema options."

## Decision Rule: Playground vs. Text

Ask yourself: **would the user understand this better by seeing it than by reading it?**

Use playground when the answer is visual — layouts, diagrams, comparisons of spatial or graphical elements.

Stay in the terminal when the answer is conceptual — requirements clarification, trade-off lists, scope decisions, naming choices, behavioral specifications.

A question about a UI topic is not automatically visual. "What role does the sidebar play?" is conceptual. "Which sidebar width and layout works better?" is visual.

## Guidelines

- One visual per question. Do not combine multiple unrelated visuals in a single playground render.
- Keep visuals focused. Show what the question asks about — strip irrelevant chrome and placeholder content.
- Always pair the visual with a brief text summary in the terminal so the conversation remains followable without the browser.
- If playground rendering fails or is slow, fall back to text description and continue. Do not block ideation on tooling issues.
