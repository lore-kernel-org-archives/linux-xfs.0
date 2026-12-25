Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.226.36.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167253;
	b=3NX8AiBoHUR8KVUfyq9CX297IV+bxB0e+BPXwNLHh+mqZNoQLvH6uo4SuY8jl5dvi1L/
	 G7+WNGyUBrFtQSC+YSbbubOfofaKncX0zzel4xBM7BcoydEsd7nxNfOen9f3/oq1iVrOE
	 63S+WXEX8TCXsRXnjXXiLkwhnXwN7N/ab55G+yDB4mF2th7W1aaQpUx5hlzSXmuWMBjKj
	 Lt+T6H6O0hlEyjQwpiDMFNrWNx/V5Dumm/BdiB9wyYUFxiarq6DYDJha8uH8fpf4P5SIZ
	 H8aUmxRrH4e/kV00GCG7e93Qf7qLdyPsWL2BShFsqrvIDkkOFqqwqKAzRU446PhCVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167253;
	h=DMARC-Filter:X-Virus-Status:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date:From:To:Cc:Subject:
	 Message-ID:X-Sender:User-Agent;
	bh=UGjME8xD3Agnxwa9YmJz3eh89aU8yKQ9NhuQWPE+0RU=;
	b=oVLETWxqrFJO8N+VWWfYHPrN/XG1+4rTQffJlf8IeAwmbuD/mddHRM+4GBEBhLRpw5XT
	 YLKofRB09+w3TVv0NeLQVgY0yUff1BbFZS/jXcKqQJnWPZTzv+BVMVjRnqHZGCXhkVjn2
	 woxYPG9uwYY2GpGd43roaqipMHABjsw4oDz6i/P9fGL8NQ/mlDJxrYU18lExxBtI8CMYb
	 R/dYKhePdE7oMM7sr2x9za23Lvo3J+GJKRXQ1yZNzPFu1EKPMm6zrOaQ8l/MPbgBY6c/I
	 kUoN+370UsgQ6ccLwF6tWENf8hWCJVtUsIHC/nF5EzUNuCji19marEnCj7PtiSX+djA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xserver.co.jp;
	spf=pass smtp.mailfrom=xserver.co.jp;
	dkim=pass header.d=xserver.co.jp header.i=@xserver.co.jp header.a=rsa-sha256 header.s=default header.b=JhgExguZ;
	arc=none smtp.remote-ip=202.226.36.233
Received: from dsv0.sixcore.ne.jp (dsv0.sixcore.ne.jp [202.226.36.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108B4606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 02:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xserver.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xserver.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xserver.co.jp header.i=@xserver.co.jp header.a=rsa-sha256 header.s=default header.b=JhgExguZ
X-Virus-Status: scanned (With Secure/Atlant/virusgw101.sixcore.ne.jp/)
Received: from dsv0.sixcore.ne.jp (localhost.localdomain [127.0.0.1])
	by dsv0.sixcore.ne.jp (Postfix) with ESMTP id C1BB2980275;
	Fri, 25 Dec 2026 11:54:03 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xserver.co.jp;
	s=default; t=1798167243;
	bh=UGjME8xD3Agnxwa9YmJz3eh89aU8yKQ9NhuQWPE+0RU=;
	h=Date:From:To:Cc:Subject:From;
	b=JhgExguZE7ikL24UlmjZpM249txblr5g0mAUR9IcDQ5R1LEpgkOLT2zMPj4JQtsvK
	 SI3ha8ZIX7qVp8D16ySOU+mpKeiW1cBHAsfqzga9CFSvQDj0s3V4yFz0nf6iFjTFWb
	 j4Vbm8L/6EkSXybec3m6R6BeELfXj3vNxbJs+IUC37YELyhU/ShqGCNfM9f8bUkR66
	 ABSVnBKn5+5YrdDFj+Myz/poE65iwJPniaohXK/AiRLJGaxAULVqMPLWz0glZkas95
	 W0Ole6iIA/2OShxTbvSpSShqczBG24VqLn+XGG9S12Rq0I8Pm7Is9+vvCA+cFwbeGc
	 EEJL8Yjj62dbw==
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Fri, 25 Dec 2026 11:54:03 +0900
From: Takumi Kamada <t.kamada@xserver.co.jp>
To: <linux-xfs@vger.kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
 Brian Foster <bfoster@redhat.com>
Subject: [PATCH RFC] xfs: stop bnobt locality scan past the best candidate
Message-ID: <3c9ba05625d58d42b465dbbb55292249@xserver.co.jp>
X-Sender: t.kamada@xserver.co.jp
User-Agent: Sixcore Webmail/0.2

Commit fec0afdaf498 ("xfs: reuse best extent tracking logic for
bnobt scan") moved the locality check after the minlen check.
In xfs_alloc_cur_check(), undersized free extents are skipped
without deactivating the bnobt cursor. Even after finding a usable
candidate, the opposite-direction scan can therefore continue
to the edge of the AG, causing severe CPU-bound write latency
on heavily fragmented filesystems.

On an affected test filesystem with no free extents larger than
63 blocks, 18 of 1,036 measured locality search intervals (1.7%)
followed cur_left with minlen=63 and accounted for 99.3% of the
measured search time. In a separate run, 600 of 603 occurrences
of this path reached the AG end despite having a usable candidate.

Restore early termination before the minlen check. Once a
candidate exists, deactivate a bnobt cursor if the minimum
possible distance from its raw extent to the target exceeds
acur->diff. Subsequent nonoverlapping records in that direction
cannot be closer, and acur->diff never increases when a candidate
is accepted. A strict comparison retains equal-distance candidates.

This is intended to preserve candidate selection without extra
alignment or busy extent lookup. This is similar in spirit to
commit 3ef22684038a ("xfs: Reduce unnecessary searches when
searching for the best extents"), which optimizes the size-mode
search.

On the same filesystem, 256 MiB O_DIRECT writes with 252 KiB and
1 MiB blocks went from 36.6 s and 37.6 s to 0.21 s and 0.17 s
(median of three runs), and xfs_alloc_cur_check calls dropped from
about 160 million and 168 million to about 3,000.

This patch and report were prepared in part with LLM assistance.

Fixes: fec0afdaf498 ("xfs: reuse best extent tracking logic for bnobt 
scan")
Signed-off-by: Takumi Kamada <t.kamada@xserver.co.jp>
---

Test environment:

   Kernel:       locally built, based on Ubuntu 6.8.0-149
   Storage:      md RAID10, 10 NVMe SSDs, 256 KiB chunk
   FS geometry:  4 KiB blocks, 32 AGs of 152,612,736 blocks (nominal)
   Stripe:       sunit=64, swidth=320 (filesystem blocks)
   Mount option: allocsize=2048k
   Free space:   ~70.3 million extents, 98.7% of them (99.9% of free
                 blocks) 32-63 blocks long; none of 64 blocks or more

Historical observations on the unpatched kernel (earlier runs in a
different directory, not part of the A/B test below):

   dd bs     count   elapsed    cur_check events
   252 KiB    1040     3.53s          14,815,845
   256 KiB    1024     0.31s               5,119
     1 MiB     256     3.31s          10,804,601

   In those 252 KiB tracepoint runs, the slow path was cur_left
   with minlen=63: mean 77.7 ms, maximum 146.9 ms (elapsed lookup
   intervals, not CPU time). The AG-end trace showed the final
   free record ending exactly at block 152,612,736 (exclusive).

Before/after measurements on the affected filesystem:

   Both kernels are local builds of the same Ubuntu 6.8.0-149 source;
   apart from this patch they differ only in unrelated local patches
   outside fs/xfs. All writes went to the same directory, whose files
   are allocated starting near the beginning of AG 11 (agbno 879,617
   in both runs), so each pathological walk covers almost the whole
   AG. Each size was run three times; files were removed after the
   nine runs. Elapsed times are as reported by perf stat counting
   xfs:xfs_alloc_cur_check. Median (range):

   dd bs     elapsed (s)                              cur_check events
             before               after               before        
after
   252 KiB    36.63 (30.6-126.7)   0.211 (0.208-0.220) 160,127,923   
3,059
   256 KiB    0.262 (0.260-0.350)  0.264 (0.262-0.265)       5,122   
5,122
     1 MiB    37.64 (13.5-49.0)    0.167 (0.167-0.174) 168,188,437   
3,342

   Almost all of the time was sys time on the unpatched kernel
   (e.g. 35.5 s of 36.6 s).

   Tracepoint runs (252 KiB, 1,040 writes each):

     minlen=63 cur_left:  415 before, avg 131,031 us (54,378 ms total)
                          415 after,  avg       8 us (     3 ms total)
     Near-AG-end reaches (separate run, bnobt records >= agbno 
152,500,000):
                          981 of 989 before, 0 of 992 after
     256 KiB: no minlen=63 cur_left occurrences before or after.

- Allocation selection: both 252 KiB traced runs recorded 1,041
   xfs_alloc_cur events. The 415 minlen=63 cur_left occurrences in
   each run had identical distributions of selected extent offsets
   relative to the target:
   375 at -127, 23 at -191, 11 at -255, 3 at -383, and one each
   at -319, -831 and -959 filesystem blocks. In every case the
   selected extent was to the left of the target, despite the
   additional right-hand scan on the unpatched kernel.

   Absolute allocation positions differed between the runs.
   The initial free-space state was not identical.

Validation and remaining work:

- Upstream: the patch is against xfs-linux for-next (22d6f14a698a,
   "xfs: check the disk address for hardware atomic writes"); it was
   compile tested there (x86_64 defconfig with XFS_FS=m, and W=1 for
   xfs_alloc.c with no warnings). Runtime testing was done only on
   the 6.8-based kernel above.
- No fstests run yet.
- I have reviewed the patch and the measurements above, and can
   run further tests on this filesystem if that would help.

The patch addresses scan cost, not fragmentation itself.

  fs/xfs/libxfs/xfs_alloc.c | 18 ++++++++++++++++++
  1 file changed, 18 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_alloc.c b/fs/xfs/libxfs/xfs_alloc.c
index bb5e83232f..d51fd034b6 100644
--- a/fs/xfs/libxfs/xfs_alloc.c
+++ b/fs/xfs/libxfs/xfs_alloc.c
@@ -1014,6 +1014,24 @@ xfs_alloc_cur_check(
  		return -EFSCORRUPTED;
  	}

+	/*
+	 * Once we have a candidate, stop walking bnobt records when
+	 * their minimum possible distance exceeds the best distance.
+	 * Later nonoverlapping records in the same direction cannot
+	 * be closer. Keep equal-distance candidates eligible.
+	 */
+	if (isbnobt && acur->len) {
+		xfs_agblock_t	last = bno + len - 1;
+
+		if ((cur == acur->bnogt && bno >= args->agbno &&
+		     bno - args->agbno > acur->diff) ||
+		    (cur == acur->bnolt && last <= args->agbno &&
+		     args->agbno - last > acur->diff)) {
+			deactivate = true;
+			goto out;
+		}
+	}
+
  	/*
  	 * Check minlen and deactivate a cntbt cursor if out of acceptable 
size
  	 * range (i.e., walking backwards looking for a minlen extent).

base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
-- 
2.34.1
