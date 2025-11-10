# Contributing to GNS3 Security Lab

First off, thank you for considering contributing to GNS3 Security Lab! 🎉

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
- [Development Setup](#development-setup)
- [Submission Guidelines](#submission-guidelines)
- [Style Guidelines](#style-guidelines)
- [Testing](#testing)
- [Documentation](#documentation)

---

## Code of Conduct

This project and everyone participating in it is governed by our commitment to:

- **Be respectful**: Treat everyone with respect and consideration
- **Be educational**: Remember this is an educational project
- **Be ethical**: Only use for legitimate security education
- **Be professional**: Maintain high standards in code and documentation
- **Be helpful**: Support others learning cybersecurity

### Our Standards

**Examples of behavior that contributes to a positive environment:**

- Using welcoming and inclusive language
- Being respectful of differing viewpoints and experiences
- Gracefully accepting constructive criticism
- Focusing on what is best for the community
- Showing empathy towards other community members

**Examples of unacceptable behavior:**

- Promoting or discussing illegal activities
- Sharing techniques for malicious purposes
- Harassment or discriminatory language
- Publishing others' private information without permission
- Other conduct which could reasonably be considered inappropriate

---

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check existing issues. When you create a bug report, include as many details as possible:

**Bug Report Template:**

```markdown
**Description:**
A clear description of the bug

**To Reproduce:**
Steps to reproduce the behavior:
1. Go to '...'
2. Click on '...'
3. See error

**Expected Behavior:**
What you expected to happen

**Screenshots:**
If applicable, add screenshots

**Environment:**
- OS: [e.g., Windows 11, Ubuntu 22.04]
- GNS3 Version: [e.g., 2.2.45]
- VMware Version: [e.g., 17.5.0]
- Python Version: [e.g., 3.10.12]

**Additional Context:**
Any other context about the problem
```

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, include:

**Enhancement Template:**

```markdown
**Feature Description:**
Clear description of the feature

**Problem it Solves:**
What problem does this solve?

**Proposed Solution:**
How would you implement it?

**Alternatives Considered:**
Other approaches you've thought about

**Additional Context:**
Screenshots, mockups, examples
```

### Pull Requests

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Make your changes
4. Test thoroughly
5. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
6. Push to the branch (`git push origin feature/AmazingFeature`)
7. Open a Pull Request

**Pull Request Guidelines:**

- Fill in the PR template completely
- Reference relevant issues
- Include screenshots/demos if applicable
- Update documentation as needed
- Add tests if applicable
- Follow coding style guidelines

---

## Development Setup

### Prerequisites

- Python 3.8 or higher
- Git
- GNS3 (for testing)
- VMware Workstation or VirtualBox

### Local Setup

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/GNS3-Security-Lab.git
cd GNS3-Security-Lab

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Run tests (if available)
python -m pytest tests/
```

### Project Structure

```
GNS3-Security-Lab/
├── docs/              # Documentation
├── dashboard/         # Web dashboard
├── scripts/           # Automation scripts
├── configs/           # Configuration examples
└── tests/             # Tests (when available)
```

---

## Submission Guidelines

### Commit Message Format

Use clear, descriptive commit messages:

```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting)
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance tasks

**Examples:**

```bash
feat(dashboard): add geo-IP mapping for attackers

Added integration with MaxMind GeoIP database to display
attacker locations on world map in dashboard.

Closes #123
```

```bash
fix(scripts): correct rsyslog configuration path

Fixed issue where setup script was looking for rsyslog.conf
in wrong location on Ubuntu 22.04.

Fixes #456
```

### Branch Naming

- `feature/` - New features
- `fix/` - Bug fixes
- `docs/` - Documentation updates
- `refactor/` - Code refactoring
- `test/` - Test additions

**Examples:**
- `feature/add-ids-integration`
- `fix/dashboard-connection-error`
- `docs/update-quick-start-guide`

---

## Style Guidelines

### Python Code Style

Follow [PEP 8](https://www.python.org/dev/peps/pep-0008/):

```python
# Good
def parse_log_entry(log_line):
    """Parse a log entry and extract relevant information."""
    entry = {
        'timestamp': datetime.now().strftime('%H:%M:%S'),
        'action': 'unknown',
    }
    return entry

# Bad
def ParseLogEntry(logLine):
    entry={'timestamp':datetime.now().strftime('%H:%M:%S'),'action':'unknown'}
    return entry
```

### Documentation Style

- Use clear, concise language
- Include examples
- Add screenshots where helpful
- Keep formatting consistent
- Use proper markdown syntax

### Shell Script Style

```bash
#!/bin/bash
# Script description
# Usage: script.sh [options]

set -e  # Exit on error

# Use meaningful variable names
SYSLOG_IP="192.168.50.10"
LOG_DIR="/var/log"

# Add comments for complex operations
echo "Starting setup..."

# Use functions for reusability
setup_rsyslog() {
    echo "Configuring rsyslog..."
    # Configuration steps
}
```

---

## Testing

### Manual Testing Checklist

Before submitting a PR, test:

- [ ] Dashboard loads without errors
- [ ] Log streaming works
- [ ] Statistics update correctly
- [ ] All links work in documentation
- [ ] Setup scripts run without errors
- [ ] Works on fresh install
- [ ] No security vulnerabilities introduced

### Test Environment

Test in a clean environment:
- Fresh GNS3 installation
- Clean VM images
- No previous configurations

---

## Documentation

### Documentation Guidelines

1. **README Updates**: Update README.md for user-facing changes
2. **Code Comments**: Add comments for complex logic
3. **Function Documentation**: Use docstrings
4. **Guide Updates**: Update relevant guides in `docs/`
5. **Changelog**: Add entry to CHANGELOG.md

### Documentation Structure

```markdown
# Feature Name

## Overview
Brief description

## Prerequisites
What's needed

## Setup
Step-by-step instructions

## Usage
How to use it

## Troubleshooting
Common issues and solutions

## Examples
Real-world examples
```

---

## Areas for Contribution

We especially welcome contributions in:

### High Priority
- IDS/IPS integration (Suricata)
- Additional attack scenarios
- Performance optimizations
- Bug fixes
- Documentation improvements

### Medium Priority
- Email notification system
- Geo-IP mapping
- Traffic visualization
- Additional firewall platforms
- Automated testing

### Nice to Have
- Docker deployment option
- Ansible playbooks
- Web UI enhancements
- Mobile-responsive dashboard
- Additional language translations

---

## Recognition

Contributors will be:
- Listed in CONTRIBUTORS.md
- Credited in release notes
- Mentioned in relevant documentation

---

## Questions?

Feel free to:
- Open an issue with the `question` label
- Reach out to maintainers
- Check existing documentation

---

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to GNS3 Security Lab! 🎉🛡️

