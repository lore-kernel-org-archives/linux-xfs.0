Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000954;
	b=k4SHIbF5RZQ8NURoFPyYBbfYkM3ouslSN5mSlgri0bx/dnx8FhqAa5CtYB77tc+O0uW+
	 ot+qbpB32tp5OxcPdGFkEACcMA6xLjMLFT/GK+nvlJfqppzHwxCItVBpsUk2+0qL/7FoO
	 HX2QNy3nxrf1PVTcClL8mFRKrvG+3uIt+bv6WbL9+ixU51QJ0koVVAJ9umo7D2oZnx5Er
	 1UB0HV/fQ5cCcESGa5QbDmaZ5vtmkZZRbJTpVyK2O2hBDAT53nShIUlrvan9oWV9OMdO4
	 weJ0N0fbZXV6IrykHdLxxSy6OZfV+e5zaEwrQT8IhCCpYx90K7m+UDZOZDkkJrqEeOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JsRvBhZFJ6geJNwWaP835t6p44a0oNU46dwFk/etS/s=;
	b=dGkONHZ2EfVtUJAh1xJxh1b6Ph/5GxiRgyMSBKeEy8brv7tjFRMqUwUwOUDJC1EXsoGr
	 M93a143w3nKK6a6Dy8OJdXr2xe+iywhmvzOSkqLcN5TAxBKy/vFGxbrCyDoPtUZVyBlmM
	 p8AmtW6ZK+vF8EMK4gTyZIZkxXn0etbghx2pHabdb30KFOXCVshYcbaw7uhXdqrWyUZT3
	 RNgTgzZvJcgyqsX8zUFY0g2Ow8FrGNtC4zHgXcogPfau5xNhdqJFnF1N7JcyPo6xV6gux
	 lfIaC/0mt7TgiwONcxRvZpK+EhqhrxEOf/2c7665xZDpW8SCWdSNvbyKop1aYje1MHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dlns2q9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCBE60A2629;
	Fri, 11 Dec 2026 14:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dlns2q9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09B3C1F01805;
	Fri, 11 Dec 2026 14:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000954;
	bh=JsRvBhZFJ6geJNwWaP835t6p44a0oNU46dwFk/etS/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dlns2q9GDi6Fzh+dTz47IJak1EQduZ2a3yi5WKoHtPBX7CzMx2dhLsOTyS0D6Qtk7
	 RI0Cr6t+xVPFXSUfNXsoZhxq3CAgEZDppsD9oOY9Z4UVmJMGT4hz53YABAOOvWfwUH
	 lDcdb2w0LOA0vZWwckWQeAMXvADkgqjM8gNkhHQGZWAWorkbnRpUNgZ/f8TI/hFI+o
	 qbXR4EJQiQX2oFZAcIA1VrGHIxQkCk4luFWMpWMhr2P38uZijHvY8gckNmcE/KONsJ
	 oEKY1CXbgAvlniPzasDD5gKbHxnwaL5lJaCZ9HMIHs4Oxi6u8gx6E4gJFWlq3RfQjv
	 OPIC9uB8pMPVA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Christoph Hellwig <hch@infradead.org>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 3/4] check: add --loop-on-fail long alias for -L
Date: Fri, 11 Dec 2026 22:55:33 +0800
Message-ID: <20261211145534.3138580-4-zlang@kernel.org>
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

The -L option reruns a test <n> times after its first failure.  Give
it the long alias --loop-on-fail so that all the per-test looping
options can be described consistently as a --loop family.

Signed-off-by: Zorro Lang <zlang@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 check | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/check b/check
index 360ce39d..0015b24b 100755
--- a/check
+++ b/check
@@ -26,7 +26,7 @@ do_report=false
 DUMP_OUTPUT=false
 iterations=1
 istop=false
-# Selected by -L / --loop: "", "always" or "on-fail"
+# Selected by -L / --loop and its siblings: "", "always" or "on-fail"
 loop_mode=""
 # Total number of runs for the current loop mode
 loop_total=0
@@ -70,7 +70,7 @@ General options:
                             iterate the test list <n> times, but stops
                               iterating further in case of any test failure
     -l                      line mode diff
-    -L <n>                  loop tests <n> times following a failure, measuring
+    -L, --loop-on-fail <n>  loop tests <n> times following a failure, measuring
                               aggregate pass/fail metrics
     --loop <n>              run each test <n> times, measuring aggregate
                               pass/fail metrics (test fails if any run fails)
@@ -391,10 +391,10 @@ process_remain_tests()
 	done
 }
 
-# Record the loop mode selected by -L / --loop and normalize its count into
-# the total number of runs (including the first one).  The loop modes are
-# mutually exclusive, while repeating the same mode just overrides its
-# count.
+# Record the loop mode selected by -L / --loop / --loop-on-fail and
+# normalize its count into the total number of runs (including the first
+# one).  The loop modes are mutually exclusive, while repeating the same
+# mode just overrides its count.
 _set_loop_mode()
 {
 	local mode="$1"
@@ -402,7 +402,7 @@ _set_loop_mode()
 
 	[[ $count =~ ^[0-9]+$ ]] || usage
 	if [ -n "$loop_mode" ] && [ "$loop_mode" != "$mode" ]; then
-		echo "check: conflicting loop modes: -L and --loop are mutually exclusive" >&2
+		echo "check: conflicting loop modes: -L/--loop-on-fail and --loop are mutually exclusive" >&2
 		usage
 	fi
 	loop_mode="$mode"
@@ -421,6 +421,7 @@ parse_check_args()
 	local long_opts="fs:,exact-order,large-fs,extra-space:,udiff,help"
 	long_opts+=",iterate:,iterate-while-successful:"
 	long_opts+=",loop:"
+	long_opts+=",loop-on-fail:"
 
 	compat_old_option "$@"
 
@@ -528,7 +529,7 @@ parse_check_args()
 			export SCRATCH_DEV_EMPTY_SPACE="$2"
 			shift
 			;;
-		-L)
+		-L|--loop-on-fail)
 			_set_loop_mode on-fail "$2"
 			shift
 			;;
-- 
2.56.0

