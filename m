Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496436;
	b=IzMRLWdMBcTgjfcqK0bHWeS71thzDgz43MWcH1+EzjxTtn+GiWQgffYDG12GhNjE6HH8
	 Pio4NoMG3J5BAAk68eBtzuTkLB69hU+wXfy1PQqWM6UCq0YpDGHsR9uD5/krvzKGtSZN5
	 03tPhQOvK4hnEN4TPNWZYiwdks3p801pt2SRrWfXM1lQNlHgpGRZX08/2beH+LPqdS8Gn
	 NqiVAc4eBsWbNL+OAUsIYh/Mm/JxRMeHZbDIkFWAjNN1nSkQiksPXrnJ9ffUIh/HtxcFY
	 N12ZWpwrcmK20mzVSm0TLQ6FYMIkWAtkb4A5MuZogFBAKJ1k/otO1prZMjEi/tJpdcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496436;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:Sender:X-CM-SenderInfo;
	bh=niSaiL1lb2VSjnkzDwOCeC4tKWVyZ1cFkRhS8hgWvMA=;
	b=u3FlyoT7P+DDT0DX7uM5Lldv5KQQD6s/b7urAWMIV4Q9kGjTeJlRBjGDhvCcLLJ09NOD
	 eJ7wYt0N/5We/nEMpiy4nojHr4Qj1BqQyuo8vo5zWEMdTJlMRWf/lISLmDK1PmVjjRVek
	 XUXfg0JVzDFBR8zaRzpQ97nOKNPyHpTJOReu/ZAVZgai8zCF4U7mq/8ozAIZ9UUc01MaG
	 vIqnDOlIs8SyIAG+R9A2Qxi/2eEPxROwBNYG8PiwKN2B9e9erJ7tFoNh+f64PbrzZRbMi
	 8CDlxon9kd5U2VqTXu8GcM3BuD9p1m3hSDOroLA2bluDFidS1ubJczLDiupcWHXdS6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UNZ9iy0q;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537C7606A684;
	Thu, 17 Dec 2026 08:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537C7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UNZ9iy0q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ni
	SaiL1lb2VSjnkzDwOCeC4tKWVyZ1cFkRhS8hgWvMA=; b=UNZ9iy0qMAyS4ikkCa
	Vt2x4edjyMUMoQmW63BxEVlJXhStDe9sawJ8FcZmwZMi9yFqOlQUmDOdhwGxeduH
	moAnJT8wCYbCCiQUdEIoWZfeN19hA6Ywc2Rv+SGQkbbwszehzv8AvO0WHElvZ24m
	bTb+j4p76BxSaSLxczF6LGLI0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBHTpdHniNrRWDdOQ--.34552S2;
	Thu, 17 Dec 2026 16:33:11 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	Eric Sandeen <sandeen@redhat.com>,
	zhangshida2026@163.com
Subject: [PATCH v4 0/2] xfs: optimize getbmap shared-extent lookups
Date: Thu, 17 Dec 2026 16:33:09 +0800
Message-Id: <20261217083311.2455975-1-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wBHTpdHniNrRWDdOQ--.34552S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF4ktFyrGFy7Cry5Zw4DXFb_yoWrKrWkpF
	Zakr45Kr4kta4fZ3s3Aw18Ar1fWws7GF45ur93Gr13Za43AF1xAw4S9F15u34UCry8Kr1Y
	vr4q9w1v9F1UXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ulg4hUUUUU=
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC6AldaWsjnklaGwAA3L

GETBMAPX reports a file's extent map.  On a reflinked file it must mark
which extents are shared, and it asks that question once per written
extent.  Every query pays a fresh refcount btree cursor and a root-to-leaf
descent, so a full-map walk over a reflinked file spends most of its time
in cursor setup and descents.

The real users are xfs_fsr (defrag), xfsdump and xfs_io -c bmap.  This is
a diagnostic path, not a hot one, and there is no production report behind
it; the win is modest and isolated to GETBMAPX, and the hot iomap/CoW
callers are untouched.  The per-extent cursor setup is clearly wasteful
and the fix is contained, but we concede it is not a performance-critical
path.

The series:
  1. reuse the refcount cursor in getbmap - hoist the cursor, AGF buffer
     and one empty transaction across the walk; release at least every
     128 queries to bound the AGF hold.
  2. step the getbmap refcount cursor forward - step the cached cursor
     with xfs_btree_increment() instead of re-descending, bounded by
     XFS_REFLINK_SHARED_ADVANCE (8 fsblocks).  The walk is implemented once
     in libxfs (xfs_refcount_find_shared_walk); xfs_refcount_find_shared()
     becomes a one-shot wrapper.

Performance (kernel-isolated GETBMAPX loop, mkfs -m rmapbt=1,reflink=1
-d agcount=4, v7.4-rc6, Kunpeng 920 + NVMe, mean of three interleaved A/B
runs, srcversion verified per leg):

                      original    series tip
  contiguous 10000    13010 us    2314 us  (5.6x)
  scattered 3000       3804 us    2286 us  (1.7x, no regression)

The hoist alone (patch 1) is 3.0x on the contiguous file; a CoW-fragmented
reflinked file with many shared/unshared boundaries is 9.3x.  bmap -v
output is byte-identical to base on every layout tested.  The AGF hold was
measured against a concurrent allocation-churn writer in the same AG: the
writer's p99 with the batch-128 hold overlaps the original, and the
multi-ms tail is present with and without the walk (patch 1).

Changes since v3:
  - Gate the empty transaction and the cache on a multi-entry data-fork
    walk of a reflinked, non-realtime inode (bmv_count > 2), so non-reflink,
    single-entry and RT walks do not allocate an unused transaction (Eric,
    Sashiko).  Use bmv_count rather than if_nextents so a single extent
    with many CoW boundaries still benefits (Sashiko).
  - Consolidate cache cleanup into xfs_reflink_shared_cache_destroy()
    (release + cancel transaction in one place); rename _done to _drop
    (Eric).
  - Justify the batch size in patch 1 by the AGF-hold bound and the writer
    p99, without referencing the advance (Eric).
  - Comment the find-end asymmetry; move the walk doc comment onto its
    function (Eric, Sashiko).
  - Style: } else {, drop a stray blank line and the now-internal _drop
    prototype from the header (Eric).

Sashiko also flagged an out-of-bounds read when a reused cursor meets a
corrupt refcount btree.  We confirmed it is real, but it is a pre-existing
generic btree traversal bug: a wrong-level sibling/child block is accepted
because the verifier checks bb_level only against the tree height, not the
traversal level.  It was independently reported by David Lee (OpenAI
Security / Trail of Bits) [1], and Dave Chinner's review [2] directs the
fix to be centralized in xfs_btree_lookup_get_block() rather than added to
the cursor descent.  That is a separate btree-core change, so it is not
carried here; this cache is correct on a healthy filesystem.

[1] https://lore.kernel.org/linux-xfs/20260731120344.558808-1-david.lee@trailofbits.com/
[2] https://lore.kernel.org/linux-xfs/am0voArOlA31WBC3@dread/
v3: https://lore.kernel.org/linux-xfs/20261216141454.1903868-1-zhangshida@kylinos.cn/
v2: https://lore.kernel.org/linux-xfs/20261215140236.1182707-1-zhangshida@kylinos.cn/
v1: https://lore.kernel.org/linux-xfs/20261208084307.33860-1-zhangshida@kylinos.cn/

Testing:
  - bmap -v byte-identical to base on contiguous, scattered and
    CoW-fragmented layouts.
  - xfstests reflink/clone/getbmap subset passes (only the pre-existing
    xfs/588 fails); parallel unshare/re-reflink race and crash/recovery x3
    clean; xfs_repair clean.
  - Full xfstests -g auto on the series-tip binary (v7.4-rc6): 1166 tests,
    29 failures - the exact environmental set that reproduces on the
    unpatched base kernel; no regression.


Shida Zhang (2):
  xfs: reuse the refcount cursor in getbmap
  xfs: step the getbmap refcount cursor forward

 fs/xfs/libxfs/xfs_refcount.c | 192 ++++++++++++++++++++++++-----------
 fs/xfs/libxfs/xfs_refcount.h |  19 ++++
 fs/xfs/xfs_bmap_util.c       |  34 ++++++-
 fs/xfs/xfs_reflink.c         | 141 +++++++++++++++++++++----
 fs/xfs/xfs_reflink.h         |  24 +++++
 5 files changed, 330 insertions(+), 80 deletions(-)

-- 
2.34.1

