"""AI-Powered Code Review Assistant with Gemini Flash"""

import:py from byllm.llm { Model }
import:py os;

# Initialize Gemini Flash model
# Make sure to set your GEMINI_API_KEY environment variable
export GEMINI_API_KEY="AIzaSyAR9QA5U76OBURIxQiKeacYSPBnAr_Wt7o"
glob llm = Model(
    model_name="gemini/gemini-2.0-flash-exp",
    verbose=True,
    temperature=0.7
);

# Alternative: Use gemini-1.5-flash for stable version
# glob llm = Model(model_name="gemini/gemini-1.5-flash", verbose=True);

# Data structures for code review
obj CodeReview {
    has quality_score: int;
    has issues: list[str];
    has strengths: list[str];
    has overall_assessment: str;
}

obj Improvement {
    has category: str;
    has description: str;
    has code_suggestion: str;
    has priority: str;
}

obj SecurityIssue {
    has severity: str;
    has description: str;
    has location: str;
    has recommendation: str;
}

# AI-powered code review functions using Gemini Flash
"""Analyze code quality and provide comprehensive review.
Give a quality score from 0-100, list specific issues found,
highlight code strengths, and provide an overall assessment."""
def review_code_quality(
    code: str,
    language: str,
    context: str
) -> CodeReview by llm(method="ReasonEntail", temperature=0.3);

"""Suggest specific, actionable improvements for the given code issues.
For each issue, provide: category, detailed description, code suggestion, and priority level."""
def suggest_improvements(
    code_snippet: str,
    performance_issues: list
) -> list[Improvement] by llm(method="ReasonEntail");

"""Detect potential security vulnerabilities in the code.
For each vulnerability found, specify: severity (Critical/High/Medium/Low),
description, exact location in code, and specific recommendation to fix it."""
def detect_security_issues(
    code: str,
    language: str
) -> list[SecurityIssue] by llm(method="ReasonEntail", temperature=0.2);

"""Generate language-specific best practices recommendations.
Provide actionable advice based on the code patterns observed."""
def generate_best_practices(
    language: str,
    code_patterns: list[str]
) -> str by llm();

"""Analyze code complexity and suggest refactoring strategies.
Identify complex sections, calculate cognitive complexity, and recommend simplifications."""
def analyze_complexity(
    code: str,
    function_name: str
) -> str by llm(temperature=0.4);

"""Generate a creative, encouraging summary of the code review.
Make it motivating and highlight learning opportunities."""
def generate_review_summary(
    quality_score: int,
    total_issues: int,
    language: str
) -> str by llm(temperature=0.8);

# Node definitions
node review_session {
    has session_id: str;
    has language: str;
    has created_at: str;
    has reviews_count: int = 0;
}

node code_submission {
    has code: str;
    has context: str;
    has timestamp: str;
    has review_result: CodeReview | None = None;
}

# Walker for code review workflow
walker CodeReviewer {
    has code: str;
    has language: str;
    has context: str = "General code review";
    has check_security: bool = True;
    has check_performance: bool = True;

    can start with `root entry {
        # Create or connect to review session
        session = here ++> review_session(
            session_id=f"session_{here.reviews_count}",
            language=self.language,
            created_at="2025-10-01"
        );
        visit session;
    }

    can process_review with review_session entry {
        print(f"\n{'='*60}");
        print(f"🤖 AI Code Review - Powered by Gemini Flash");
        print(f"{'='*60}");
        print(f"Language: {self.language}");
        print(f"Context: {self.context}\n");

        # Perform main code quality review
        print("🔍 Analyzing code quality with Gemini...\n");
        review = review_code_quality(self.code, self.language, self.context);
        
        print(f"📊 Quality Score: {review.quality_score}/100\n");
        print(f"📝 Overall Assessment:\n{review.overall_assessment}\n");
        
        if review.strengths {
            print("✅ Strengths:");
            for strength in review.strengths {
                print(f"  • {strength}");
            }
            print();
        }
        
        if review.issues {
            print("⚠️  Issues Found:");
            for issue in review.issues {
                print(f"  • {issue}");
            }
            print();
        }

        # Check for security issues if enabled
        if self.check_security {
            print("🔒 Security Analysis (Gemini Flash)...\n");
            security_issues = detect_security_issues(self.code, self.language);
            
            if security_issues {
                print("🚨 Security Issues Detected:");
                for issue in security_issues {
                    print(f"\n  [{issue.severity}] {issue.description}");
                    print(f"    📍 Location: {issue.location}");
                    print(f"    🔧 Fix: {issue.recommendation}");
                }
                print();
            } else {
                print("✓ No security issues detected\n");
            }
        }

        # Suggest improvements if issues found
        if review.issues and self.check_performance {
            print("💡 Generating improvement suggestions...\n");
            improvements = suggest_improvements(self.code, review.issues);
            
            if improvements {
                print("🔧 Suggested Improvements:");
                for i, improvement in enumerate(improvements, 1) {
                    print(f"\n  {i}. [{improvement.priority}] {improvement.category}");
                    print(f"     📋 {improvement.description}");
                    if improvement.code_suggestion {
                        print(f"     💻 Suggested code:");
                        print(f"     {improvement.code_suggestion}");
                    }
                }
                print();
            }
        }

        # Analyze code complexity
        print("📈 Complexity Analysis...\n");
        complexity = analyze_complexity(self.code, "main_function");
        print(f"{complexity}\n");

        # Generate motivating summary
        summary = generate_review_summary(
            review.quality_score,
            len(review.issues),
            self.language
        );
        print(f"🎯 Review Summary:\n{summary}\n");

        # Store review result
        submission = here ++> code_submission(
            code=self.code,
            context=self.context,
            timestamp="2025-10-01T12:00:00",
            review_result=review
        );

        here.reviews_count += 1;
        print(f"{'='*60}");
        print(f"✅ Review Complete! Session reviews: {here.reviews_count}");
        print(f"{'='*60}\n");
    }
}

# Walker for batch code review
walker BatchReviewer {
    has code_files: list[dict];
    has language: str;

    can start with `root entry {
        print(f"\n🔄 Batch Review - Analyzing {len(self.code_files)} files with Gemini Flash\n");
        
        for idx, file_info in enumerate(self.code_files, 1) {
            print(f"\n{'─'*60}");
            print(f"📁 File {idx}/{len(self.code_files)}: {file_info['name']}");
            print(f"{'─'*60}");
            
            reviewer = spawn CodeReviewer(
                code=file_info['code'],
                language=self.language,
                context=file_info.get('context', 'Batch review')
            );
            root spawn reviewer;
        }
        
        print(f"\n✅ Batch review completed for all {len(self.code_files)} files!\n");
    }
}

# Walker for quick code check
walker QuickCheck {
    has code: str;
    has language: str;

    can start with `root entry {
        print("\n⚡ Quick Check Mode - Fast analysis with Gemini Flash\n");
        print(f"Code length: {len(self.code)} characters\n");
        
        # Quick review without deep analysis
        review = review_code_quality(self.code, self.language, "Quick check");
        
        print(f"Score: {review.quality_score}/100");
        print(f"Issues: {len(review.issues)}");
        print(f"Assessment: {review.overall_assessment}\n");
    }
}

# CLI and API entry point
with entry:__main__ {
    print("\n" + "="*70);
    print("  🤖 AI-POWERED CODE REVIEW ASSISTANT");
    print("  Powered by Google Gemini Flash API");
    print("="*70 + "\n");
    
    # Check for API key
    print("💡 Make sure GEMINI_API_KEY is set in your environment\n");
    
    # Example 1: Single file review with common issues
    sample_code = """
def calculate_sum(numbers):
    total = 0
    for i in range(len(numbers)):
        total = total + numbers[i]
    return total

def process_data(data):
    result = []
    for item in data:
        if item != None:
            result.append(item * 2)
    return result

def get_user_input():
    password = input('Enter password: ')
    if password == 'admin123':
        return True
    return False
""";

    root spawn CodeReviewer(
        code=sample_code,
        language="python",
        context="Utility functions with potential issues",
        check_security=True,
        check_performance=True
    );

    # Example 2: Batch review
    batch_files = [
        {
            "name": "math_utils.py",
            "code": "def add(a, b):\n    return a + b\n\ndef multiply(x, y):\n    return x * y",
            "context": "Math utility functions"
        },
        {
            "name": "auth.py", 
            "code": "password = input('Password: ')\nif password == 'admin':\n    print('Access granted')\nelse:\n    print('Denied')",
            "context": "Authentication - needs security review"
        }
    ];

    root spawn BatchReviewer(
        code_files=batch_files,
        language="python"
    );

    # Example 3: Quick check
    quick_code = "def hello(): print('Hello World')";
    root spawn QuickCheck(code=quick_code, language="python");
}

# 🚀 DEPLOYMENT OPTIONS:
#
# 1. Run locally:
#    export GEMINI_API_KEY="your-api-key"
#    jac run code_review_assistant.jac
#
# 2. Deploy as API service:
#    jac serve code_review_assistant.jac
#
# 3. API Usage:
#    POST http://localhost:8000/CodeReviewer
#    {
#      "code": "your code here",
#      "language": "python",
#      "context": "Description",
#      "check_security": true,
#      "check_performance": true
#    }
#
# 4. Quick Check API:
#    POST http://localhost:8000/QuickCheck
#    {
#      "code": "def hello(): pass",
#      "language": "python"
#    }
#
# 5. Batch Review API:
#    POST http://localhost:8000/BatchReviewer
#    {
#      "code_files": [...],
#      "language": "python"
#    }