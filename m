Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000956;
	b=MzmOxaeRe2/Wu9OeGhvkYg1+RSoWNu5U2afT5sf3N31KVR8kR6uRfnCYG042Qrx9C5sr
	 c9DuDBb91K3+H10wU9cFcB8KPqcriX2b/+mFeCSx7IpcAofgUuK5k2hgAGt08IUj+voFz
	 4UAhyKxnWixQNhCQi8/f+w4xdHIaKV3nF1KEYLsnARBQcMBJ6F4yeCYjrz6mxhUjQx3iI
	 Qnf+elbo/IYJscuzIYC+KGv4BpgiomjlUkts5Lgl2UI+dLQQzqOw9UD5Re+sTSdChJuyx
	 JduM7GUZgcSPxZtx/jQAnoGHeoEZlEdxqPIven/RqSnVEzy0ZcyCbRnslTXp6l3U0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GO0M+mO9vEINbMnUzr3QLIfALdqlStKX+gtz0ituQRE=;
	b=PnPDmLBCkEGR9U3V56EyTLod08ky6o7u4hicr37392NG3DqRXrqoF2SLbq0KAUG0JOmC
	 r82iBPuME43kIAIhwVRYPSm2O86cP3gsvKt7u/xWXf8BKBFiB14FCCQk7ZcCi5XUE0wro
	 lli/0fxkbTyZi4MJmPOIhoQBbc3MH6Oai0KstEUFlqn+66EU2L7tXvbCGNZ/4sTD8Omrh
	 hc2BKrVZ4hyZGcOiG1ua/SXp3B1MQo53kY9PBFWPu5/aAmAB1ubxpL9dPLT1hPkeKblhP
	 4mdd5x8AO6s495a2hMV2lTZWesw/oCbyvhm8+h5ISINfdAzDsxPvv6CBWjfIKXkLmUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK4sP3iC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3381260A381D;
	Fri, 11 Dec 2026 14:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK4sP3iC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92A2C1F01566;
	Fri, 11 Dec 2026 14:55:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000956;
	bh=GO0M+mO9vEINbMnUzr3QLIfALdqlStKX+gtz0ituQRE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EK4sP3iCisLKPSSHnd3nFVGsbV5/RU+joOzpuMcwqmsv27iURix6GOqjSEUSbVg/l
	 fQaYI8LnMHjXeNqt+odhrRTPrdcUWhLCxFVW2Wf8zu3bSDEJgaK98Lf13hVi3mSLqK
	 5szb/2dfKVnVNpd+kqx6i0EzGvAOxpJ6XYyAcNQKSzy6v9duhCyswG4VhMR+K6pMg7
	 DyoVtVui5tm55ujOpJK1fn9ohf5bsGmt7vm7WzO4LnStINGX4Be6T1gZOBOMrrKp4r
	 fcYNzxrPhGksKO122rqJQ+mqPYAaWdLyHdhzk9Y4InLFYGvvWDGbAyxR75uFw9sj42
	 NCE8vTVH1LcPw==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Christoph Hellwig <hch@infradead.org>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 4/4] check: add --loop-while-successful option
Date: Fri, 11 Dec 2026 22:55:34 +0800
Message-ID: <20261211145534.3138580-5-zlang@kernel.org>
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

Add one more member of the --loop family: --loop-while-successful runs
each test up to <n> times but stops rerunning it at the first failure.
This is faster than --loop for bisecting flaky tests, since the loop
ends as soon as the failure is reproduced.  The failing run is recorded
in @bad, so a reproduced failure is still reported as a failed test.

Signed-off-by: Zorro Lang <zlang@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 check | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/check b/check
index 0015b24b..32daa4d9 100755
--- a/check
+++ b/check
@@ -26,7 +26,8 @@ do_report=false
 DUMP_OUTPUT=false
 iterations=1
 istop=false
-# Selected by -L / --loop and its siblings: "", "always" or "on-fail"
+# Selected by -L / --loop and its siblings: "", "always", "on-fail" or
+# "while-successful"
 loop_mode=""
 # Total number of runs for the current loop mode
 loop_total=0
@@ -74,6 +75,9 @@ General options:
                               aggregate pass/fail metrics
     --loop <n>              run each test <n> times, measuring aggregate
                               pass/fail metrics (test fails if any run fails)
+    --loop-while-successful <n>
+                            run each test up to <n> times, stopping at the
+                              first failure
     -n                      show me, do not run tests
     -r                      randomize test order
     -s section              run only specified section from config file
@@ -391,10 +395,10 @@ process_remain_tests()
 	done
 }
 
-# Record the loop mode selected by -L / --loop / --loop-on-fail and
-# normalize its count into the total number of runs (including the first
-# one).  The loop modes are mutually exclusive, while repeating the same
-# mode just overrides its count.
+# Record the loop mode selected by -L / --loop / --loop-on-fail /
+# --loop-while-successful and normalize its count into the total number
+# of runs (including the first one).  The loop modes are mutually
+# exclusive, while repeating the same mode just overrides its count.
 _set_loop_mode()
 {
 	local mode="$1"
@@ -402,7 +406,7 @@ _set_loop_mode()
 
 	[[ $count =~ ^[0-9]+$ ]] || usage
 	if [ -n "$loop_mode" ] && [ "$loop_mode" != "$mode" ]; then
-		echo "check: conflicting loop modes: -L/--loop-on-fail and --loop are mutually exclusive" >&2
+		echo "check: conflicting loop modes: -L/--loop-on-fail, --loop and --loop-while-successful are mutually exclusive" >&2
 		usage
 	fi
 	loop_mode="$mode"
@@ -422,6 +426,7 @@ parse_check_args()
 	long_opts+=",iterate:,iterate-while-successful:"
 	long_opts+=",loop:"
 	long_opts+=",loop-on-fail:"
+	long_opts+=",loop-while-successful:"
 
 	compat_old_option "$@"
 
@@ -537,6 +542,10 @@ parse_check_args()
 			_set_loop_mode always "$2"
 			shift
 			;;
+		--loop-while-successful)
+			_set_loop_mode while-successful "$2"
+			shift
+			;;
 		-h|--help)
 			usage
 			;;
@@ -808,11 +817,13 @@ _add_bad() {
 
 # Print the aggregate results of the current loop once all loop_total runs
 # have been recorded, then reset the loop state so that the next test can
-# start.
+# start.  A non-empty @force argument ends the loop before loop_total runs,
+# which is used to stop a while-successful loop at the first failure.
 _try_loop_aggregate() {
 	local test_seq="$1"
+	local force="$2"
 
-	if ((${#loop_status[*]} >= loop_total)); then
+	if [ -n "$force" ] || ((${#loop_status[*]} >= loop_total)); then
 		printf "%s aggregate results across %d runs: " \
 			"$test_seq" "${#loop_status[*]}"
 		awk "BEGIN {
@@ -848,7 +859,12 @@ _stash_test_status() {
 			# any failed run fails the test
 			_add_bad "$test_seq"
 		fi
-		_try_loop_aggregate "$test_seq"
+		# a while-successful loop stops at the first failed run
+		if [ "$test_status" = "fail" ] && [ "$loop_mode" = "while-successful" ]; then
+			_try_loop_aggregate "$test_seq" force
+		else
+			_try_loop_aggregate "$test_seq"
+		fi
 		# the rerun loop updates @bad by itself; @notrun results are only
 		# counted in the aggregate
 		return
@@ -868,7 +884,8 @@ _stash_test_status() {
 		notrun+=("$test_seq")
 		;;
 	pass)
-		if [ "$loop_mode" = "always" ] && ((loop_total > 1)); then
+		if { [ "$loop_mode" = "always" ] || [ "$loop_mode" = "while-successful" ]; } \
+		   && ((loop_total > 1)); then
 			# start a rerun loop
 			_stash_loop_files "$test_seq" ".rerun0"
 			loop_status+=("$test_status")
-- 
2.56.0

