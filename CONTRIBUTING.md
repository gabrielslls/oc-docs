# Contributing to OpenCode Docs

Thank you for your interest in improving OpenCode documentation! Since official documentation can sometimes lag behind the fast-paced development, community contributions are essential.

## How to Contribute

### 1. Reporting Inconsistencies
If you find that a command works differently than documented, please open an issue with:
- The command name.
- Your observed behavior.
- (Optional) A snippet of the source code that confirms the change.

### 2. Updating Commands
We use an extraction-driven approach to ensure accuracy. If you want to update the command list:
1. Run `./extract.sh /path/to/opencode-repo` to get the latest raw data.
2. Compare the raw data with the existing documentation in `commands/all-commands/`.
3. Update the corresponding Markdown files.

### 3. Adding Examples
Real-world examples are the most valuable part of this documentation. Feel free to add usage scenarios to `COMMANDS_DETAILED.md` based on your daily work.

## Development Setup

1. Clone this repository.
2. Ensure you have the [OpenCode TUI](https://github.com/opencode-ai/opencode) source code available locally if you plan to run extraction.

## Style Guide
- Use professional, clear language.
- Follow the existing Markdown structure.
- Include "Decision Trees" for complex workflows to help users choose the right command.

## License
By contributing, you agree that your contributions will be licensed under the MIT License.
