Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000950;
	b=YGHvdJzOeWx0vgP1zmGKAJLr9Lp4ZYxZkEqpbx2xS5ywpsidkTIavHDRaR+2UBg+f1ID
	 xJflQ2C3f3V7hQAxXVFf1Sk2CCp6msOQ7D+qdZgKeIMgUEi4kRrCmIdpuBPj7uOfI/TBX
	 eKDuSYgovWPwjkGr/y0+vrNi1mJleDRVyPRLlXEywpckm4tyNeGAUhSEV3GY7GL3+LdIB
	 kRZa0yoZ6aoZnVW2nY6EqOnSBAs5SS10+VGL0iUJEBJynFPrT+upGkTjAmwQVYPB+6qBB
	 QuQKaKJaDattDyMx/X9LVr3qxmmkGDiRjoFe4qTue1120rOoTPhGbAYS8Er2x+M7OMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Auj1KxDMbDw6pstIE3IeygkSED+Or0NgqaqpDD0QSao=;
	b=WHS/m8Mmoaels6+RLRdbMWwffebNrlepJZ6GzsmlBO+JpEBi21usFjegSvJ3acnbyVqz
	 fUFeJAJB0+X2CwTHi+zqg8tvRR1CWF4KSR/IqjLLUBaI+hpBSwJiGYnnp+KMZT8zxw8SE
	 QD6pTthS45qn6zh/lKzYtdJoMotoS1znzIvmmiGtoPZ01ebjkGOiWF50IJ/17c1uADmWR
	 o0kGHWhlN+BvVnkEycis5B74wCuSJ55Xdo8NebUUWTNuzRIejitKbbsvu6gTor+fJwGz+
	 0SzxRy4W+xpYwtlCRtzo6eFy9fw4ek8rO1SRon9r+K0lkgN8UsV52JQbjmeZSkbQhHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFaeOjNn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458A3606A6B1;
	Fri, 11 Dec 2026 14:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFaeOjNn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932BB1F01568;
	Fri, 11 Dec 2026 14:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000950;
	bh=Auj1KxDMbDw6pstIE3IeygkSED+Or0NgqaqpDD0QSao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WFaeOjNnAE61pfWnqMlNtMLk3l3EIb43lvOZX6BOfi/Lg+40Bc/gYW0P3MSfXcjBT
	 rRG69RRV7LF3SbxT45f0kSfNS88RWynZJkUAcN07sGcn3lSI1RlihwNnX2VHqOnEw4
	 nqRZ44TR4cpFdqqdK6ICqRiS5pOvPM3C/Yh59b5WqNUSSpQj+Oq7sfws+a/P+wSNiZ
	 TybpfmL888J7A7T9YyqGX1wL9ESEoLiRN8pe2bA3I2kQeayQQ7o4I5nf4FqrGHHkaZ
	 uSZpu4IYJcN7Y9zvM9wjA7XSCBflrrun4INcl0oDlLZdukGGyQuU5RTnizP+bYNC7L
	 GRkcVBN5t3NmQ==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Christoph Hellwig <hch@infradead.org>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 2/4] check: add --loop option to run each test multiple times
Date: Fri, 11 Dec 2026 22:55:32 +0800
Message-ID: <20261211145534.3138580-3-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211145534.3138580-1-zlang@kernel.org>
References: <20261211145534.3138580-1-zlang@kernel.org>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Theodore Ts'o <tytso@mit.edu>

Teach the check script a new option --loop, which re-runs each test
multiple times.  This works very similarly to -L, which retries a
test after it first fails, except that the test is rerun
unconditionally.

This differs from the "-i <n>" option, which iterates each set of
tests <n> times instead of each test.  The -i option is problematic
in two ways.  First, it doesn't save the test artifacts from each
test run.  This is unfortunate because when the developer is trying
to debug a flaky test failure, running "check -i 100" will run a test
100 times, but if only the 42nd run fails, the NNN.out.bad file for
that failing test run is not preserved.  The second difference
between --loop and -i is that the result.xml file is rewritten after
each test set, so we do not have the cumulative statistics of the 100
test runs in the junit XML file.

Refactor the rerun-on-failure state machine so that it can support
multiple loop modes: the loop count is normalized to the total number
of runs at option parsing time, and the aggregate-results reporting
is factored out into a helper. The loop only starts when more than
one run is requested, so --loop=1 runs each test exactly once;
--loop=0 (like -L 0) is accepted and also runs each test once. A test
run with --loop fails if any of its runs fails, matching the
behaviour of -i.  --loop and -L select different loop modes and
cannot be combined.

Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Zorro Lang <zlang@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 check | 120 +++++++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 94 insertions(+), 26 deletions(-)

diff --git a/check b/check
index f87a0cfd..360ce39d 100755
--- a/check
+++ b/check
@@ -26,7 +26,10 @@ do_report=false
 DUMP_OUTPUT=false
 iterations=1
 istop=false
-loop_on_fail=0
+# Selected by -L / --loop: "", "always" or "on-fail"
+loop_mode=""
+# Total number of runs for the current loop mode
+loop_total=0
 exclude_tests=()
 
 # This is a global variable used to pass test failure text to reporting gunk
@@ -69,6 +72,8 @@ General options:
     -l                      line mode diff
     -L <n>                  loop tests <n> times following a failure, measuring
                               aggregate pass/fail metrics
+    --loop <n>              run each test <n> times, measuring aggregate
+                              pass/fail metrics (test fails if any run fails)
     -n                      show me, do not run tests
     -r                      randomize test order
     -s section              run only specified section from config file
@@ -386,11 +391,36 @@ process_remain_tests()
 	done
 }
 
+# Record the loop mode selected by -L / --loop and normalize its count into
+# the total number of runs (including the first one).  The loop modes are
+# mutually exclusive, while repeating the same mode just overrides its
+# count.
+_set_loop_mode()
+{
+	local mode="$1"
+	local count="$2"
+
+	[[ $count =~ ^[0-9]+$ ]] || usage
+	if [ -n "$loop_mode" ] && [ "$loop_mode" != "$mode" ]; then
+		echo "check: conflicting loop modes: -L and --loop are mutually exclusive" >&2
+		usage
+	fi
+	loop_mode="$mode"
+	if [ "$mode" = "on-fail" ]; then
+		# <n> reruns after the first failure, <n>+1 runs in total
+		loop_total=$((count + 1))
+	else
+		# <n> runs in total
+		loop_total=$count
+	fi
+}
+
 parse_check_args()
 {
 	local short_opts="g:x:X:e:E:s:S:lnri:I:TdbR:L:h"
 	local long_opts="fs:,exact-order,large-fs,extra-space:,udiff,help"
 	long_opts+=",iterate:,iterate-while-successful:"
+	long_opts+=",loop:"
 
 	compat_old_option "$@"
 
@@ -499,8 +529,11 @@ parse_check_args()
 			shift
 			;;
 		-L)
-			[[ $2 =~ ^[0-9]+$ ]] || usage
-			loop_on_fail=$2
+			_set_loop_mode on-fail "$2"
+			shift
+			;;
+		--loop)
+			_set_loop_mode always "$2"
 			shift
 			;;
 		-h|--help)
@@ -748,7 +781,7 @@ _expunge_test()
 }
 
 # retain files which would be overwritten in subsequent reruns of the same test
-_stash_fail_loop_files() {
+_stash_loop_files() {
 	local seq_prefix="${REPORT_DIR}/${1}"
 	local cp_suffix="$2"
 
@@ -760,6 +793,41 @@ _stash_fail_loop_files() {
 	done
 }
 
+# Record a failed test in @bad, avoiding duplicates for tests that already
+# failed in an earlier run of their loop.
+_add_bad() {
+	local test_seq="$1"
+	local b
+
+	for b in "${bad[@]}"; do
+		[ "$b" = "$test_seq" ] && return
+	done
+	bad+=("$test_seq")
+}
+
+# Print the aggregate results of the current loop once all loop_total runs
+# have been recorded, then reset the loop state so that the next test can
+# start.
+_try_loop_aggregate() {
+	local test_seq="$1"
+
+	if ((${#loop_status[*]} >= loop_total)); then
+		printf "%s aggregate results across %d runs: " \
+			"$test_seq" "${#loop_status[*]}"
+		awk "BEGIN {
+			n=split(\"${loop_status[*]}\", arr);"'
+			for (i = 1; i <= n; i++)
+				stats[arr[i]]++;
+			for (x in stats)
+				printf("%s=%d (%.1f%%)",
+				       (i-- > n ? x : ", " x),
+				       stats[x], 100 * stats[x] / n);
+			}'
+		echo
+		loop_status=()
+	fi
+}
+
 # Retain in @bad / @notrun the result of the just-run @test_seq. @try array
 # entries are added prior to execution.
 _stash_test_status() {
@@ -772,40 +840,40 @@ _stash_test_status() {
 	fi
 
 	if ((${#loop_status[*]} > 0)); then
-		# continuing or completing rerun-on-failure loop
-		_stash_fail_loop_files "$test_seq" ".rerun${#loop_status[*]}"
+		# continuing or completing a rerun loop
+		_stash_loop_files "$test_seq" ".rerun${#loop_status[*]}"
 		loop_status+=("$test_status")
-		if ((${#loop_status[*]} > loop_on_fail)); then
-			printf "%s aggregate results across %d runs: " \
-				"$test_seq" "${#loop_status[*]}"
-			awk "BEGIN {
-				n=split(\"${loop_status[*]}\", arr);"'
-				for (i = 1; i <= n; i++)
-					stats[arr[i]]++;
-				for (x in stats)
-					printf("%s=%d (%.1f%%)",
-					       (i-- > n ? x : ", " x),
-					       stats[x], 100 * stats[x] / n);
-				}'
-			echo
-			loop_status=()
+		if [ "$test_status" = "fail" ]; then
+			# any failed run fails the test
+			_add_bad "$test_seq"
 		fi
-		return	# only stash @bad result for initial failure in loop
+		_try_loop_aggregate "$test_seq"
+		# the rerun loop updates @bad by itself; @notrun results are only
+		# counted in the aggregate
+		return
 	fi
 
 	case "$test_status" in
 	fail)
-		if ((loop_on_fail > 0)); then
-			# initial failure, start rerun-on-failure loop
-			_stash_fail_loop_files "$test_seq" ".rerun0"
+		bad+=("$test_seq")
+		if { [ "$loop_mode" = "always" ] || [ "$loop_mode" = "on-fail" ]; } \
+		   && ((loop_total > 1)); then
+			# initial failure, start a rerun loop
+			_stash_loop_files "$test_seq" ".rerun0"
 			loop_status+=("$test_status")
 		fi
-		bad+=("$test_seq")
 		;;
 	list|notrun)
 		notrun+=("$test_seq")
 		;;
-	pass|expunge)
+	pass)
+		if [ "$loop_mode" = "always" ] && ((loop_total > 1)); then
+			# start a rerun loop
+			_stash_loop_files "$test_seq" ".rerun0"
+			loop_status+=("$test_status")
+		fi
+		;;
+	expunge)
 		;;
 	*)
 		echo "Unexpected test $test_seq status: $test_status"
-- 
2.56.0

