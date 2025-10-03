# 🤖 AI-Powered Code Review Assistant

An intelligent code review system built with Jac language and powered by Google Gemini Flash API. Automatically analyze code quality, detect security vulnerabilities, suggest improvements, and get AI-driven insights.

## ✨ Features

- **Comprehensive Code Analysis**: Get detailed quality scores (0-100) and actionable feedback
- **Security Vulnerability Detection**: Identify potential security issues with severity ratings
- **Performance Optimization**: Receive specific suggestions to improve code efficiency
- **Complexity Analysis**: Understand and reduce code complexity with AI recommendations
- **Batch Processing**: Review multiple files in a single run
- **Quick Check Mode**: Fast analysis for rapid feedback
- **Scale-Agnostic Design**: Run locally or deploy as a cloud API without code changes
- **Multiple Review Modes**: Single file, batch, or quick check options

## 🚀 Quick Start

### Prerequisites

- Jac language installed ([Installation Guide](https://www.jac-lang.org))
- Google Gemini API key ([Get one here](https://makersuite.google.com/app/apikey))
- Python 3.10+ (for byllm package)

### Installation

1. **Clone or download the code review assistant**

```bash
mkdir code-review-assistant
cd code-review-assistant
# Save the code.jac file here
```

2. **Install required dependencies**

```bash
pip install jaclang
# Install byllm if needed
pip install byllm
```

3. **Set up your Gemini API key**

```bash
export GEMINI_API_KEY="your-gemini-api-key-here"
```

Or add it to your `~/.bashrc` or `~/.zshrc`:

```bash
echo 'export GEMINI_API_KEY="your-api-key"' >> ~/.bashrc
source ~/.bashrc
```

### Basic Usage

**Run locally:**

```bash
jac run code.jac
```

This will execute the example reviews included in the file.

## 📖 Usage Examples

### 1. Single File Review

Modify the `with entry:__main__` section in the code:

```jac
with entry:__main__ {
    my_code = """
    def calculate_total(items):
        sum = 0
        for i in range(len(items)):
            sum = sum + items[i]
        return sum
    """;

    root spawn CodeReviewer(
        code=my_code,
        language="python",
        context="Shopping cart calculation function",
        check_security=True,
        check_performance=True
    );
}
```

### 2. Batch Review Multiple Files

```jac
with entry:__main__ {
    files_to_review = [
        {
            "name": "utils.py",
            "code": "def add(a, b): return a + b",
            "context": "Math utilities"
        },
        {
            "name": "auth.py",
            "code": "password = input('Password: ')",
            "context": "Authentication module"
        }
    ];

    root spawn BatchReviewer(
        code_files=files_to_review,
        language="python"
    );
}
```

### 3. Quick Check Mode

```jac
with entry:__main__ {
    root spawn QuickCheck(
        code="def hello(): print('Hello')",
        language="python"
    );
}
```

## 🌐 Deploy as API Service

Transform your local code reviewer into a cloud-ready API with one command:

```bash
jac serve code.jac
```

The service will start on `http://localhost:8000` by default.

### API Endpoints

#### 1. Code Review Endpoint

**POST** `/CodeReviewer`

```bash
curl -X POST http://localhost:8000/CodeReviewer \
  -H "Content-Type: application/json" \
  -d '{
    "code": "def test(): pass",
    "language": "python",
    "context": "Test function",
    "check_security": true,
    "check_performance": true
  }'
```

**Request Body:**
```json
{
  "code": "string (required) - Code to review",
  "language": "string (required) - Programming language",
  "context": "string (optional) - Code context/description",
  "check_security": "boolean (optional) - Enable security checks",
  "check_performance": "boolean (optional) - Enable performance checks"
}
```

#### 2. Quick Check Endpoint

**POST** `/QuickCheck`

```bash
curl -X POST http://localhost:8000/QuickCheck \
  -H "Content-Type: application/json" \
  -d '{
    "code": "def hello(): pass",
    "language": "python"
  }'
```

#### 3. Batch Review Endpoint

**POST** `/BatchReviewer`

```bash
curl -X POST http://localhost:8000/BatchReviewer \
  -H "Content-Type: application/json" \
  -d '{
    "code_files": [
      {
        "name": "file1.py",
        "code": "def test(): pass",
        "context": "Test file"
      }
    ],
    "language": "python"
  }'
```

## 🔧 Supported Languages

- Python
- JavaScript
- TypeScript
- Java
- C++
- C#
- Go
- Rust
- PHP
- Ruby
- And more...

*(The AI model can analyze code in any programming language)*

## 📊 Review Output

The code review provides:

### Quality Score
- **0-100 rating** based on code quality, readability, and best practices

### Issues Found
- Specific problems identified in the code
- Clear descriptions of what needs fixing

### Strengths
- Positive aspects of the code
- What's done well

### Security Analysis
- Vulnerability detection with severity levels:
  - 🔴 Critical
  - 🟠 High
  - 🟡 Medium
  - 🟢 Low
- Exact location of issues
- Specific recommendations to fix

### Improvement Suggestions
- **Category**: Type of improvement (Performance, Readability, etc.)
- **Description**: What to improve and why
- **Code Suggestion**: Actual code to implement
- **Priority**: High/Medium/Low

### Complexity Analysis
- Cognitive complexity assessment
- Refactoring recommendations
- Simplification strategies

## ⚙️ Configuration

### Model Options

The code uses Gemini Flash by default. You can change the model:

```jac
# Use latest experimental version (faster)
glob llm = Model(
    model_name="gemini/gemini-2.0-flash-exp",
    verbose=True,
    temperature=0.7
);

# Use stable version
glob llm = Model(
    model_name="gemini/gemini-1.5-flash",
    verbose=False,
    temperature=0.5
);
```

### Temperature Settings

Control creativity vs. consistency:

- **0.2-0.3**: Focused, consistent (security analysis)
- **0.4-0.5**: Balanced (general reviews)
- **0.7-0.8**: Creative (summaries, suggestions)

## 🐛 Troubleshooting

### "Syntax Error" on line 3

**Issue**: Import syntax error

**Solution**: Ensure you're using the correct Jac version and import syntax. Try:

```jac
import:jac from byllm.llm, Model;
```

### "API Key not found"

**Issue**: Gemini API key not set

**Solution**: 
```bash
export GEMINI_API_KEY="your-key-here"
```

### "Module 'byllm' not found"

**Issue**: Missing dependency

**Solution**:
```bash
pip install byllm
```

### "Connection timeout"

**Issue**: Network or API connectivity

**Solution**: Check your internet connection and API key validity

## 📝 Example Output

```
==============================================================
🤖 AI Code Review - Powered by Gemini Flash
==============================================================
Language: python
Context: Utility functions with potential issues

🔍 Analyzing code quality with Gemini...

📊 Quality Score: 65/100

📝 Overall Assessment:
The code functions correctly but has several areas for improvement...

✅ Strengths:
  • Clear function names
  • Simple logic flow

⚠️  Issues Found:
  • Non-Pythonic iteration pattern
  • Direct None comparison
  • Hardcoded credentials

🔒 Security Analysis (Gemini Flash)...

🚨 Security Issues Detected:

  [HIGH] Hardcoded password in authentication
    📍 Location: Line 12, get_user_input function
    🔧 Fix: Use environment variables or secure vault

💡 Generating improvement suggestions...

🔧 Suggested Improvements:

  1. [High] Performance
     📋 Use built-in sum() function instead of manual loop
     💻 Suggested code:
     return sum(numbers)
```

## 🤝 Contributing

This is an open-source educational project. Feel free to:

- Report bugs
- Suggest features
- Submit improvements
- Share your use cases

## 📄 License

MIT License - feel free to use in your projects!

## 🔗 Resources

- [Jac Language Documentation](https://www.jac-lang.org/learn)
- [Google Gemini API](https://ai.google.dev/)
- [byllm Documentation](https://github.com/Jaseci-Labs/jaclang/tree/main/support/byllm)

## 💡 Tips for Best Results

1. **Provide context**: The more context you give, the better the review
2. **Review incrementally**: Review smaller code chunks for focused feedback
3. **Iterate**: Use suggestions to improve, then re-review
4. **Enable all checks**: Security and performance checks provide valuable insights
5. **Batch similar files**: Group related code files for consistent reviews

## 🎯 Use Cases

- **Code Reviews**: Automated pre-commit reviews
- **Learning**: Understand best practices and patterns
- **Refactoring**: Get suggestions for improving legacy code
- **Security Audits**: Identify vulnerabilities before deployment
- **Team Standards**: Ensure consistent code quality across projects

---

**Built with ❤️ using Jac Language and Google Gemini Flash API**

*Version 2.0 - Updated October 2025*