#!/bin/bash

# =============================================================================
# CONTINUOUS AUDIT WORKFLOW - Integrated Audit Response System
# =============================================================================
# Integrates audit-driven development into the ongoing parallel development
# workflow with continuous monitoring, feedback loops, and automated responses.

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

show_usage() {
    echo -e "${BRIGHT_GREEN}╔══════════════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BRIGHT_GREEN}║                    CONTINUOUS AUDIT WORKFLOW SYSTEM                         ║${NC}"
    echo -e "${BRIGHT_GREEN}║              Integrated Audit Response and Quality Monitoring               ║${NC}"
    echo -e "${BRIGHT_GREEN}╚══════════════════════════════════════════════════════════════════════════════╝${NC}"
    echo
    echo -e "${GREEN}Usage: $0 <command> [options]${NC}"
    echo
    echo -e "${PALE_GREEN}Commands:${NC}"
    echo -e "  ${YELLOW}init${NC}           - Initialize continuous audit workflow for a project"
    echo -e "  ${YELLOW}scan${NC}           - Run audit scan and create templates if issues found"
    echo -e "  ${YELLOW}respond${NC}        - Create audit response templates for existing issues"
    echo -e "  ${YELLOW}monitor${NC}        - Monitor ongoing audit response progress"
    echo -e "  ${YELLOW}validate${NC}       - Validate audit response completeness"
    echo -e "  ${YELLOW}integrate${NC}      - Integrate audit workflow into existing parallel development"
    echo
    echo -e "${PALE_GREEN}Options:${NC}"
    echo -e "  ${CYAN}--project-path${NC}    - Path to project for audit workflow"
    echo -e "  ${CYAN}--audit-type${NC}      - Type of audit (gemini|codeql|sonar|security|custom)"
    echo -e "  ${CYAN}--severity${NC}        - Minimum severity to respond to (critical|high|medium|low)"
    echo -e "  ${CYAN}--parallel-dir${NC}    - Existing parallel development directory"
    echo
    echo -e "${PALE_GREEN}Examples:${NC}"
    echo -e "  ${BLUE}$0 init --project-path /path/to/project${NC}"
    echo -e "  ${BLUE}$0 scan --project-path /path/to/project --audit-type gemini${NC}"
    echo -e "  ${BLUE}$0 respond --audit-type codeql --severity critical${NC}"
    echo -e "  ${BLUE}$0 integrate --parallel-dir /path/to/existing-parallel${NC}"
    echo
    echo -e "${PALE_GREEN}Workflow Integration:${NC}"
    echo -e "  • Automatically creates audit response templates when issues found"
    echo -e "  • Integrates with existing parallel development environments"
    echo -e "  • Provides continuous monitoring and progress tracking"
    echo -e "  • Ensures audit responses don't break ongoing development"
    echo
}

# Parse command line arguments
COMMAND="$1"
shift || true

PROJECT_PATH=""
AUDIT_TYPE="auto"
SEVERITY="medium"
PARALLEL_DIR=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --project-path)
            PROJECT_PATH="$2"
            shift 2
            ;;
        --audit-type)
            AUDIT_TYPE="$2"
            shift 2
            ;;
        --severity)
            SEVERITY="$2"
            shift 2
            ;;
        --parallel-dir)
            PARALLEL_DIR="$2"
            shift 2
            ;;
        *)
            echo -e "${RED}❌ Unknown option: $1${NC}"
            show_usage
            exit 1
            ;;
    esac
done

# Validate command
if [[ ! "$COMMAND" =~ ^(init|scan|respond|monitor|validate|integrate)$ ]]; then
    echo -e "${RED}❌ Invalid command: $COMMAND${NC}"
    show_usage
    exit 1
fi

# =============================================================================
# COMMAND IMPLEMENTATIONS
# =============================================================================

init_audit_workflow() {
    echo -e "${BRIGHT_GREEN}🚀 Initializing Continuous Audit Workflow...${NC}"
    echo
    
    if [ -z "$PROJECT_PATH" ]; then
        PROJECT_PATH=$(pwd)
        echo -e "${YELLOW}Using current directory: $PROJECT_PATH${NC}"
    fi
    
    if [ ! -d "$PROJECT_PATH" ]; then
        echo -e "${RED}❌ Project path does not exist: $PROJECT_PATH${NC}"
        exit 1
    fi
    
    # Create audit workflow directory
    AUDIT_WORKFLOW_DIR="$PROJECT_PATH/.audit-workflow"
    mkdir -p "$AUDIT_WORKFLOW_DIR"
    
    echo -e "${GREEN}📁 Created audit workflow directory: $AUDIT_WORKFLOW_DIR${NC}"
    
    # Create audit configuration
    cat > "$AUDIT_WORKFLOW_DIR/audit-config.yml" << EOF
# Continuous Audit Workflow Configuration
project_path: "$PROJECT_PATH"
audit_types:
  - gemini
  - codeql  
  - sonar
  - security
severity_threshold: "$SEVERITY"
response_mode: "parallel-templates"
monitoring_enabled: true
integration_mode: "enhanced"

# Audit scheduling (for future automated scanning)
schedule:
  frequency: "weekly"
  triggers:
    - "pre-commit"
    - "pre-release"
    - "security-alert"

# Response templates
templates:
  parallel_development: true
  oversight_prevention: true
  systematic_resolution: true
EOF
    
    echo -e "${GREEN}⚙️  Created audit configuration${NC}"
    
    # Create monitoring scripts
    cat > "$AUDIT_WORKFLOW_DIR/monitor-audit-health.sh" << 'EOF'
#!/bin/bash
# Continuous audit health monitoring

AUDIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_PATH="$(dirname "$AUDIT_DIR")"

echo "=== CONTINUOUS AUDIT HEALTH MONITOR ==="
echo "Project: $PROJECT_PATH"
echo "Timestamp: $(date)"
echo

# Check for active audit response
if ls "$PROJECT_PATH"/*-audit-parallel-* > /dev/null 2>&1; then
    echo "✅ Active audit response found"
    ACTIVE_RESPONSE=$(ls -d "$PROJECT_PATH"/*-audit-parallel-* | head -1)
    echo "   Directory: $(basename "$ACTIVE_RESPONSE")"
    
    # Check resolution progress
    if [ -f "$ACTIVE_RESPONSE/planagainstaudit.sh" ]; then
        cd "$ACTIVE_RESPONSE"
        echo "   Running audit response status check..."
        ./planagainstaudit.sh | grep -E "(Critical|High|Issues Resolved)" || echo "   Status check completed"
    fi
else
    echo "ℹ️  No active audit response found"
fi

echo
echo "=== AUDIT WORKFLOW HEALTH ==="
echo "Monitoring: ✅ Active"
echo "Last Check: $(date)"
EOF
    
    chmod +x "$AUDIT_WORKFLOW_DIR/monitor-audit-health.sh"
    
    echo -e "${GREEN}📊 Created audit health monitor${NC}"
    echo
    echo -e "${BRIGHT_GREEN}✅ Continuous Audit Workflow Initialized${NC}"
    echo -e "${GREEN}Configuration: $AUDIT_WORKFLOW_DIR/audit-config.yml${NC}"
    echo -e "${GREEN}Monitor: $AUDIT_WORKFLOW_DIR/monitor-audit-health.sh${NC}"
    echo
}

scan_and_respond() {
    echo -e "${BRIGHT_GREEN}🔍 Scanning for Audit Issues and Creating Response Templates...${NC}"
    echo
    
    if [ -z "$PROJECT_PATH" ]; then
        PROJECT_PATH=$(pwd)
        echo -e "${YELLOW}Using current directory: $PROJECT_PATH${NC}"
    fi
    
    # Look for existing audit reports
    AUDIT_REPORTS=()
    
    # Search for common audit report patterns
    find "$PROJECT_PATH" -name "*audit*.md" -o -name "*audit*.json" -o -name "*security*.json" -o -name "*codeql*.json" | while read -r report; do
        echo -e "${CYAN}📋 Found potential audit report: $(basename "$report")${NC}"
        
        # Determine audit type
        if grep -q "Gemini\|gemini" "$report" 2>/dev/null; then
            DETECTED_TYPE="gemini"
        elif grep -q "CodeQL\|codeql" "$report" 2>/dev/null; then
            DETECTED_TYPE="codeql"
        elif grep -q "SonarQube\|sonar" "$report" 2>/dev/null; then
            DETECTED_TYPE="sonar"
        elif grep -q "security\|vulnerability" "$report" 2>/dev/null; then
            DETECTED_TYPE="security"
        else
            DETECTED_TYPE="custom"
        fi
        
        echo -e "${GREEN}   Detected type: $DETECTED_TYPE${NC}"
        
        # Count issues
        case "$DETECTED_TYPE" in
            "gemini")
                CRITICAL_COUNT=$(grep -c "SEVERITY: CRITICAL\|CRITICAL:" "$report" || echo "0")
                HIGH_COUNT=$(grep -c "SEVERITY: HIGH\|HIGH:" "$report" || echo "0")
                ;;
            "codeql")
                CRITICAL_COUNT=$(grep -c "\"severity\".*\"error\"" "$report" || echo "0")
                HIGH_COUNT=$(grep -c "\"severity\".*\"warning\"" "$report" || echo "0")
                ;;
            *)
                CRITICAL_COUNT=$(grep -c -i "critical\|error" "$report" || echo "0")
                HIGH_COUNT=$(grep -c -i "high\|warning" "$report" || echo "0")
                ;;
        esac
        
        TOTAL_ISSUES=$((CRITICAL_COUNT + HIGH_COUNT))
        
        if [ "$TOTAL_ISSUES" -gt 0 ]; then
            echo -e "${RED}   Issues found: $CRITICAL_COUNT critical, $HIGH_COUNT high${NC}"
            
            # Create audit response templates automatically
            PROJECT_NAME="$(basename "$PROJECT_PATH")-audit-fix"
            echo -e "${YELLOW}   Creating audit response templates...${NC}"
            
            cd "$SCRIPT_DIR"
            ./auditdriventemplate.sh "$report" "$PROJECT_NAME" "$PROJECT_PATH" "$DETECTED_TYPE"
            
            echo -e "${GREEN}   ✅ Audit response templates created${NC}"
            echo
        else
            echo -e "${GREEN}   ✅ No critical issues found${NC}"
        fi
    done
    
    # If no reports found, suggest creating one
    if ! find "$PROJECT_PATH" -name "*audit*" | head -1 > /dev/null; then
        echo -e "${YELLOW}ℹ️  No audit reports found. Consider running:${NC}"
        echo -e "${CYAN}   • Static analysis tools (ESLint, SonarQube, CodeQL)${NC}"
        echo -e "${CYAN}   • Security scanners (npm audit, Snyk, OWASP ZAP)${NC}"
        echo -e "${CYAN}   • AI-powered audits (Gemini, GPT-4, Claude analysis)${NC}"
    fi
    
    echo -e "${BRIGHT_GREEN}🔍 Scan completed${NC}"
}

respond_to_audit() {
    echo -e "${BRIGHT_GREEN}📋 Creating Audit Response Templates...${NC}"
    echo
    
    if [ -z "$PROJECT_PATH" ]; then
        PROJECT_PATH=$(pwd)
    fi
    
    # Look for the most recent audit report
    LATEST_AUDIT=$(find "$PROJECT_PATH" -name "*audit*.md" -o -name "*audit*.json" | sort -t_ -k2 -nr | head -1)
    
    if [ -z "$LATEST_AUDIT" ]; then
        echo -e "${RED}❌ No audit reports found in $PROJECT_PATH${NC}"
        echo -e "${YELLOW}Use 'scan' command first or manually place audit report${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}📋 Using audit report: $(basename "$LATEST_AUDIT")${NC}"
    
    # Create response templates
    PROJECT_NAME="$(basename "$PROJECT_PATH")-audit-response"
    echo -e "${CYAN}Creating audit response environment...${NC}"
    
    cd "$SCRIPT_DIR"
    ./auditdriventemplate.sh "$LATEST_AUDIT" "$PROJECT_NAME" "$PROJECT_PATH" "$AUDIT_TYPE"
    
    echo -e "${BRIGHT_GREEN}✅ Audit response templates created and ready${NC}"
}

monitor_progress() {
    echo -e "${BRIGHT_GREEN}📊 Monitoring Audit Response Progress...${NC}"
    echo
    
    if [ -z "$PROJECT_PATH" ]; then
        PROJECT_PATH=$(pwd)
    fi
    
    # Find active audit response environments
    AUDIT_ENVIRONMENTS=$(find "$BASE_DIR" -name "*audit-parallel-*" -type d 2>/dev/null)
    
    if [ -z "$AUDIT_ENVIRONMENTS" ]; then
        echo -e "${YELLOW}ℹ️  No active audit response environments found${NC}"
        echo -e "${CYAN}Use 'respond' command to create audit response templates${NC}"
        exit 0
    fi
    
    echo "$AUDIT_ENVIRONMENTS" | while read -r env_dir; do
        if [ -d "$env_dir" ]; then
            echo -e "${GREEN}📁 Monitoring: $(basename "$env_dir")${NC}"
            
            if [ -f "$env_dir/planagainstaudit.sh" ]; then
                cd "$env_dir"
                echo "   Running status check..."
                ./planagainstaudit.sh | tail -10
                echo
            fi
        fi
    done
    
    echo -e "${BRIGHT_GREEN}📊 Monitoring completed${NC}"
}

validate_responses() {
    echo -e "${BRIGHT_GREEN}✅ Validating Audit Response Completeness...${NC}"
    echo
    
    # Find audit response environments
    AUDIT_ENVIRONMENTS=$(find "$BASE_DIR" -name "*audit-parallel-*" -type d 2>/dev/null)
    
    if [ -z "$AUDIT_ENVIRONMENTS" ]; then
        echo -e "${YELLOW}ℹ️  No audit response environments found${NC}"
        exit 0
    fi
    
    echo "$AUDIT_ENVIRONMENTS" | while read -r env_dir; do
        if [ -d "$env_dir" ]; then
            echo -e "${GREEN}📋 Validating: $(basename "$env_dir")${NC}"
            
            if [ -f "$env_dir/validate-audit-fixes.sh" ]; then
                cd "$env_dir"
                ./validate-audit-fixes.sh
                echo
            else
                echo -e "${YELLOW}   No validation script found${NC}"
            fi
        fi
    done
    
    echo -e "${BRIGHT_GREEN}✅ Validation completed${NC}"
}

integrate_workflow() {
    echo -e "${BRIGHT_GREEN}🔗 Integrating Audit Workflow with Existing Parallel Development...${NC}"
    echo
    
    if [ -z "$PARALLEL_DIR" ]; then
        echo -e "${RED}❌ Please specify existing parallel directory with --parallel-dir${NC}"
        exit 1
    fi
    
    if [ ! -d "$PARALLEL_DIR" ]; then
        echo -e "${RED}❌ Parallel directory does not exist: $PARALLEL_DIR${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}📁 Integrating with: $PARALLEL_DIR${NC}"
    
    # Create audit integration script
    cat > "$PARALLEL_DIR/integrate-audit-workflow.sh" << 'EOF'
#!/bin/bash
# Audit workflow integration for existing parallel development

PARALLEL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== AUDIT WORKFLOW INTEGRATION ==="
echo "Parallel Dir: $PARALLEL_DIR"
echo

# Check for audit issues in the project
if find "$PARALLEL_DIR" -name "*audit*" > /dev/null 2>&1; then
    echo "📋 Audit reports found - creating response workflow"
    
    # Link to continuous audit workflow
    if [ -f "$(dirname "$(dirname "$PARALLEL_DIR")")/ParallelAgents/continuousauditworkflow.sh" ]; then
        AUDIT_WORKFLOW="$(dirname "$(dirname "$PARALLEL_DIR")")/ParallelAgents/continuousauditworkflow.sh"
        echo "🔗 Audit workflow available at: $AUDIT_WORKFLOW"
        echo "   Run: $AUDIT_WORKFLOW respond --project-path [PROJECT_PATH]"
    fi
else
    echo "✅ No audit issues found - continuing with standard parallel development"
fi

echo
echo "🎯 Integration completed"
EOF
    
    chmod +x "$PARALLEL_DIR/integrate-audit-workflow.sh"
    
    echo -e "${GREEN}🔗 Created integration script: integrate-audit-workflow.sh${NC}"
    
    # Update existing resumeparallel script to include audit awareness
    if [ -f "$PARALLEL_DIR/resumeparallel.sh" ]; then
        echo -e "${CYAN}📝 Enhancing existing resumeparallel.sh with audit awareness...${NC}"
        
        # Add audit check to resumeparallel script
        if ! grep -q "AUDIT WORKFLOW CHECK" "$PARALLEL_DIR/resumeparallel.sh"; then
            cat >> "$PARALLEL_DIR/resumeparallel.sh" << 'EOF'

# =============================================================================
# AUDIT WORKFLOW CHECK
# =============================================================================
echo -e "\033[38;5;28m📋 AUDIT WORKFLOW CHECK\033[0m"
echo "─────────────────────────────────────────"

# Check for audit issues
if find "$(dirname "$PARALLEL_DIR")" -name "*audit*" > /dev/null 2>&1; then
    echo -e "\033[1;33m⚠️  Audit reports detected\033[0m"
    echo -e "\033[0;36m   Consider running audit response workflow\033[0m"
    echo -e "\033[0;36m   Use: ./integrate-audit-workflow.sh\033[0m"
else
    echo -e "\033[0;32m✅ No audit issues detected\033[0m"
fi

echo
EOF
        fi
    fi
    
    echo -e "${BRIGHT_GREEN}🔗 Integration completed successfully${NC}"
    echo -e "${GREEN}Run ./integrate-audit-workflow.sh in the parallel directory${NC}"
}

# =============================================================================
# MAIN COMMAND EXECUTION
# =============================================================================

case "$COMMAND" in
    "init")
        init_audit_workflow
        ;;
    "scan")
        scan_and_respond
        ;;
    "respond")
        respond_to_audit
        ;;
    "monitor")
        monitor_progress
        ;;
    "validate")
        validate_responses
        ;;
    "integrate")
        integrate_workflow
        ;;
    *)
        echo -e "${RED}❌ Unknown command: $COMMAND${NC}"
        show_usage
        exit 1
        ;;
esac

echo
echo -e "${BRIGHT_GREEN}🎯 Continuous Audit Workflow - Command completed successfully!${NC}"