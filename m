Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000946;
	b=4AQgCH+l4fss3bxCtcyTabLSZ2npT/rOcaaI/Yw9vh/+iYC14p4WnQv2OZRJbnYstHwy
	 8YzD94HVR00Lmz1LSffHlY51uzsEQb5bIIwhjKrxgwHrZ9N0jVTEqUePo/3L9/1OF3vdp
	 f0TRKEDqKLaBEg4Jnyl6vUVAw90c68yOc4x7QlRDwI/x48ZcTLggYEoRVhM8GDZs4ASNo
	 AEOir5w1690+ESBnm/jO4+jEaApa6jBSgaO29kaAuWldj5WPCXYGCo7jiTu3/hUFNXjMD
	 rlrlQcM74gYSyiSPfSxhYgabpQVfNiiZTvG7IrvMU8ppdi80jbPlLZc+etRYq2BxLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xhPMdq4z8rKj/8b1JTOOoPKv3in1bGyucFWtSFC0xfo=;
	b=sxzqG39FjBJHDL9MkVVYT1l8rK5y2zztBLZ1V77FwW6kTbHBCmpfh+HNpHwRrJ/k0SGa
	 QseOsHbG+E+gkSykg1SwBK8SiZL/hsYfidmKkEym8iCxNkpeL5h6m+Uvco7IKWOY9usHE
	 eKP5daFdPM0Lo152VpdBTTlPXWGFqwp/cDzP93mX4X9KmUIBlKlOcSU2chKoe5UE4RzvE
	 Pw1E4KTMLvfnziagWfOCtQpFch/3QVXxlxltQXuz6TwOch2QPMfB0a/Bbl+JPPIIWAVLz
	 aF55k99kq57KBVKEawqFGuCrZJmTz4CkjOkl7HmzRPk2/5bwbzfWb41CLB0cbGkvxcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzRoZDxq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB94606A329;
	Fri, 11 Dec 2026 14:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzRoZDxq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC4DA1F01565;
	Fri, 11 Dec 2026 14:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000946;
	bh=xhPMdq4z8rKj/8b1JTOOoPKv3in1bGyucFWtSFC0xfo=;
	h=From:To:Cc:Subject:Date;
	b=NzRoZDxqvjSRS5G1fyLOFDstWe9MHjo2/hR3Z8oI0jbr9i3OslC9Ta+fPmmRUmgmW
	 L0fIKx+CxE3IKDvNivgnaaGo1z57Z9qsyqNRXRarLEJ8qmgGT9sOCOUydSl87EdXWN
	 x2M3G8aN0o2g2PgNEJA9voGNG+cXvL8rBFcAFQOfeqmODbfDqUA5sQHR2RsQovy6pn
	 3U3sGH2FUkUiHJZMy2fBH5lLQQU6iO58aQQg8BTx9RBnevtvcMhaWDkRz8wLlzJYO8
	 tMcXfTQwPLtBtnfJKX2ihWZEHSf8KofNLHXFqO/4pKuGHrtGPLrWI4oUQ8isNxEmCm
	 YITjMUl9IPsdA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Christoph Hellwig <hch@infradead.org>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 0/4] check: add --loop* family options for repeating tests
Date: Fri, 11 Dec 2026 22:55:30 +0800
Message-ID: <20261211145534.3138580-1-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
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

===
The previous RFC version:
https://lore.kernel.org/fstests/axvtJ3SKxtFw24xo@zlang-mailbox/T/#m04fc78ea97cc81318207ad8e7a5aeb145b9da28c

This version rebases the series onto the latest for-next branch and
includes minor refinements to each commit with no functional changes.
===

This series originates from Ted Ts'o's RFC:

  [PATCH RFC] check: add new option "--loop <n>" which runs each test multiple times
  https://lore.kernel.org/fstests/20260415213248.1795275-1-tytso@mit.edu/

At the time, we didn't reach a consensus, and because the argument parsing in
./check was quite messy, I decided to refactor it before introducing more
options. That refactoring is now complete:

  https://lore.kernel.org/fstests/20260826102857.3224318-1-zlang@kernel.org/

so I think it's time to revisit this RFC and the follow-up changes.

 --loop re-runs each test unconditionally, fixing two problems of "-i
 <n>": per-run artifacts (e.g. NNN.out.bad) were not preserved, and
result.xml was rewritten for every test set, losing cumulative junit
statistics.  That RFC predates the check argument-parsing rewrite to
getopt, so patch 2 was rewritten on top of it, generalizing the -L
rerun state machine to support multiple loop modes.

Per-test looping options (mutually exclusive; repeating the same mode
overrides its count):

  --loop <n>              run each test <n> times.  Artifacts of every
                          run are stashed with .rerunN suffixes, the
                          junit report gets one testcase per run, an
                          aggregate pass/fail line is printed, and the
                          test fails if any of its runs fails.
  -L, --loop-on-fail <n>  rerun a test <n> times after its first
                          failure (<n>+1 runs in total).  Existing -L
                          behaviour, now with a long name.
  --loop-while-successful <n>
                          run each test up to <n> times, stopping at
                          the first failure; handy for bisecting
                          flaky tests.

Whole-list iteration gets long names as well:

  -i, --iterate <n>       iterate the entire test list <n> times
  -I, --iterate-while-successful <n>
                          same, but stop after the first round that
                          contains a failure

The short options -i, -I and -L keep their existing behaviour and
remain available. Maybe we can remove them one day, or keep them.

One open question about the junit report: with --loop each run adds a
testcase to result.xml, but the testsuite tests/failures attributes
still count unique tests, consistent with the "Ran: ... / Failed ..."
summary.  Before this series the two were always equal, so report
consumers that assume tests matches the number of testcase elements
would see them diverge for the first time.  We kept the current
semantics for now; comments on whether the attributes should count
per-run testcases instead (a follow-up common/report change) are
welcome.

Thanks,
Zorro

Theodore Ts'o (1):
  check: add --loop option to run each test multiple times

Zorro Lang (3):
  check: add long aliases --iterate and --iterate-while-successful
  check: add --loop-on-fail long alias for -L
  check: add --loop-while-successful option

 check | 152 +++++++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 120 insertions(+), 32 deletions(-)

-- 
2.56.0

