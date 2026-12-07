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
( cd . && eval 'npx jest "tests/unit/hooks/useSavedAmountInputTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/components/ReportActionItem/MoneyRequestViewFields/useSavedAmountInput.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"0-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/0-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/components/ReportActionItem/MoneyRequestViewFields/useSavedAmountInput.ts 21 141 0 21,22,23,24,25,26,66,67,111,141 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/components/ReportActionItem/MoneyRequestViewFields/useSavedAmountInput.ts 141 141 0.f0 141 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/unit/hooks/useSavedAmountInputTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/components/ReportActionItem/MoneyRequestViewFields/useSavedAmountInput.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
( cd . && eval 'npx jest "tests/ui/BottomTabBarTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useRestoreWorkspacesTabOnNavigate.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"1-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/1-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useRestoreWorkspacesTabOnNavigate.ts 14 81 1 14,36,64,65,81 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useRestoreWorkspacesTabOnNavigate.ts 36 81 1.f0 36,64,65,81 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/BottomTabBarTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useRestoreWorkspacesTabOnNavigate.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
( cd . && eval 'npx jest "tests/ui/RequireTwoFactorOverlayStackingTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useSignOut.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"2-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/2-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useSignOut.ts 191 192 2 191,192 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useSignOut.ts 191 192 2.f0 191,192 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/RequireTwoFactorOverlayStackingTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useSignOut.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
( cd . && eval 'npx jest "tests/ui/DynamicIOURequestStepCategoryTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useUpdateTransactionCategory.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"3-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/3-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useUpdateTransactionCategory.ts 17 159 3 17,57,96,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,150,159 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useUpdateTransactionCategory.ts 98 150 3.f0 98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,150 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/DynamicIOURequestStepCategoryTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useUpdateTransactionCategory.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
( cd . && eval 'npx jest "tests/unit/hooks/useUpdateTransactionTagTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useUpdateTransactionTag.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"4-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/4-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useUpdateTransactionTag.ts 20 145 4 20,60,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,145 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useUpdateTransactionTag.ts 91 145 4.f0 91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,145 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/unit/hooks/useUpdateTransactionTagTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useUpdateTransactionTag.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
( cd . && eval 'npx jest "tests/unit/hooks/useUpdateTransactionTaxRateTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useUpdateTransactionTaxRate.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"5-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/5-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useUpdateTransactionTaxRate.ts 18 104 5 18,54,74,75,76,77,78,79,80,81,82,83,104 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/hooks/useUpdateTransactionTaxRate.ts 74 104 5.f0 74,75,76,77,78,79,80,81,82,83,104 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/unit/hooks/useUpdateTransactionTaxRateTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/hooks/useUpdateTransactionTaxRate.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
( cd . && eval 'npx jest "tests/actions/IOU/MoneyRequestTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/libs/actions/IOU/TrackExpense.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"6-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/6-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/libs/actions/IOU/TrackExpense.ts 234 3272 6 234,3183,3202,3244,3272 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/libs/actions/IOU/TrackExpense.ts 3183 3272 6.f0 3183,3202,3244,3272 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/actions/IOU/MoneyRequestTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/libs/actions/IOU/TrackExpense.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
( cd . && eval 'npx jest "tests/unit/hooks/useSearchBulkActionsExportTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/libs/actions/Search.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"7-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/7-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/libs/actions/Search.ts 2209 2379 7 2209,2243,2350,2379 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/libs/actions/Search.ts 2209 2379 7.f0 2209,2243,2350,2379 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/unit/hooks/useSearchBulkActionsExportTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/libs/actions/Search.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "8" ]; then
( cd . && eval 'npx jest "tests/unit/pages/DynamicReportDetailsPage/useReportDetailsDeleteModalTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/pages/DynamicReportDetailsPage/hooks/useReportDetailsDeleteModal.ts' ); code=$?
echo "$code" > "$root/.codemd/test-results/8.exit"
echo "CODEMD_RESULT 8 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"8-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/8-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/pages/DynamicReportDetailsPage/hooks/useReportDetailsDeleteModal.ts 96 96 8 96 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/pages/DynamicReportDetailsPage/hooks/useReportDetailsDeleteModal.ts 96 96 8.f0 96 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/unit/pages/DynamicReportDetailsPage/useReportDetailsDeleteModalTest.ts" --coverage --coverageReporters=json --collectCoverageFrom=src/pages/DynamicReportDetailsPage/hooks/useReportDetailsDeleteModal.ts' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 8 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "9" ]; then
( cd . && eval 'npx jest "tests/ui/IOURequestStepDistanceTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/pages/iou/request/step/DynamicIOURequestStepDistance.tsx' ); code=$?
echo "$code" > "$root/.codemd/test-results/9.exit"
echo "CODEMD_RESULT 9 $code"; [ "$code" -eq 0 ] || status=1
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"9-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/9-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/pages/iou/request/step/DynamicIOURequestStepDistance.tsx 113 745 9 113,612,745 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/pages/iou/request/step/DynamicIOURequestStepDistance.tsx 612 612 9.f0 612 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/pages/iou/request/step/DynamicIOURequestStepDistance.tsx 745 745 9.f1 745 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json src/pages/iou/request/step/DynamicIOURequestStepDistance.tsx 612 612 9.f2 612 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/IOURequestStepDistanceTest.tsx" --coverage --coverageReporters=json --collectCoverageFrom=src/pages/iou/request/step/DynamicIOURequestStepDistance.tsx' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 9 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "10" ]; then
( cd . && eval 'npx jest "tests/actions/IOUTest/RejectMoneyRequestTest.ts"' ); code=$?
echo "$code" > "$root/.codemd/test-results/10.exit"
echo "CODEMD_RESULT 10 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/actions/IOUTest/RejectMoneyRequestTest.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 10 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "11" ]; then
( cd . && eval 'npx jest "tests/actions/IOUTest/TrackExpenseTest.ts"' ); code=$?
echo "$code" > "$root/.codemd/test-results/11.exit"
echo "CODEMD_RESULT 11 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/actions/IOUTest/TrackExpenseTest.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 11 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "12" ]; then
( cd . && eval 'npx jest "tests/actions/IOUTest/UpdateMoneyRequestTest.ts"' ); code=$?
echo "$code" > "$root/.codemd/test-results/12.exit"
echo "CODEMD_RESULT 12 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/actions/IOUTest/UpdateMoneyRequestTest.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 12 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "13" ]; then
( cd . && eval 'npx jest "tests/ui/IssueNewCardShippingStepsTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/13.exit"
echo "CODEMD_RESULT 13 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/IssueNewCardShippingStepsTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 13 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "14" ]; then
( cd . && eval 'npx jest "tests/ui/MoneyRequestViewInlineFieldsTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/14.exit"
echo "CODEMD_RESULT 14 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/MoneyRequestViewInlineFieldsTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 14 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "15" ]; then
( cd . && eval 'npx jest "tests/ui/MoneyRequestViewTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/15.exit"
echo "CODEMD_RESULT 15 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/MoneyRequestViewTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 15 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "16" ]; then
( cd . && eval 'npx jest "tests/ui/RadioButtonWithLabelTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/16.exit"
echo "CODEMD_RESULT 16 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/RadioButtonWithLabelTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 16 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "17" ]; then
( cd . && eval 'npx jest "tests/ui/ReportActionItemContentCreatedTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/17.exit"
echo "CODEMD_RESULT 17 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/ReportActionItemContentCreatedTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 17 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "18" ]; then
( cd . && eval 'npx jest "tests/ui/ScreenWrapperContainerKeyboardFocusTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/18.exit"
echo "CODEMD_RESULT 18 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/ScreenWrapperContainerKeyboardFocusTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 18 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "19" ]; then
( cd . && eval 'npx jest "tests/ui/TextInputAccessibilityValueTest.tsx"' ); code=$?
echo "$code" > "$root/.codemd/test-results/19.exit"
echo "CODEMD_RESULT 19 $code"; [ "$code" -eq 0 ] || status=1
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx jest "tests/ui/TextInputAccessibilityValueTest.tsx"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 19 $passes 2"; fi
fi
exit "$status"
