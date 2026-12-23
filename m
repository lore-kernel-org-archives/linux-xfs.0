Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006365;
	b=GDC+4MaDkTay90VdPq7EvOulrHcr25LOBnv2Ef0UNS2SyD3TJ6sUeW1YNf59QvBirwhO
	 BSGhfrb1U8n/8V9VTr4KxjpoMu9SH/5xgXZDot8vnA1kNtS8syz486nMDNVtE1wnYwors
	 T6PhXphKmEVYU6vGLHO7Ch9fD7lKbiCsHLynBZeavj5FWDtLCeDyCU4qMTR+MgF7SAkcy
	 qoyBodjtIHavRBGCsaEvH9qj5DZh1qF1TLbSOdPq8RJczsAORI47s4TxQRmk9vfxSes1O
	 P9IXCWKyl0+L526pYoZCLifJU5dM34Whj6FsJbeQPrrhl/ZSn/8g0p7twfCozjbiV9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=RQYMnBoDjKEIyWqB/SB1pD2mVnN3kP/Z3d/3Y2AUSsw=;
	b=Q20bM7CdeeTPRcYi3muV9qOB6vTu5v2+hpzaqjRAZ7YA/Fwung95Jy0ZREF2q+3qC48p
	 YHZxZZcRe96Q61ZzsK6e1oaq+VubMqMcr7CziebQDSKPZHBbw+dlY3fprbFg+loUtU/Gc
	 +DN/PGHcgKDB2CY97SxPzKzdNPvT/C2cma9Ni8LEbxmB1YnPJITXDgSn3dGx2TD+ImeOM
	 i7swSVvb0V34okNpG5FVX7bXwCWhJsVEJePbyYqsut6yQvrAx1C+cA8c0sZUVXMKZcpVd
	 zr2HHcPu2QT3eXeosmivBjthxlTYMqrChldP9F8EswTzZbztr3z2FVaqJLlkcYX2hWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=ZSKg7ZfQ;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC7E606A31A;
	Wed, 23 Dec 2026 06:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=ZSKg7ZfQ
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jvM9G22Vzz5B7Rc;
	Wed, 23 Dec 2026 14:12:34 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798006354;
	bh=TTGas8s5MnPAEDJkapOP+ReHMKg7CMJ1PFrtMi1tByg=;
	h=Date:From:To:Cc:Subject;
	b=ZSKg7ZfQJWUfSFBg8Ge0jelwjlf1GXzSN8TWG3BCpRy2vKmJ8ioHd5dGxuY/7j5dQ
	 MQFqUSXzBc1uZnZHIWZ/Ah3gpeV/n4U8mloAPIvg9jBVcbqJ/62XxpXPkDWT1EH9KI
	 wtrf9hqcg7cVk0TgMZSlPoVqCYYEutCI7gtjIYO/12YKVvhDaXl9dCAA8lhgoxF/1u
	 7G/gqt8F5kcPZtV23GEBJ8bYS+F7XnsZ+vAdcUY9cftzEkWIzTUN5jHYu/xfo24X+N
	 pn0jYoi5mrE4JlroJQOdqgSlTiWmW7OTBPw3AUe9x0S9oAOInrgm0V921KgwAwFWkr
	 032pIfHO+MM+Q==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BN6CUio093623;
	Wed, 23 Dec 2026 14:12:30 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 14:12:32 +0800 (CST)
X-Zmail-TransId: 2afb6b2b6650d39-14e9c
X-Mailer: Zmail v1.0
Message-ID: <20261223141232579IpZHx6B3Op-yLDoczk6k1@zte.com.cn>
Date: Wed, 23 Dec 2026 14:12:32 +0800 (CST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <cem@kernel.org>, <linux-xfs@vger.kernel.org>
Cc: <hch@infradead.org>, <linux-kernel@vger.kernel.org>,
        <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYzXSB4ZnM6IGNsYW1wIFhGU19JT0NfRlNDT1VOVFMgZnJlZWRhdGEgdG8gemVybw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BN6CUio093623
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 23 Dec 2026 14:12:34 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B6652.000/4jvM9G22Vzz5B7Rc

From: Shao Mingyin <shao.mingyin@zte.com.cn>

xfs_ioc_fs_counts() computes freedata as the estimated free block count
minus the number of blocks that are unavailable for allocation.
xfs_estimate_freecounter() returns a signed value, but
xfs_freecounter_unavailable() returns uint64_t, so the subtraction is
performed in unsigned arithmetic and wraps around when the free block
counter is below the unavailable count.  The ioctl then reports a
freedata close to 2^64 instead of zero.

A filesystem can get into that state when the administrator reserves the
free space: XFS_IOC_SET_RESBLKS sets a reservation larger than the
available free blocks, leaving the free block counter at the unavailable
count.  Freed blocks then refill the reserve instead of the free block
counter, and subsequent freespace btree growth increases the unavailable
count without decreasing the free block counter.

Commit 85bcfa26f9a3 ("xfs: don't report reserved bnobt space as
available") changed the FSCOUNTS ioctl to subtract the unavailable block
count as statfs() does, but only statfs() clamps the result.  Commit
f0b9e58eee23 ("xfs: fix f_bfree underflow in statfs()") later restored
that clamp in statfs() after a refactor.  The FSCOUNTS ioctl, whose
freedata value is used by xfs_io statfs, xfs_quota free and xfs_scrub's
fscounters, still reports the wrapped value.

Factor the free block counter read and the clamp into a shared helper
used by both statfs() and the FSCOUNTS ioctl.  Read the exact free block
count in the helper so both paths report the same value, and clamp
freedata to zero the same way statfs() does.  The 5.18-6.14 code uses
percpu_counter_read_positive(&mp->m_fdblocks) -
xfs_fdblocks_unavailable(mp); backports to those series need the
equivalent clamp.

Fixes: 85bcfa26f9a3 ("xfs: don't report reserved bnobt space as available")
Cc: stable@vger.kernel.org # v5.18+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v3:
- Move the free block counter read into the shared helper and use the
  exact sum for both statfs() and the FSCOUNTS ioctl.

Changes in v2:
- Factor the free block clamp into a shared xfs_freecounter_available()
  helper and move the underflow comment from statfs() there.
- Wire up the reproducer as an xfstests test (sent separately).

v2: https://lore.kernel.org/all/202612221903222716fzZislvUzQS61FY1b0Ze@zte.com.cn/
v1: https://lore.kernel.org/all/20261215202321957gMPzwzHLKudZhnVRvhNPh@zte.com.cn/

Tested on 7.4.0-rc5-next-20261204 (29beb21c21ad) with an x86_64 QEMU
guest and a 2 GiB XFS image.  The guest creates 3000 64 KiB files, fills
the rest of the filesystem with one large file until ENOSPC, reserves
100000000 blocks with XFS_IOC_SET_RESBLKS, deletes every other small
file, syncs, and calls XFS_IOC_FSCOUNTS.  The unpatched and patched
kernels are separate builds of the same commit and configuration and
differ only by this diff.

On the unpatched kernel the ioctl reports a wrapped freedata instead of
clamping it to zero as statfs() does; the patched kernel returns zero:

                            unpatched              patched
  freedata (blocks)         18446744073709551578   0
  f_blocks (blocks)         521728                 521728
  f_bfree (blocks)          0                      0

The trigger uses the root-only XFS_IOC_SET_RESBLKS ioctl; the underflow
magnitude depends on how many freespace btree blocks are allocated while
the reserve is pinned (38 here).

 fs/xfs/xfs_ioctl.c |  3 +--
 fs/xfs/xfs_mount.c | 18 ++++++++++++++++++
 fs/xfs/xfs_mount.h |  2 ++
 fs/xfs/xfs_super.c |  7 +------
 4 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36dadf95..ab8ac5d50058 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -1245,8 +1245,7 @@ xfs_ioc_fs_counts(
 	struct xfs_fsop_counts	out = {
 		.allocino = percpu_counter_read_positive(&mp->m_icount),
 		.freeino  = percpu_counter_read_positive(&mp->m_ifree),
-		.freedata = xfs_estimate_freecounter(mp, XC_FREE_BLOCKS) -
-				xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS),
+		.freedata = xfs_freecounter_available(mp, XC_FREE_BLOCKS),
 		.freertx  = xfs_estimate_freecounter(mp, XC_FREE_RTEXTENTS),
 	};
 
diff --git a/fs/xfs/xfs_mount.c b/fs/xfs/xfs_mount.c
index 60931cb00817..06f6f9ebe287 100644
--- a/fs/xfs/xfs_mount.c
+++ b/fs/xfs/xfs_mount.c
@@ -1431,6 +1431,24 @@ xfs_freecounter_unavailable(
 	return mp->m_alloc_set_aside + atomic64_read(&mp->m_allocbt_blks);
 }
 
+/*
+ * Return the exact amount of free space in a counter that is available to
+ * userspace, making sure the result does not underflow.
+ */
+int64_t
+xfs_freecounter_available(struct xfs_mount *mp, enum xfs_free_counter ctr)
+{
+	s64			free = xfs_sum_freecounter(mp, ctr);
+
+	/*
+	 * xfs_freecounter_unavailable() returns uint64_t, so the subtraction
+	 * is performed in unsigned arithmetic and wraps around when free is
+	 * below the unavailable count.  Clamp the result in the signed domain.
+	 */
+	return max_t(int64_t, 0,
+			free - xfs_freecounter_unavailable(mp, ctr));
+}
+
 void
 xfs_add_freecounter(
 	struct xfs_mount	*mp,
diff --git a/fs/xfs/xfs_mount.h b/fs/xfs/xfs_mount.h
index cbcfb89c67a4..aa80516d4f7d 100644
--- a/fs/xfs/xfs_mount.h
+++ b/fs/xfs/xfs_mount.h
@@ -726,6 +726,8 @@ extern void	xfs_unmountfs(xfs_mount_t *);
 
 uint64_t xfs_freecounter_unavailable(struct xfs_mount *mp,
 		enum xfs_free_counter ctr);
+int64_t xfs_freecounter_available(struct xfs_mount *mp,
+				  enum xfs_free_counter ctr);
 
 /*
  * Sum up the freecount, but never return negative values.
diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index 1a509bb20778..611e643ae799 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -912,12 +912,7 @@ xfs_statfs_data(
 	struct xfs_mount	*mp,
 	struct kstatfs		*st)
 {
-	int64_t			fdblocks =
-		xfs_sum_freecounter(mp, XC_FREE_BLOCKS);
-
-	/* make sure st->f_bfree does not underflow */
-	st->f_bfree = max_t(int64_t, 0,
-		fdblocks - xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS));
+	st->f_bfree = xfs_freecounter_available(mp, XC_FREE_BLOCKS);
 
 	/*
 	 * sb_dblocks can change during growfs, but nothing cares about reporting

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0
