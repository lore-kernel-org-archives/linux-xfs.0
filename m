Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.226.36.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190177;
	b=NqdvwkPltvzENNFrk4isdAAmc14D3HlP43NS8tnVPveqDFV5O4M34alvH1T8cbXsNHaE
	 lUerngoCbgTAXLvOa4icKPdt5qCPkUaYNBFqREYW5owVUnhGZIQ0aX9UOEjwAiNpS4Qmy
	 J2Jg5RQHZYJQz5IY8/ujrLRLvwHFnj/4j667kGLJGrzvKnnQFN/v2zx0UwVqw6lzsP8Sb
	 kcwI6CfaUzHqMWdaEuoFikROU+K/GpUILjdHfWMsidOceroQBypL4dRcK+7lQpftmlKYM
	 GRJBruGb4R4RueSAzBrrLkFEjUzzTSdFqS8cGqwdiMkkKXz7vV7464YwIPAoAQB3n4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190177;
	h=DMARC-Filter:X-Virus-Status:Received:DKIM-Signature:Received:
	 Message-ID:Date:Subject:From:To:Cc:User-Agent:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Priority:Importance;
	bh=aPWIlkygnZGChgyHA6r+rJ2Q96p1JdxSsPvY3LBB+so=;
	b=3H/VgRHu5VWN5y19UiAFWiQuU7Jv7qX8KWaZ4jnnwr1GA29glY3RPo/Wb1f1xE8aPlpT
	 6IlenZIj3pQobfv+Y8bdvg0N3BOGF3294qZuEOWPpg4AY5mSBzyYi1ya2E3jqbaNAPuCI
	 Cem0WdfvZLD4Ii1yqZnVLxo/LjJJDjZAUChQhY4JheDzKlI+iZRC5VV0bYfnyKNmfhXYo
	 JdysXDa09cAURzSagdtA/89HFJasSGEVjNAWwBsBGgNt5uVVSnSWqURJi1pIsOGqlIc0l
	 ydRBpo+dfoxFaRhtfnb8n9ZdvFXKEiTtoy2yUqg0gI1BYM4eYdmnsVNZNmy+Pa/ApCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xserver.co.jp;
	spf=pass smtp.mailfrom=xserver.co.jp;
	dkim=pass header.d=xserver.co.jp header.i=@xserver.co.jp header.a=rsa-sha256 header.s=default header.b=q21sGJIf;
	arc=none smtp.remote-ip=202.226.36.233
Received: from dsv0.sixcore.ne.jp (dsv0.sixcore.ne.jp [202.226.36.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBC8606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 09:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xserver.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xserver.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xserver.co.jp header.i=@xserver.co.jp header.a=rsa-sha256 header.s=default header.b=q21sGJIf
X-Virus-Status: scanned (With Secure/Atlant/virusgw101.sixcore.ne.jp/)
Received: by dsv0.sixcore.ne.jp (Postfix, from userid 1002)
	id 3D8719802C7; Fri, 25 Dec 2026 18:16:14 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xserver.co.jp;
	s=default; t=1798190174;
	bh=aPWIlkygnZGChgyHA6r+rJ2Q96p1JdxSsPvY3LBB+so=;
	h=Date:Subject:From:To:Cc:From;
	b=q21sGJIfXxVi46vzt4bbLBeVcnEY89mVN4yodNCj2p8EceQ1aBEINlqcQICMkjB8Z
	 bq35/02R7bYO6v68fcYI4DkWOxrgpGVg33590ZVJbC4+4lRydVao5FsjOLT1sUcDsb
	 vdUfbmQ2GEkXwrR+6pwckUT/vS9vclSW0J7GeDRl+8miYowP6Tz2ngyvp1pPN+gGk2
	 YWEQ+bYp+rhHG01WtS4M74ziz2fFgwVMrheTRndiqnWOkJuTLPLA4gRApp4DX8IVxF
	 1lYORZO/qXttJITMjqsGkIpzTp4Rf5arGjDnKG4atc/t+YpOPDyJOMo9RBARdBL419
	 CnFOt9InXzTaA==
Received: from 52.194.82.199
        (SquirrelMail authenticated user t.kamada@xserver.co.jp)
        by dsv0.sixcore.ne.jp with HTTP;
        Fri, 25 Dec 2026 18:16:14 +0900 (JST)
Message-ID: <53064.52.194.82.199.1798190174.squirrel@dsv0.sixcore.ne.jp>
Date: Fri, 25 Dec 2026 18:16:14 +0900 (JST)
Subject: [PATCH RFC RESEND] xfs: stop bnobt locality scan past the best candidate
From: "Takumi Kamada" <t.kamada@xserver.co.jp>
To: linux-xfs@vger.kernel.org
Cc: "Carlos Maiolino" <cem@kernel.org>,
 "Darrick J. Wong" <djwong@kernel.org>,
 "Brian Foster" <bfoster@redhat.com>
User-Agent: SquirrelMail/
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-2022-jp
Content-Transfer-Encoding: 8bit
X-Priority: 3 (Normal)
Importance: Normal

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

Fixes: fec0afdaf498 ("xfs: reuse best extent tracking logic for bnobt scan")
Signed-off-by: Takumi Kamada <t.kamada@xserver.co.jp>
---

Resending because the original posting was mangled by the mail
client's format=flowed setting and could not be applied with b4.

Original posting:
https://lore.kernel.org/linux-xfs/3c9ba05625d58d42b465dbbb55292249@xserver.co.jp/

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
            before               after               before        after
  252 KiB    36.63 (30.6-126.7)   0.211 (0.208-0.220) 160,127,923   3,059
  256 KiB    0.262 (0.260-0.350)  0.264 (0.262-0.265)       5,122   5,122
    1 MiB    37.64 (13.5-49.0)    0.167 (0.167-0.174) 168,188,437   3,342

  Almost all of the time was sys time on the unpatched kernel
  (e.g. 35.5 s of 36.6 s).

  Tracepoint runs (252 KiB, 1,040 writes each):

    minlen=63 cur_left:  415 before, avg 131,031 us (54,378 ms total)
                         415 after,  avg       8 us (     3 ms total)
    Near-AG-end reaches (separate run, bnobt records >= agbno 152,500,000):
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
 	 * Check minlen and deactivate a cntbt cursor if out of acceptable size
 	 * range (i.e., walking backwards looking for a minlen extent).

base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
-- 
2.34.1
