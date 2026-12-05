#!/usr/bin/env bash
root="$(pwd)"
target="${1:-all}"
status=0
mkdir -p "$root/codemd-reports" "$root/.codemd/test-results"
if [ "$target" = "finalize" ]; then
  if [ ! -f "$root/.codemd/test-results/0.exit" ]; then echo "CODEMD_TIMEOUT 0"; echo "CODEMD_RESULT 0 124"; status=1; else code="$(cat "$root/.codemd/test-results/0.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/1.exit" ]; then echo "CODEMD_TIMEOUT 1"; echo "CODEMD_RESULT 1 124"; status=1; else code="$(cat "$root/.codemd/test-results/1.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/2.exit" ]; then echo "CODEMD_TIMEOUT 2"; echo "CODEMD_RESULT 2 124"; status=1; else code="$(cat "$root/.codemd/test-results/2.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/3.exit" ]; then echo "CODEMD_TIMEOUT 3"; echo "CODEMD_RESULT 3 124"; status=1; else code="$(cat "$root/.codemd/test-results/3.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/4.exit" ]; then echo "CODEMD_TIMEOUT 4"; echo "CODEMD_RESULT 4 124"; status=1; else code="$(cat "$root/.codemd/test-results/4.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/5.exit" ]; then echo "CODEMD_TIMEOUT 5"; echo "CODEMD_RESULT 5 124"; status=1; else code="$(cat "$root/.codemd/test-results/5.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/6.exit" ]; then echo "CODEMD_TIMEOUT 6"; echo "CODEMD_RESULT 6 124"; status=1; else code="$(cat "$root/.codemd/test-results/6.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/7.exit" ]; then echo "CODEMD_TIMEOUT 7"; echo "CODEMD_RESULT 7 124"; status=1; else code="$(cat "$root/.codemd/test-results/7.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/8.exit" ]; then echo "CODEMD_TIMEOUT 8"; echo "CODEMD_RESULT 8 124"; status=1; else code="$(cat "$root/.codemd/test-results/8.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/9.exit" ]; then echo "CODEMD_TIMEOUT 9"; echo "CODEMD_RESULT 9 124"; status=1; else code="$(cat "$root/.codemd/test-results/9.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/10.exit" ]; then echo "CODEMD_TIMEOUT 10"; echo "CODEMD_RESULT 10 124"; status=1; else code="$(cat "$root/.codemd/test-results/10.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/11.exit" ]; then echo "CODEMD_TIMEOUT 11"; echo "CODEMD_RESULT 11 124"; status=1; else code="$(cat "$root/.codemd/test-results/11.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/12.exit" ]; then echo "CODEMD_TIMEOUT 12"; echo "CODEMD_RESULT 12 124"; status=1; else code="$(cat "$root/.codemd/test-results/12.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/13.exit" ]; then echo "CODEMD_TIMEOUT 13"; echo "CODEMD_RESULT 13 124"; status=1; else code="$(cat "$root/.codemd/test-results/13.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/14.exit" ]; then echo "CODEMD_TIMEOUT 14"; echo "CODEMD_RESULT 14 124"; status=1; else code="$(cat "$root/.codemd/test-results/14.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/15.exit" ]; then echo "CODEMD_TIMEOUT 15"; echo "CODEMD_RESULT 15 124"; status=1; else code="$(cat "$root/.codemd/test-results/15.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/16.exit" ]; then echo "CODEMD_TIMEOUT 16"; echo "CODEMD_RESULT 16 124"; status=1; else code="$(cat "$root/.codemd/test-results/16.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/17.exit" ]; then echo "CODEMD_TIMEOUT 17"; echo "CODEMD_RESULT 17 124"; status=1; else code="$(cat "$root/.codemd/test-results/17.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/18.exit" ]; then echo "CODEMD_TIMEOUT 18"; echo "CODEMD_RESULT 18 124"; status=1; else code="$(cat "$root/.codemd/test-results/18.exit")"; [ "$code" -eq 0 ] || status=1; fi
  if [ ! -f "$root/.codemd/test-results/19.exit" ]; then echo "CODEMD_TIMEOUT 19"; echo "CODEMD_RESULT 19 124"; status=1; else code="$(cat "$root/.codemd/test-results/19.exit")"; [ "$code" -eq 0 ] || status=1; fi
  exit "$status"
fi
if [ "$target" = "all" ] || [ "$target" = "0" ]; then { echo '### CodeMD: changed-line coverage'; echo; echo 'Lines this change touched that the tests ran. The raw reports are in the **codemd-coverage-reports** zip under Artifacts, kept 90 days.'; echo; echo '| File | Changed lines run | Not run |'; echo '|---|---|---|'; } >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; fi
if [ "$target" = "all" ] || [ "$target" = "0" ]; then
( cd . && eval 'npx jest "tests/unit/NoRoleAsAccessibilityLabelRuleTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=eslint-plugin-local-rules/no-role-as-accessibility-label.js' ); code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"0-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/0-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json eslint-plugin-local-rules/no-role-as-accessibility-label.js 1 119 0 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json eslint-plugin-local-rules/no-role-as-accessibility-label.js 82 117 0.f0 82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/unit/NoRoleAsAccessibilityLabelRuleTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=eslint-plugin-local-rules/no-role-as-accessibility-label.js' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
( cd . && eval 'npx jest "tests/unit/SearchRouterNavigationTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/components/Search/SearchRouter/useCreateNavigationSuggestions.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"1-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/1-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/components/Search/SearchRouter/useCreateNavigationSuggestions.ts 81 81 1 81 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/components/Search/SearchRouter/useCreateNavigationSuggestions.ts 81 81 1.f0 81 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/unit/SearchRouterNavigationTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/components/Search/SearchRouter/useCreateNavigationSuggestions.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
( cd . && eval 'npx jest "tests/unit/CreateReportMenuItemTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useCreateReport.tsx' ); code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"2-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/2-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useCreateReport.tsx 17 91 2 17,38,83,84,85,86,87,88,89,90,91 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useCreateReport.tsx 83 91 2.f0 83,84,85,86,87,88,89,90,91 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/unit/CreateReportMenuItemTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useCreateReport.tsx' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
( cd . && eval 'npx jest "tests/actions/CreateWorkspaceFlowTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/libs/Navigation/Navigation.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"3-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/3-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/libs/Navigation/Navigation.ts 1033 1033 3 1033 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/libs/Navigation/Navigation.ts 1033 1033 3.f0 1033 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/actions/CreateWorkspaceFlowTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/libs/Navigation/Navigation.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
( cd . && eval 'npx jest "tests/unit/IOUAmountSubmissionTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/libs/actions/IOU/Split.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"4-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/4-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/libs/actions/IOU/Split.ts 71 2390 4 71,174,175,176,2181,2390 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/libs/actions/IOU/Split.ts 2181 2390 4.f0 2181,2390 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/unit/IOUAmountSubmissionTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/libs/actions/IOU/Split.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
( cd . && eval 'npx jest "tests/ui/AnimatedEmptyStateBackgroundTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/pages/inbox/report/AnimatedEmptyStateBackground.tsx' ); code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"5-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/5-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/pages/inbox/report/AnimatedEmptyStateBackground.tsx 3 133 5 3,13,14,16,17,18,19,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,109,110,111,112,116,122,126,127,128,129,130,131,132,133 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/pages/inbox/report/AnimatedEmptyStateBackground.tsx 109 133 5.f0 109,110,111,112,116,122,126,127,128,129,130,131,132,133 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/AnimatedEmptyStateBackgroundTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/pages/inbox/report/AnimatedEmptyStateBackground.tsx' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
( cd . && eval 'npx jest "tests/actions/IOU/BuildOnyxDataForMoneyRequestTest.ts"' ); code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/actions/IOU/BuildOnyxDataForMoneyRequestTest.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
( cd . && eval 'npx jest "tests/actions/IOU/SearchUpdateTest.ts"' ); code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/actions/IOU/SearchUpdateTest.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "8" ]; then
( cd . && eval 'npx jest "tests/actions/IOUTest/DuplicateTest.ts"' ); code=$?
echo "$code" > "$root/.codemd/test-results/8.exit"
echo "CODEMD_RESULT 8 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/actions/IOUTest/DuplicateTest.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 8 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "9" ]; then
( cd . && eval 'npx jest "tests/actions/IOUTest/SplitTest.ts"' ); code=$?
echo "$code" > "$root/.codemd/test-results/9.exit"
echo "CODEMD_RESULT 9 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/actions/IOUTest/SplitTest.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 9 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "10" ]; then
( cd . && eval 'npx jest "tests/ui/AnimatedEmptyStateBackgroundTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/10.exit"
echo "CODEMD_RESULT 10 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/AnimatedEmptyStateBackgroundTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 10 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "11" ]; then
( cd . && eval 'npx jest "tests/ui/AvatarWithDisplayNameStatusTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/11.exit"
echo "CODEMD_RESULT 11 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/AvatarWithDisplayNameStatusTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 11 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "12" ]; then
( cd . && eval 'npx jest "tests/ui/BaseGenericTooltipAccessibilityTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/12.exit"
echo "CODEMD_RESULT 12 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/BaseGenericTooltipAccessibilityTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 12 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "13" ]; then
( cd . && eval 'npx jest "tests/ui/BaseVerifyDomainPageTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/13.exit"
echo "CODEMD_RESULT 13 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/BaseVerifyDomainPageTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 13 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "14" ]; then
( cd . && eval 'npx jest "tests/ui/ClearReportActionErrorsUITest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/14.exit"
echo "CODEMD_RESULT 14 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/ClearReportActionErrorsUITest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 14 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "15" ]; then
( cd . && eval 'npx jest "tests/ui/ConciergePromptBoxTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/15.exit"
echo "CODEMD_RESULT 15 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/ConciergePromptBoxTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 15 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "16" ]; then
( cd . && eval 'npx jest "tests/ui/DomainAccessRestrictedPageTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/16.exit"
echo "CODEMD_RESULT 16 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/DomainAccessRestrictedPageTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 16 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "17" ]; then
( cd . && eval 'npx jest "tests/ui/DomainAlreadyExistsPageTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/17.exit"
echo "CODEMD_RESULT 17 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/DomainAlreadyExistsPageTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 17 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "18" ]; then
( cd . && eval 'npx jest "tests/ui/FilterListTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/18.exit"
echo "CODEMD_RESULT 18 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/FilterListTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 18 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "19" ]; then
( cd . && eval 'npx jest "tests/ui/FloatingActionButtonTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/19.exit"
echo "CODEMD_RESULT 19 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/FloatingActionButtonTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 19 $passes 2"; fi
fi
exit "$status"
