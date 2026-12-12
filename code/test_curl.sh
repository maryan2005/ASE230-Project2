#!/usr/bin/env bash

set -euo pipefail

BASE_URL="http://localhost:8000/api"
EMAIL="demo@example.com"
PASSWORD="password123"

PASS=0
FAIL=0

echo "======================================"
echo " TASK TRACKER API AUTOMATED TESTS"
echo "======================================"

request() {
    METHOD="$1"
    URL="$2"
    TOKEN="${3:-}"
    DATA="${4:-}"

    if [ -n "$TOKEN" ]; then
        if [ -n "$DATA" ]; then
            curl -sS -w "\n%{http_code}" -X "$METHOD" "$URL" \
                -H "Accept: application/json" \
                -H "Content-Type: application/json" \
                -H "Authorization: Bearer $TOKEN" \
                -d "$DATA"
        else
            curl -sS -w "\n%{http_code}" -X "$METHOD" "$URL" \
                -H "Accept: application/json" \
                -H "Authorization: Bearer $TOKEN"
        fi
    else
        if [ -n "$DATA" ]; then
            curl -sS -w "\n%{http_code}" -X "$METHOD" "$URL" \
                -H "Accept: application/json" \
                -H "Content-Type: application/json" \
                -d "$DATA"
        else
            curl -sS -w "\n%{http_code}" -X "$METHOD" "$URL" \
                -H "Accept: application/json"
        fi
    fi
}

check_status() {
    NAME="$1"
    RESPONSE="$2"
    EXPECTED="$3"

    STATUS="$(printf '%s\n' "$RESPONSE" | tail -n 1)"

    if [ "$STATUS" = "$EXPECTED" ]; then
        echo "PASS: $NAME (HTTP $STATUS)"
        PASS=$((PASS + 1))
    else
        echo "FAIL: $NAME (Expected $EXPECTED, received $STATUS)"
        FAIL=$((FAIL + 1))
        printf '%s\n' "$RESPONSE"
    fi
}

# 1. Login
LOGIN_RESPONSE=$(request POST "$BASE_URL/login" "" \
    "{\"email\":\"$EMAIL\",\"password\":\"$PASSWORD\"}")

check_status "Login" "$LOGIN_RESPONSE" "200"

TOKEN=$(printf '%s\n' "$LOGIN_RESPONSE" | sed '$d' |
    sed -n 's/.*"token":"\([^"]*\)".*/\1/p')

if [ -z "$TOKEN" ]; then
    echo "Cannot continue: login token was not received."
    exit 1
fi

# 2. Get projects
RESPONSE=$(request GET "$BASE_URL/projects")
check_status "GET projects" "$RESPONSE" "200"

# 3. Create project
RESPONSE=$(request POST "$BASE_URL/projects" "$TOKEN" \
    '{"name":"Automated Test Project","description":"Created by test script","status":"active"}')
check_status "POST projects" "$RESPONSE" "201"

PROJECT_ID=$(printf '%s\n' "$RESPONSE" | sed '$d' |
    sed -n 's/.*"id":\([0-9]*\).*/\1/p')

if [ -z "$PROJECT_ID" ]; then
    echo "Cannot continue: project ID was not received."
    exit 1
fi

# 4. Get one project
RESPONSE=$(request GET "$BASE_URL/projects/$PROJECT_ID")
check_status "GET project by ID" "$RESPONSE" "200"

# 5. Update project
RESPONSE=$(request PUT "$BASE_URL/projects/$PROJECT_ID" "$TOKEN" \
    '{"name":"Updated Test Project","status":"completed"}')
check_status "PUT project" "$RESPONSE" "200"

# 6. Get tasks
RESPONSE=$(request GET "$BASE_URL/tasks")
check_status "GET tasks" "$RESPONSE" "200"

# 7. Create task
RESPONSE=$(request POST "$BASE_URL/tasks" "$TOKEN" \
    "{\"project_id\":$PROJECT_ID,\"title\":\"Automated Test Task\",\"description\":\"Created by test script\",\"status\":\"pending\"}")
check_status "POST tasks" "$RESPONSE" "201"

TASK_ID=$(printf '%s\n' "$RESPONSE" | sed '$d' |
    sed -n 's/.*"id":\([0-9]*\).*/\1/p')

if [ -z "$TASK_ID" ]; then
    echo "Cannot continue: task ID was not received."
    exit 1
fi

# 8. Get one task
RESPONSE=$(request GET "$BASE_URL/tasks/$TASK_ID")
check_status "GET task by ID" "$RESPONSE" "200"

# 9. Update task
RESPONSE=$(request PUT "$BASE_URL/tasks/$TASK_ID" "$TOKEN" \
    '{"title":"Updated Test Task","status":"completed"}')
check_status "PUT task" "$RESPONSE" "200"

# 10. Delete task
RESPONSE=$(request DELETE "$BASE_URL/tasks/$TASK_ID")
check_status "DELETE task" "$RESPONSE" "200"

# 11. Delete project
RESPONSE=$(request DELETE "$BASE_URL/projects/$PROJECT_ID")
check_status "DELETE project" "$RESPONSE" "200"

# Authentication error tests
RESPONSE=$(request POST "$BASE_URL/projects" "" \
    '{"name":"Unauthorized Project","status":"active"}')
check_status "Missing token rejected" "$RESPONSE" "401"

RESPONSE=$(request POST "$BASE_URL/projects" "invalid-token" \
    '{"name":"Invalid Token Project","status":"active"}')
check_status "Invalid token rejected" "$RESPONSE" "401"

# Validation error test
RESPONSE=$(request POST "$BASE_URL/projects" "$TOKEN" \
    '{"description":"Missing required project name"}')
check_status "Project validation" "$RESPONSE" "422"

# Not found test
RESPONSE=$(request GET "$BASE_URL/projects/999999")
check_status "Project not found" "$RESPONSE" "404"

# Logout
RESPONSE=$(request POST "$BASE_URL/logout" "$TOKEN")
check_status "Logout" "$RESPONSE" "200"

# Summary
echo ""
echo "======================================"
echo " TEST SUMMARY"
echo "======================================"
echo "Passed: $PASS"
echo "Failed: $FAIL"

if [ "$FAIL" -eq 0 ]; then
    echo "ALL TESTS PASSED!"
    exit 0
else
    echo "SOME TESTS FAILED."
    exit 1
fi