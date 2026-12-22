#!/bin/bash
# SPDX-FileCopyrightText: 2025 Ryuichi Ueda (robosys2025)
# SPDX-FileCopyrightText: 2026 Kazuki Nakatomi
# SPDX-License-Identifier: CC-BY-SA-4.0

# Based on "ロボットシステム学 2025" by Ryuichi Ueda (Chiba Institute of Technology):
# https://github.com/ryuichiueda/slides_marp/tree/master/robosys2025
# Licensed under CC BY-SA 4.0. Modified by Kazuki Nakatomi in 2026.

ng () {
        echo "${1}行目のテスト失敗" >&2
        res=1
}

res=0

### NORMAL INPUT ###
out=$(./bsearch "Genesis")
[ "$?" = 0 ]                                               || ng "$LINENO"
[ "$(printf '%s\n' "${out}" | sed -n '1p')" = "In the beginning God created the heavens and the earth." ] || ng "$LINENO"
[ "$(printf '%s\n' "${out}" | wc -l)" -eq 1533 ]           || ng "$LINENO"
printf '%s\n' "${out}" | grep -qE '\[[0-9]+:[0-9]+\]|^###' && ng "$LINENO"

out=$(./bsearch "Revelation of John")
[ "$?" = 0 ]                                               || ng "$LINENO"
[ "$(printf '%s\n' "${out}" | sed -n '1p')" = "This is the revelation of Jesus Christ, which God gave Him to show His servants what must soon come to pass. He made it known by sending His angel to His servant John," ] || ng "$LINENO"
[ "$(printf '%s\n' "${out}" | wc -l)" -eq 404 ]            || ng "$LINENO"
printf '%s\n' "${out}" | grep -qE '\[[0-9]+:[0-9]+\]|^###' && ng "$LINENO"

### NO / EMPTY / WHITESPACE INPUT ###
out=$(./bsearch 2>/dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./bsearch "" 2>/dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./bsearch "   " 2>/dev/null) #半角のとき
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./bsearch "   " 2>/dev/null) #全角のとき
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./bsearch "		" 2>/dev/null) #タブ
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

### STRANGE / NOT FOUND INPUT ###
err=$(./bsearch "NonExistentTitle" 2>&1 >/dev/null)
[ "$?" = 1 ]     || ng "$LINENO"
[ -n "${err}" ]  || ng "$LINENO"
exit "$res"
