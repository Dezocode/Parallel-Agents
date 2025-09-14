#!/bin/bash

# =============================================================================
# PARALLEL REQUEST ORCHESTRATION SYSTEM
# =============================================================================
# Canonizes user requests, ensures architectural compliance, guides agent
# clarification, and manages the complete approval workflow before parallel
# development implementation begins.

set -e

# Color scheme for terminal output
GREEN='\033[0;32m'
BRIGHT_GREEN='\033[1;32m'
PALE_GREEN='\033[38;5;28m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASE_DIR="$(dirname "$SCRIPT_DIR")"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Session Management
SESSIONS_DIR="$BASE_DIR/parallel-sessions"
mkdir -p "$SESSIONS_DIR"

show_usage() {
    echo -e "${BRIGHT_GREEN}╔══════════════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BRIGHT_GREEN}║                    PARALLEL REQUEST ORCHESTRATION SYSTEM                     ║${NC}"
    echo -e "${BRIGHT_GREEN}║              Canonical Request Processing & Compliance Validation            ║${NC}"
    echo -e "${BRIGHT_GREEN}╚══════════════════════════════════════════════════════════════════════════════╝${NC}"
    echo
    echo -e "${GREEN}Usage: $0 \"<user_request>\" [project_path] [audit_report_path]${NC}"
    echo
    echo -e "${PALE_GREEN}Arguments:${NC}"
    echo -e "  ${YELLOW}user_request${NC}        - Natural language description of what needs to be built/fixed"
    echo -e "  ${YELLOW}project_path${NC}        - Optional: Path to target project (defaults to current directory)"
    echo -e "  ${YELLOW}audit_report_path${NC}   - Optional: Path to audit report for compliance-driven development"
    echo
    echo -e "${PALE_GREEN}Examples:${NC}"
    echo -e "  ${BLUE}$0 \"Fix the homepage component loading issues and improve performance\"${NC}"
    echo -e "  ${BLUE}$0 \"Implement user authentication with OAuth and session management\" /path/to/project${NC}"
    echo -e "  ${BLUE}$0 \"Resolve all critical security issues from the audit report\" /path/to/project /path/to/audit.md${NC}"
    echo
    echo -e "${PALE_GREEN}Workflow:${NC}"
    echo -e "  1. ${CYAN}Canonization${NC}: Process and structure the user request"
    echo -e "  2. ${CYAN}Compliance Check${NC}: Validate against current architecture"
    echo -e "  3. ${CYAN}Agent Clarification${NC}: Starting agent asks 2 clarifying questions"
    echo -e "  4. ${CYAN}Request Digestion${NC}: Create structured implementation plan"
    echo -e "  5. ${CYAN}Approval Workflow${NC}: Additional agents review and approve templates"
    echo -e "  6. ${CYAN}Session Creation${NC}: Set up isolated development environment"
    echo -e "  7. ${CYAN}Implementation${NC}: Begin coordinated parallel development"
    echo
}

# Check arguments
if [ $# -lt 1 ]; then
    show_usage
    exit 1
fi

USER_REQUEST="$1"
PROJECT_PATH="${2:-$(pwd)}"
AUDIT_REPORT_PATH="$3"

# Validate project path
if [ ! -d "$PROJECT_PATH" ]; then
    echo -e "${RED}❌ Error: Project path '$PROJECT_PATH' does not exist${NC}"
    exit 1
fi

# Create unique session identifier
SESSION_ID="session-${TIMESTAMP}"
SESSION_DIR="$SESSIONS_DIR/$SESSION_ID"
mkdir -p "$SESSION_DIR"

echo -e "${BRIGHT_GREEN}╔══════════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BRIGHT_GREEN}║                    PARALLEL REQUEST ORCHESTRATION INITIATED                  ║${NC}"
echo -e "${BRIGHT_GREEN}╚══════════════════════════════════════════════════════════════════════════════╝${NC}"
echo
echo -e "${GREEN}📋 Session ID: $SESSION_ID${NC}"
echo -e "${GREEN}📂 Session Directory: $SESSION_DIR${NC}"
echo -e "${GREEN}🎯 User Request: $USER_REQUEST${NC}"
echo -e "${GREEN}📍 Target Project: $PROJECT_PATH${NC}"
if [ -n "$AUDIT_REPORT_PATH" ]; then
    echo -e "${GREEN}📊 Audit Report: $AUDIT_REPORT_PATH${NC}"
fi
echo

# =============================================================================
# PHASE 1: REQUEST CANONIZATION
# =============================================================================
echo -e "${PALE_GREEN}🔍 PHASE 1: REQUEST CANONIZATION${NC}"
echo "─────────────────────────────────────────────────────────────────"

# Analyze request type and complexity
REQUEST_TYPE="unknown"
COMPLEXITY_LEVEL="medium"
AUDIT_RELATED=false

# Request type classification
if echo "$USER_REQUEST" | grep -qi "fix\|bug\|error\|issue\|problem"; then
    REQUEST_TYPE="bug_fix"
elif echo "$USER_REQUEST" | grep -qi "implement\|add\|create\|build\|develop"; then
    REQUEST_TYPE="feature_implementation"  
elif echo "$USER_REQUEST" | grep -qi "improve\|enhance\|optimize\|refactor"; then
    REQUEST_TYPE="enhancement"
elif echo "$USER_REQUEST" | grep -qi "audit\|security\|compliance\|vulnerability"; then
    REQUEST_TYPE="audit_response"
    AUDIT_RELATED=true
elif echo "$USER_REQUEST" | grep -qi "test\|testing\|coverage"; then
    REQUEST_TYPE="testing"
else
    REQUEST_TYPE="general_development"
fi

# Complexity assessment
WORD_COUNT=$(echo "$USER_REQUEST" | wc -w)
if [ "$WORD_COUNT" -lt 5 ]; then
    COMPLEXITY_LEVEL="low"
elif [ "$WORD_COUNT" -gt 15 ]; then
    COMPLEXITY_LEVEL="high"
fi

# Check for multiple requirements
if echo "$USER_REQUEST" | grep -q "and\|also\|additionally\|plus"; then
    COMPLEXITY_LEVEL="high"
fi

echo -e "${GREEN}📊 Request Analysis:${NC}"
echo -e "${PALE_GREEN}   • Type: $REQUEST_TYPE${NC}"
echo -e "${PALE_GREEN}   • Complexity: $COMPLEXITY_LEVEL${NC}"
echo -e "${PALE_GREEN}   • Audit Related: $AUDIT_RELATED${NC}"
echo -e "${PALE_GREEN}   • Word Count: $WORD_COUNT${NC}"

# Create canonical request document
cat > "$SESSION_DIR/canonical-request.md" << EOF
# Canonical Request Document

**Session ID**: $SESSION_ID  
**Timestamp**: $(date -u '+%Y-%m-%d %H:%M:%S UTC')  
**Status**: Canonized

## Original User Request
\`\`\`
$USER_REQUEST
\`\`\`

## Request Analysis
- **Type**: $REQUEST_TYPE
- **Complexity Level**: $COMPLEXITY_LEVEL
- **Audit Related**: $AUDIT_RELATED
- **Target Project**: $PROJECT_PATH
- **Audit Report**: ${AUDIT_REPORT_PATH:-"None provided"}

## Request Classification
- **Word Count**: $WORD_COUNT words
- **Detected Keywords**: 
$(echo "$USER_REQUEST" | tr '[:upper:]' '[:lower:]' | grep -oE '\b(fix|bug|implement|add|create|build|improve|enhance|optimize|refactor|audit|security|test)\b' | sort | uniq | sed 's/^/  - /')

## Next Phase
Ready for architectural compliance validation and agent clarification.
EOF

echo -e "${GREEN}✅ Request canonized and documented${NC}"
echo

# =============================================================================  
# PHASE 2: ARCHITECTURAL COMPLIANCE CHECK
# =============================================================================
echo -e "${PALE_GREEN}🏗️  PHASE 2: ARCHITECTURAL COMPLIANCE CHECK${NC}"
echo "─────────────────────────────────────────────────────────────────"

# Analyze project architecture
PROJECT_TYPE="unknown"
FRAMEWORK_DETECTED="none"
COMPLIANCE_ISSUES=()

# Detect project type and framework
if [ -f "$PROJECT_PATH/package.json" ]; then
    PROJECT_TYPE="nodejs"
    if grep -q "next" "$PROJECT_PATH/package.json"; then
        FRAMEWORK_DETECTED="nextjs"
    elif grep -q "react" "$PROJECT_PATH/package.json"; then
        FRAMEWORK_DETECTED="react"
    elif grep -q "vue" "$PROJECT_PATH/package.json"; then
        FRAMEWORK_DETECTED="vue"
    fi
elif [ -f "$PROJECT_PATH/requirements.txt" ] || [ -f "$PROJECT_PATH/setup.py" ]; then
    PROJECT_TYPE="python"
    if [ -d "$PROJECT_PATH/django" ] || grep -q "django" "$PROJECT_PATH/requirements.txt" 2>/dev/null; then
        FRAMEWORK_DETECTED="django"
    elif grep -q "flask" "$PROJECT_PATH/requirements.txt" 2>/dev/null; then
        FRAMEWORK_DETECTED="flask"
    fi
elif [ -f "$PROJECT_PATH/composer.json" ]; then
    PROJECT_TYPE="php"
elif [ -f "$PROJECT_PATH/Cargo.toml" ]; then
    PROJECT_TYPE="rust"
fi

# Check for architectural compliance patterns
if [ "$PROJECT_TYPE" = "nodejs" ]; then
    # Check for common Node.js architectural patterns
    if [ ! -f "$PROJECT_PATH/src" ] && [ ! -d "$PROJECT_PATH/app" ]; then
        COMPLIANCE_ISSUES+=("Missing standard source directory structure")
    fi
    
    # Check for TypeScript usage
    if [ -f "$PROJECT_PATH/tsconfig.json" ]; then
        FRAMEWORK_DETECTED="${FRAMEWORK_DETECTED}_typescript"
    fi
fi

# Check for existing documentation
DOCUMENTATION_SCORE=0
if [ -f "$PROJECT_PATH/README.md" ]; then
    ((DOCUMENTATION_SCORE++))
fi
if [ -d "$PROJECT_PATH/docs" ]; then
    ((DOCUMENTATION_SCORE++))
fi
if [ -f "$PROJECT_PATH/ARCHITECTURE.md" ] || [ -f "$PROJECT_PATH/architecture.md" ]; then
    ((DOCUMENTATION_SCORE++))
fi

# Check for testing setup
TESTING_SCORE=0
if [ -d "$PROJECT_PATH/test" ] || [ -d "$PROJECT_PATH/tests" ] || [ -d "$PROJECT_PATH/__tests__" ]; then
    ((TESTING_SCORE++))
fi
if [ -f "$PROJECT_PATH/jest.config.js" ] || [ -f "$PROJECT_PATH/vitest.config.js" ]; then
    ((TESTING_SCORE++))
fi

echo -e "${GREEN}🔍 Architecture Analysis:${NC}"
echo -e "${PALE_GREEN}   • Project Type: $PROJECT_TYPE${NC}"
echo -e "${PALE_GREEN}   • Framework: $FRAMEWORK_DETECTED${NC}"
echo -e "${PALE_GREEN}   • Documentation Score: $DOCUMENTATION_SCORE/3${NC}"
echo -e "${PALE_GREEN}   • Testing Score: $TESTING_SCORE/2${NC}"
echo -e "${PALE_GREEN}   • Compliance Issues: ${#COMPLIANCE_ISSUES[@]}${NC}"

# Create architectural compliance report
cat > "$SESSION_DIR/architectural-compliance.md" << EOF
# Architectural Compliance Report

**Session ID**: $SESSION_ID  
**Analysis Date**: $(date -u '+%Y-%m-%d %H:%M:%S UTC')

## Project Analysis
- **Type**: $PROJECT_TYPE
- **Framework**: $FRAMEWORK_DETECTED
- **Documentation Score**: $DOCUMENTATION_SCORE/3
- **Testing Score**: $TESTING_SCORE/2

## Compliance Assessment
$(if [ ${#COMPLIANCE_ISSUES[@]} -eq 0 ]; then
    echo "✅ **Status**: COMPLIANT - No architectural issues detected"
else
    echo "⚠️  **Status**: NEEDS ATTENTION - ${#COMPLIANCE_ISSUES[@]} issue(s) detected"
    for issue in "${COMPLIANCE_ISSUES[@]}"; do
        echo "- $issue"
    done
fi)

## Recommended Approach
Based on the analysis, the following approach is recommended:
- **Complexity**: $COMPLEXITY_LEVEL
- **Parallel Development**: $([ "$COMPLEXITY_LEVEL" = "high" ] && echo "Highly recommended" || echo "Beneficial")
- **Audit Integration**: $([ "$AUDIT_RELATED" = true ] && echo "Required" || echo "Not needed")

## Next Phase
Ready for starting agent clarification and request digestion.
EOF

if [ ${#COMPLIANCE_ISSUES[@]} -gt 0 ]; then
    echo -e "${YELLOW}⚠️  Compliance issues detected - will be addressed in implementation${NC}"
else
    echo -e "${GREEN}✅ Architecture compliant - ready for parallel development${NC}"
fi
echo

# =============================================================================
# PHASE 3: STARTING AGENT CLARIFICATION
# =============================================================================
echo -e "${PALE_GREEN}🤖 PHASE 3: STARTING AGENT CLARIFICATION${NC}"
echo "─────────────────────────────────────────────────────────────────"

# Generate clarifying questions based on request type and analysis
CLARIFYING_QUESTIONS=()

case "$REQUEST_TYPE" in
    "bug_fix")
        CLARIFYING_QUESTIONS+=("What specific symptoms or error messages are you experiencing, and in which parts of the application do they occur?")
        CLARIFYING_QUESTIONS+=("What is the expected behavior, and are there any recent changes that might have caused this issue?")
        ;;
    "feature_implementation")
        CLARIFYING_QUESTIONS+=("What are the core user workflows this feature should support, and how should it integrate with existing functionality?")
        CLARIFYING_QUESTIONS+=("Are there any specific technical constraints, performance requirements, or third-party integrations to consider?")
        ;;
    "enhancement")
        CLARIFYING_QUESTIONS+=("What specific aspects need improvement (performance, user experience, maintainability), and what metrics define success?")
        CLARIFYING_QUESTIONS+=("Are there any existing pain points or limitations that should be addressed as part of this enhancement?")
        ;;
    "audit_response")
        CLARIFYING_QUESTIONS+=("Which audit findings should be prioritized first (critical security issues, performance problems, code quality), and are there any business constraints on changes?")
        CLARIFYING_QUESTIONS+=("What is the acceptable timeline for resolution, and should fixes be implemented incrementally or as a comprehensive update?")
        ;;
    "testing")
        CLARIFYING_QUESTIONS+=("What type of testing coverage is needed (unit, integration, e2e), and are there specific scenarios or edge cases to focus on?")
        CLARIFYING_QUESTIONS+=("Should the testing strategy include performance testing, accessibility testing, or other specialized testing approaches?")
        ;;
    *)
        CLARIFYING_QUESTIONS+=("What are the key success criteria for this request, and how will you know when it's successfully completed?")
        CLARIFYING_QUESTIONS+=("Are there any technical preferences, constraints, or existing patterns in the codebase that should guide the implementation approach?")
        ;;
esac

echo -e "${GREEN}🎯 Starting Agent Analysis Complete${NC}"
echo -e "${PALE_GREEN}   Request Type: $REQUEST_TYPE${NC}"
echo -e "${PALE_GREEN}   Clarification Questions Prepared: ${#CLARIFYING_QUESTIONS[@]}${NC}"
echo

# Create starting agent clarification template
cat > "$SESSION_DIR/starting-agent-clarification.md" << EOF
# Starting Agent Clarification Protocol

**Session ID**: $SESSION_ID  
**Agent Role**: Starting Agent (Request Processor)  
**Phase**: Clarification & Digestion

## Original Request Analysis
- **User Request**: $USER_REQUEST
- **Type**: $REQUEST_TYPE
- **Complexity**: $COMPLEXITY_LEVEL
- **Project**: $PROJECT_PATH

## Clarifying Questions for User

### Question 1:
${CLARIFYING_QUESTIONS[0]}

### Question 2:
${CLARIFYING_QUESTIONS[1]}

## Instructions for Starting Agent

1. **Present these questions** to the user and wait for detailed responses
2. **Analyze the responses** in context of the original request and architectural analysis
3. **Create a structured implementation plan** that addresses both the original request and clarified requirements
4. **Generate the digested session document** following the template below

## Digested Session Template

When you have the user's responses, create \`agentsdigestedsession1.md\` with:

\`\`\`markdown
# Agent Digested Session Report #1

## Timestamp: [ISO datetime]
## Phase: Request Digestion Complete

### Original Request Context:
- **User Request**: $USER_REQUEST
- **Clarification Responses**: [Insert user responses to both questions]
- **Implementation Scope**: [Define clear scope based on clarifications]

### Technical Implementation Plan:
- **Architecture Approach**: [How this fits with existing architecture]
- **Key Components**: [What needs to be built/modified]
- **Dependencies**: [External/internal dependencies identified]
- **Risk Assessment**: [Potential challenges and mitigation strategies]

### Parallel Development Strategy:
- **Agent A Focus**: [Specific responsibilities for logic/backend agent]
- **Agent B Focus**: [Specific responsibilities for UI/UX agent]  
- **Coordination Points**: [Key integration moments between agents]
- **Success Metrics**: [How to measure successful completion]

### Next Steps:
1. Copy ParallelAgents directory to session
2. Set up agentsparalleldefine.sh with digested requirements
3. Request approval from additional agent before implementation
4. Begin coordinated parallel development

### Ready for Approval Phase: YES/NO
\`\`\`

## Next Actions
1. Wait for user responses to clarifying questions
2. Process responses and create comprehensive implementation plan
3. Generate agentsdigestedsession1.md with complete analysis
4. Proceed to approval workflow phase
EOF

echo -e "${BRIGHT_GREEN}📋 CLARIFICATION QUESTIONS FOR USER:${NC}"
echo
echo -e "${YELLOW}Question 1:${NC}"
echo -e "${CYAN}${CLARIFYING_QUESTIONS[0]}${NC}"
echo
echo -e "${YELLOW}Question 2:${NC}"
echo -e "${CYAN}${CLARIFYING_QUESTIONS[1]}${NC}"
echo
echo -e "${PALE_GREEN}Please provide detailed responses to both questions. The starting agent will use these responses to create a comprehensive implementation plan and digested session document.${NC}"
echo
echo -e "${GREEN}📁 Session documents created in: $SESSION_DIR${NC}"
echo -e "${GREEN}📋 Next: Provide responses for agent digestion phase${NC}"
echo

# =============================================================================
# PHASE 4: SESSION PREPARATION (Ready for Agent Responses)
# =============================================================================

# Create session status tracking
cat > "$SESSION_DIR/session-status.json" << EOF
{
  "session_id": "$SESSION_ID",
  "created": "$(date -u '+%Y-%m-%dT%H:%M:%SZ')",
  "status": "awaiting_clarification",
  "phase": "starting_agent_questions",
  "user_request": "$USER_REQUEST",
  "project_path": "$PROJECT_PATH",
  "audit_report": "${AUDIT_REPORT_PATH:-null}",
  "request_analysis": {
    "type": "$REQUEST_TYPE",
    "complexity": "$COMPLEXITY_LEVEL", 
    "audit_related": $AUDIT_RELATED,
    "project_type": "$PROJECT_TYPE",
    "framework": "$FRAMEWORK_DETECTED"
  },
  "clarification_questions": [
    "${CLARIFYING_QUESTIONS[0]}",
    "${CLARIFYING_QUESTIONS[1]}"
  ],
  "next_phase": "agent_digestion",
  "parallel_agents_ready": false,
  "approval_pending": false
}
EOF

# Create continuation script for after responses
cat > "$SESSION_DIR/continue-after-clarification.sh" << 'EOF'
#!/bin/bash

# =============================================================================
# CONTINUATION AFTER CLARIFICATION RESPONSES
# =============================================================================
# Run this script after user provides responses to clarifying questions
# and starting agent creates the agentsdigestedsession1.md document

set -e

SESSION_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PARALLEL_AGENTS_SOURCE="$(dirname "$SESSION_DIR")/ParallelAgents"

# Color scheme
GREEN='\033[0;32m'
BRIGHT_GREEN='\033[1;32m'
PALE_GREEN='\033[38;5;28m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BRIGHT_GREEN}╔══════════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BRIGHT_GREEN}║                    CONTINUING PARALLEL REQUEST ORCHESTRATION                 ║${NC}"
echo -e "${BRIGHT_GREEN}╚══════════════════════════════════════════════════════════════════════════════╝${NC}"
echo

# Check for digested session document
if [ ! -f "$SESSION_DIR/agentsdigestedsession1.md" ]; then
    echo -e "${RED}❌ Missing agentsdigestedsession1.md${NC}"
    echo -e "${YELLOW}Starting agent must create this document after user provides clarification responses${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Found agentsdigestedsession1.md - proceeding with session setup${NC}"

# =============================================================================
# PHASE 5: COPY PARALLELAGENTS DIRECTORY
# =============================================================================
echo -e "${PALE_GREEN}📁 PHASE 5: COPYING PARALLELAGENTS DIRECTORY${NC}"
echo "─────────────────────────────────────────────────────────────────"

if [ ! -d "$PARALLEL_AGENTS_SOURCE" ]; then
    echo -e "${RED}❌ ParallelAgents source directory not found: $PARALLEL_AGENTS_SOURCE${NC}"
    exit 1
fi

# Copy ParallelAgents directory to session
cp -r "$PARALLEL_AGENTS_SOURCE" "$SESSION_DIR/ParallelAgents"
echo -e "${GREEN}✅ ParallelAgents directory copied to session${NC}"

# =============================================================================
# PHASE 6: APPROVAL WORKFLOW SETUP
# =============================================================================
echo -e "${PALE_GREEN}🔍 PHASE 6: APPROVAL WORKFLOW SETUP${NC}"
echo "─────────────────────────────────────────────────────────────────"

# Create approval tracking directory
mkdir -p "$SESSION_DIR/approvals"

# Generate approval request template
cat > "$SESSION_DIR/approvals/approval-request-template.md" << 'EOA'
# Approval Request for Parallel Development Session

**Reviewing Agent**: [Agent Name/Role]  
**Review Date**: [Date]  
**Session ID**: [From session-status.json]

## Request Summary
[Extract from agentsdigestedsession1.md]

## Implementation Plan Review
[Review the technical implementation plan]

## Architecture Compliance Assessment
[Review architectural compliance and approach]

## Risk Assessment
[Identify potential risks and mitigation strategies]

## Template Validation
- [ ] Discovery template appropriate for request scope
- [ ] Agent A template aligned with backend/logic requirements  
- [ ] Agent B template aligned with UI/UX requirements
- [ ] Coordination scripts suitable for complexity level
- [ ] Documentation patterns adequate for project type

## Approval Decision

### Status: [APPROVED / NEEDS_REVISION / REJECTED]

### Considerations:
- [List key considerations and concerns]
- [Specific recommendations or modifications needed]
- [Risk mitigation suggestions]

### Approval Conditions:
- [Any conditions that must be met before implementation]
- [Monitoring requirements during implementation]
- [Success criteria validation]

**Reviewer Signature**: [Agent Name]  
**Approval Date**: [Date if approved]

---

## Instructions for Implementation (If Approved)
1. Run agentsparalleldefine.sh with digested requirements
2. Begin coordinated parallel development following approved templates
3. Monitor progress against approval conditions
4. Document completion with reference to this approval
EOA

# Create approval coordinator script
cat > "$SESSION_DIR/approvals/request-approval.sh" << 'EOB'
#!/bin/bash

# Request approval from reviewing agent
SESSION_DIR="$(dirname "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)")"
APPROVALS_DIR="$SESSION_DIR/approvals"

echo "=== APPROVAL REQUEST ==="
echo "Session: $(basename "$SESSION_DIR")"
echo
echo "1. Review agentsdigestedsession1.md in session directory"
echo "2. Copy approval-request-template.md to approval-[agent-name].md"  
echo "3. Fill out complete approval form"
echo "4. Set status to APPROVED/NEEDS_REVISION/REJECTED"
echo "5. Run check-approvals.sh to validate approval status"
echo
echo "Session directory: $SESSION_DIR"
echo "Approvals directory: $APPROVALS_DIR"
EOB

chmod +x "$SESSION_DIR/approvals/request-approval.sh"

# Create approval status checker
cat > "$SESSION_DIR/approvals/check-approvals.sh" << 'EOC'
#!/bin/bash

# Check approval status and proceed if approved
SESSION_DIR="$(dirname "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)")"
APPROVALS_DIR="$SESSION_DIR/approvals"

APPROVED=false
NEEDS_REVISION=false
REJECTED=false

# Scan for approval files
for approval_file in "$APPROVALS_DIR"/approval-*.md; do
    if [ -f "$approval_file" ]; then
        if grep -q "Status:.*APPROVED" "$approval_file"; then
            APPROVED=true
            echo "✅ Approval found: $(basename "$approval_file")"
        elif grep -q "Status:.*NEEDS_REVISION" "$approval_file"; then
            NEEDS_REVISION=true
            echo "⚠️  Revision requested: $(basename "$approval_file")"
        elif grep -q "Status:.*REJECTED" "$approval_file"; then
            REJECTED=true
            echo "❌ Rejection found: $(basename "$approval_file")"
        fi
    fi
done

if [ "$REJECTED" = true ]; then
    echo
    echo "❌ SESSION REJECTED - Implementation blocked"
    exit 1
elif [ "$NEEDS_REVISION" = true ]; then
    echo  
    echo "⚠️  SESSION NEEDS REVISION - Address concerns before proceeding"
    exit 1
elif [ "$APPROVED" = true ]; then
    echo
    echo "✅ SESSION APPROVED - Ready for implementation"
    echo "Next: Run begin-implementation.sh"
    exit 0
else
    echo
    echo "⏳ NO APPROVALS YET - Waiting for reviewing agent approval"
    exit 1
fi
EOC

chmod +x "$SESSION_DIR/approvals/check-approvals.sh"

echo -e "${GREEN}✅ Approval workflow setup complete${NC}"
echo -e "${PALE_GREEN}   • Template created for reviewing agents${NC}"
echo -e "${PALE_GREEN}   • Approval coordinator script ready${NC}"
echo -e "${PALE_GREEN}   • Status checker script ready${NC}"

# =============================================================================
# PHASE 7: IMPLEMENTATION PREPARATION
# =============================================================================
echo -e "${PALE_GREEN}🚀 PHASE 7: IMPLEMENTATION PREPARATION${NC}"
echo "─────────────────────────────────────────────────────────────────"

# Create implementation starter script
cat > "$SESSION_DIR/begin-implementation.sh" << 'EOD'
#!/bin/bash

# Begin parallel development implementation after approval
set -e

SESSION_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PARALLEL_AGENTS_DIR="$SESSION_DIR/ParallelAgents"

# Color scheme
GREEN='\033[0;32m'
BRIGHT_GREEN='\033[1;32m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BRIGHT_GREEN}╔══════════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BRIGHT_GREEN}║                    BEGINNING PARALLEL DEVELOPMENT IMPLEMENTATION             ║${NC}"
echo -e "${BRIGHT_GREEN}╚══════════════════════════════════════════════════════════════════════════════╝${NC}"
echo

# Check approvals first
if ! "$SESSION_DIR/approvals/check-approvals.sh"; then
    echo -e "${RED}❌ Cannot begin implementation - approval required${NC}"
    exit 1
fi

# Extract implementation details from digested session
if [ ! -f "$SESSION_DIR/agentsdigestedsession1.md" ]; then
    echo -e "${RED}❌ Missing agentsdigestedsession1.md${NC}"
    exit 1
fi

# Parse project details from session documents
PROJECT_NAME=$(grep -o "Project:.*" "$SESSION_DIR/agentsdigestedsession1.md" | head -1 | cut -d: -f2- | xargs)
if [ -z "$PROJECT_NAME" ]; then
    PROJECT_NAME="digested-session-implementation"
fi

PROJECT_DESCRIPTION=$(grep -A3 "Implementation Scope:" "$SESSION_DIR/agentsdigestedsession1.md" | tail -1 | xargs)
if [ -z "$PROJECT_DESCRIPTION" ]; then
    PROJECT_DESCRIPTION="Implementation based on digested session requirements"
fi

PROJECT_PATH=$(grep -o "Project Path:.*" "$SESSION_DIR/session-status.json" | cut -d'"' -f4)
if [ -z "$PROJECT_PATH" ]; then
    PROJECT_PATH=$(pwd)
fi

echo -e "${GREEN}🎯 Implementation Details:${NC}"
echo -e "${GREEN}   Project: $PROJECT_NAME${NC}"
echo -e "${GREEN}   Description: $PROJECT_DESCRIPTION${NC}"
echo -e "${GREEN}   Path: $PROJECT_PATH${NC}"

# Check for audit report
AUDIT_REPORT=""
if grep -q '"audit_report":' "$SESSION_DIR/session-status.json" && ! grep -q '"audit_report": null' "$SESSION_DIR/session-status.json"; then
    AUDIT_REPORT=$(grep -o '"audit_report": "[^"]*"' "$SESSION_DIR/session-status.json" | cut -d'"' -f4)
    echo -e "${GREEN}   Audit Report: $AUDIT_REPORT${NC}"
fi

echo

# Run agentsparalleldefine.sh with extracted parameters
cd "$PARALLEL_AGENTS_DIR"

if [ -n "$AUDIT_REPORT" ] && [ -f "$AUDIT_REPORT" ]; then
    echo -e "${GREEN}🔍 Starting audit-driven parallel development...${NC}"
    ./agentsparalleldefine.sh "$PROJECT_NAME" "$PROJECT_DESCRIPTION" "$PROJECT_PATH" "$AUDIT_REPORT"
else
    echo -e "${GREEN}⚡ Starting enhanced parallel development...${NC}"
    ./agentsparalleldefine.sh "$PROJECT_NAME" "$PROJECT_DESCRIPTION" "$PROJECT_PATH"
fi

# Update session status
jq '.status = "implementation_started" | .phase = "parallel_development" | .implementation_started = now' \
   "$SESSION_DIR/session-status.json" > "$SESSION_DIR/session-status.json.tmp" && \
   mv "$SESSION_DIR/session-status.json.tmp" "$SESSION_DIR/session-status.json"

echo -e "${BRIGHT_GREEN}✅ Parallel development implementation started successfully!${NC}"
echo -e "${GREEN}📁 Check the generated parallel environment for coordination scripts${NC}"
EOD

chmod +x "$SESSION_DIR/begin-implementation.sh"

echo -e "${GREEN}✅ Implementation preparation complete${NC}"

# Update session status
jq '.status = "ready_for_approval" | .phase = "approval_workflow" | .parallel_agents_ready = true | .approval_pending = true' \
   "$SESSION_DIR/session-status.json" > "$SESSION_DIR/session-status.json.tmp" && \
   mv "$SESSION_DIR/session-status.json.tmp" "$SESSION_DIR/session-status.json"

echo
echo -e "${BRIGHT_GREEN}╔══════════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BRIGHT_GREEN}║                    SESSION SETUP COMPLETE - READY FOR APPROVAL               ║${NC}"
echo -e "${BRIGHT_GREEN}╚══════════════════════════════════════════════════════════════════════════════╝${NC}"
echo
echo -e "${GREEN}📋 Next Steps:${NC}"
echo -e "${YELLOW}1. Starting agent creates agentsdigestedsession1.md after user responses${NC}"
echo -e "${YELLOW}2. Additional agent reviews and creates approval document${NC}"  
echo -e "${YELLOW}3. Run approvals/check-approvals.sh to validate approval${NC}"
echo -e "${YELLOW}4. Run begin-implementation.sh to start parallel development${NC}"
echo
echo -e "${GREEN}📁 Session Directory: $SESSION_DIR${NC}"
echo -e "${GREEN}🔄 Status: Ready for approval workflow${NC}"
EOF

chmod +x "$SESSION_DIR/continue-after-clarification.sh"

echo -e "${GREEN}✅ Session preparation complete${NC}"
echo -e "${PALE_GREEN}   • Continuation script ready for post-clarification${NC}"
echo -e "${PALE_GREEN}   • Approval workflow configured${NC}" 
echo -e "${PALE_GREEN}   • Implementation preparation ready${NC}"

# =============================================================================
# FINAL SESSION SUMMARY
# =============================================================================
echo
echo -e "${BRIGHT_GREEN}╔══════════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BRIGHT_GREEN}║                    PARALLEL REQUEST SESSION INITIALIZED                      ║${NC}"
echo -e "${BRIGHT_GREEN}╚══════════════════════════════════════════════════════════════════════════════╝${NC}"
echo
echo -e "${GREEN}📋 Session Summary:${NC}"
echo -e "${PALE_GREEN}   • Session ID: $SESSION_ID${NC}"
echo -e "${PALE_GREEN}   • Request Type: $REQUEST_TYPE ($COMPLEXITY_LEVEL complexity)${NC}"
echo -e "${PALE_GREEN}   • Project: $PROJECT_TYPE ($FRAMEWORK_DETECTED)${NC}"
echo -e "${PALE_GREEN}   • Status: Awaiting clarification responses${NC}"
echo
echo -e "${GREEN}🎯 CRITICAL WORKFLOW - READ BEFORE PROCEEDING:${NC}"
echo -e "${RED}⚠️  STOP: DO NOT ASSUME NEXT STEPS - READ ALL SCRIPTS FIRST${NC}"
echo
echo -e "${BRIGHT_GREEN}📖 MANDATORY READING ORDER:${NC}"
echo -e "${YELLOW}1. READ the session directory files: canonical-request.md, architectural-compliance.md${NC}"
echo -e "${YELLOW}2. READ starting-agent-clarification.md for exact instructions${NC}"
echo -e "${YELLOW}3. UNDERSTAND the clarifying questions and provide detailed responses${NC}"
echo -e "${YELLOW}4. CREATE agentsdigestedsession1.md following the template EXACTLY${NC}"
echo -e "${YELLOW}5. READ continue-after-clarification.sh BEFORE running it${NC}"
echo -e "${YELLOW}6. READ each generated script to understand what it does${NC}"
echo
echo -e "${RED}❌ DO NOT:${NC}"
echo -e "${RED}   • Skip reading any scripts or templates${NC}"
echo -e "${RED}   • Assume what to do without reading instructions${NC}"
echo -e "${RED}   • Jump to approval without completing ALL preparation steps${NC}"
echo
echo -e "${GREEN}📁 All session files created in: $SESSION_DIR${NC}"
echo -e "${GREEN}🚀 Ready for structured parallel development orchestration!${NC}"
echo