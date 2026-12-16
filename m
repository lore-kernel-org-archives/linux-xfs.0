Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430537;
	b=vwJn6VkRP7u7dupjvGQRBbbfw5ey7k5Wa8SOIY/ntZB1lyLFwJeHP6day+kap9dQjM2r
	 EjrMrINwyDulhBV5mCGXW7QGuX3wORaC4QYoZygytKmgp7xCc+b6U7OSqkttIGzd5xA1j
	 j5HqFBSUnZHv+m7pBb6pQGGiLlynmQsDrBMwezYokTsDFtGhmtlVnfI1dSHYv3zQhT7Od
	 kLP7OmEpwvaaaKI5cbXKBsXLy3pgcCApuJgQFY7bi9yO0X/i60EXLthQ+Jt1Q5CYmSbdy
	 5ZS0aE+paz9vXjTgZYBbikiYso/w3WQd9XmvnweMKDsd/3y7abVwzmNkpwfF8JYq21Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430537;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:Sender:X-CM-SenderInfo;
	bh=2sIJYt2O0OVE18rEg8mk4YsGnQAZloCmfY0wrwBvMk4=;
	b=V0BMiLXJXAEalC+w3GmZJZBc+s7GX9CZtQAlcOlQr9zRHYiifGAh8cCyJs77siKflqf1
	 zuhSnBB9IXOaTuKrFWyK7iowuxTPvK6zORIdvScnXk5xFlB/9+gAroIfH+v53AiVZvkNT
	 1ymraUa8X+Zf2USHEV3IwuiBzk8IafQANPPTWC62m/ZB5zFMSF2l7QOnpiuV0hVhGkS0j
	 7GyiIP347K9HagtgWnrRDoGy+PqVVVQ6fNHc7luiG95bZTKEQIdaCQ4pRNQOoj8Kg1P2j
	 QUsBc/OKGNtsGrS0Nbdbo3+dYMKQFUCZXW9a5ksyTJHdSPIEQZZdtkpCG6t3Vbk9Y7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nvWWn7Db;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421F7606A32E;
	Wed, 16 Dec 2026 14:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421F7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nvWWn7Db
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=2s
	IJYt2O0OVE18rEg8mk4YsGnQAZloCmfY0wrwBvMk4=; b=nvWWn7DbS1HLSAAHL+
	csR9NazxfQhUJsS7Tq/YQTOrzYwLai8jjSYTCZxv/gB83ISZ61zTbHHtwMhzFSyJ
	QMeZAYhpw6z5bAlTcdPJPopv4b9QJvARzaDoJqoEzVEywrrFDIBQHi0yRcvhTRXC
	xUCIuMTbzLFFf81yxSLdi4ijo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDXthLenCJr28ObPA--.61875S2;
	Wed, 16 Dec 2026 22:14:54 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	Eric Sandeen <sandeen@redhat.com>,
	zhangshida2026@163.com
Subject: [PATCH v3 0/2] xfs: optimize getbmap shared-extent lookups
Date: Wed, 16 Dec 2026 22:14:52 +0800
Message-Id: <20261216141454.1903868-1-zhangshida@kylinos.cn>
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
X-CM-TRANSID:_____wDXthLenCJr28ObPA--.61875S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF48Xw1fXrWrAryfKF1fCrg_yoW5CF18pr
	s3Kr43Kr1DKas3CrZayw1Utr15Wan5Gr43ur93Kryaya43JF9rAr1SgFy5Z34UCr1vgrWj
	vr4vg3409a45AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UmNtsUUUUU=
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC5x-BzWsinN9a9gAA3S

GETBMAPX reports a file's extent map; on a reflinked file it must mark
which extents are shared, and it asks that question once per written
extent.  Every query currently pays a fresh refcount btree cursor and a
root-to-leaf descent, so a full-map walk over a reflinked file spends
most of its time in cursor setup and descents.

Patch 1 reuses the refcount btree cursor, the AGF buffer and one empty
transaction across the extents of a walk.  Patch 2 adds the incremental
advance on top of a shared walk core.

Measured with a kernel-isolated GETBMAPX loop (v7.4-rc6, Kunpeng 920 +
NVMe), mean of three interleaved A/B runs, srcversion verified per leg:

  patch 1 (hoist):
                        original    patch 1
    contiguous 10000    12860 us    4257 us  (3.0x)
    scattered 3000       3899 us    2285 us  (1.7x)

  series tip (hoist + advance):
                        original    series tip
    contiguous 10000    13031 us    2251 us  (5.8x)
    scattered 3000       3932 us    2349 us  (1.7x)

The split follows Eric Sandeen's review (the hoist is the clearly worth
it part); the walk core is shared with the one-shot caller as Brian
Foster suggested, and the hot iomap/CoW callers keep their original
three-argument trim interface.

The AGF hold was measured against a concurrent allocation-churn writer
in the same AG (single-AG fs, 4K create/write/unlink, 3000 ops x 3 runs),
writer p99 in us:

    no getbmap (control)   199-210
    batch 16               215-248
    batch 128              223-295
    batch 1024             217-226

p99 stays within the workload's own noise at every batch, including
1024; the multi-ms tail is present in the control as well, i.e. the hold
is below the churn workload's natural variability.

Validation (series tip):
- bmap -v output byte-identical to base on contiguous and scattered
  layouts.
- Single- and two-extent walks at parity with base.
- unshare/re-reflink race, crash/recovery x3 and xfs_repair clean.
- reflink/clone/getbmap subset passes (only pre-existing xfs/588).
- Full xfstests -g auto on the final binary: 1166 tests, 29 failures =
  the exact base environmental set (reproduces on the unpatched base);
  no regression.

Shida Zhang (2):
  xfs: reuse the refcount cursor in getbmap
  xfs: step the getbmap refcount cursor forward

 fs/xfs/libxfs/xfs_refcount.c | 188 ++++++++++++++++++++++++-----------
 fs/xfs/libxfs/xfs_refcount.h |  19 ++++
 fs/xfs/xfs_bmap_util.c       |  31 +++++-
 fs/xfs/xfs_reflink.c         | 125 +++++++++++++++++++----
 fs/xfs/xfs_reflink.h         |  24 +++++
 5 files changed, 308 insertions(+), 79 deletions(-)

---
v3:
- Split into two patches (Sandeen): 0001 cursor hoist, 0002 advance.
- Shared walk core with a one-shot wrapper (Foster); no second
  implementation.
- Hot iomap/CoW callers keep the original three-argument trim interface.
- Keep v2's Sashiko fixes: bounded batch release; advance bound measured
  from the record end; unshared-to-shared reposition fix; empty
  transaction allocated before the inode lock.

v2: https://lore.kernel.org/linux-xfs/20261215140236.1182707-1-zhangshida@kylinos.cn/
v1: https://lore.kernel.org/linux-xfs/20261208084307.33860-1-zhangshida@kylinos.cn/

