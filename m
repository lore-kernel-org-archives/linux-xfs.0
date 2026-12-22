Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937418;
	b=sq9tDiXxbUXpmYTCd7IJsa7qj2k4XLb7zh4nvGDf2OHYf7ekPEWUJb6KURG+TaMD8YZM
	 FzKJ6LzUHX+HRPhp2+6omhlV6P1CAfytGrccpiWSwFYEYdphNmPZ504vjvizWgiAWOgBd
	 zqmulPA0AbjuwD30N6VZVp0VmjxM6GPQNzDQfLWGolcMW7W2IKtv1nSrX7scra1eLSUxl
	 PtbxvEcgV7R05jJ0ViTep5+fRUX9jO4plExYzlFHYJL+SZHyxUZJ9zhnJBzXXwk4LvCn7
	 JwWXRLIVdEcQl/AcG12u4fLmb2maw7hhCvKKZIpQr4NjDOdcyc21iPkOCwPzDBixRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=mgwbzGdfehMzdce5B8e9EuTWXte3dhM/dvShOfQ6zoo=;
	b=1p2huooG/zUht3OTkJhmNVnQDOv3AhcJ4b+Zetrw9Sk+0LAF6tPpVmE34sNx8q7q9EhN
	 ncglJ5A3M61U69+gy8+RMKQ1KWUK/RoOCsWEJXbURKGIMGS0OD6usVVg28///pWdmjUO6
	 20UB8UEt2jgd8Vj/sUUhe9mOcvpviB0pA5eMe22ugyGe8yZ67i1zH0PqcGal678fC84Hl
	 ejI3D0vcubkD2ghehyR3/JPjfnO9QNOR+EwrM0Ln74vRSqMhDsc9RL1dw/G6ZdIbIO23G
	 X3ORjH9KfYrU3uvp2zT5A/CPWwsoshBau82cXmnVgaEm8MtApRkH+E1qGUlo7oGpqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=ZnGQYWEb;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139FB606A31A;
	Tue, 22 Dec 2026 11:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=ZnGQYWEb
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jtsgV67Sbz8XrrM;
	Tue, 22 Dec 2026 19:03:34 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797937414;
	bh=Qv+Dxs0St9X5AQtKGtGgg8N7dDVPQtUdSqROe0cIA/U=;
	h=Date:From:To:Cc:Subject;
	b=ZnGQYWEb5k5422xdrxp7/wkWEl9MqGcTzNCsUmDQOdZLznJM+1K6iRozhL9j3rD6F
	 Wpr/0Mkeakyzm1+CwjQHVLCdzpy24ZxO1F/UCdoQ0mPwKBh4Nw+5fgdzrZJMl5egIx
	 dNPhsUsGlmlKamMCrf57/3rDp6W95ueGOqC5oaBKIR5Oz0IsizTAOoO5xhggGO10I5
	 BYLxg4aPVU9iaS4vLRb6HU50Pu1HZ9Xa5NWlwY0FIZeQkVxY043QbX/44jLbz9FyLD
	 GAL9qtJ3piSKG3+2ingNSwlfDww7+32IOPqFb6q0XrYMKiSZxz7M+YqFP4P33Uk/Di
	 H/ph8gxgjgGxg==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BMB3Jvx036291;
	Tue, 22 Dec 2026 19:03:19 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 22 Dec 2026 19:03:22 +0800 (CST)
X-Zmail-TransId: 2afb6b2a58fa26c-289b5
X-Mailer: Zmail v1.0
Message-ID: <202612221903222716fzZislvUzQS61FY1b0Ze@zte.com.cn>
Date: Tue, 22 Dec 2026 19:03:22 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIHYyXSB4ZnM6IGNsYW1wIFhGU19JT0NfRlNDT1VOVFMgZnJlZWRhdGEgdG8gemVybw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BMB3Jvx036291
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Tue, 22 Dec 2026 19:03:34 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2A5906.000/4jtsgV67Sbz8XrrM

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

Factor the clamp into a shared helper used by both statfs() and the
FSCOUNTS ioctl, and clamp freedata to zero the same way statfs() does.
The 5.18-6.14 code uses percpu_counter_read_positive(&mp->m_fdblocks) -
xfs_fdblocks_unavailable(mp); backports to those series need the
equivalent clamp.

Fixes: 85bcfa26f9a3 ("xfs: don't report reserved bnobt space as available")
Cc: stable@vger.kernel.org # v5.18+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v2:
- Factor the free block clamp into a shared xfs_freecounter_available()
  helper and move the underflow comment from statfs() there.
- Wire up the reproducer as an xfstests test (sent separately).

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

 fs/xfs/xfs_ioctl.c |  4 ++--
 fs/xfs/xfs_mount.c | 18 ++++++++++++++++++
 fs/xfs/xfs_mount.h |  2 ++
 fs/xfs/xfs_super.c |  4 +---
 4 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36dadf95..ab73607b2425 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -1245,8 +1245,8 @@ xfs_ioc_fs_counts(
 	struct xfs_fsop_counts	out = {
 		.allocino = percpu_counter_read_positive(&mp->m_icount),
 		.freeino  = percpu_counter_read_positive(&mp->m_ifree),
-		.freedata = xfs_estimate_freecounter(mp, XC_FREE_BLOCKS) -
-				xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS),
+		.freedata = xfs_freecounter_available(mp, XC_FREE_BLOCKS,
+				xfs_estimate_freecounter(mp, XC_FREE_BLOCKS)),
 		.freertx  = xfs_estimate_freecounter(mp, XC_FREE_RTEXTENTS),
 	};
 
diff --git a/fs/xfs/xfs_mount.c b/fs/xfs/xfs_mount.c
index 60931cb00817..d52a9aa7396e 100644
--- a/fs/xfs/xfs_mount.c
+++ b/fs/xfs/xfs_mount.c
@@ -1431,6 +1431,24 @@ xfs_freecounter_unavailable(
 	return mp->m_alloc_set_aside + atomic64_read(&mp->m_allocbt_blks);
 }
 
+/*
+ * Return the amount of free space in a counter that is available to
+ * userspace, making sure the result does not underflow.  The caller passes
+ * either the exact or the estimated free counter value.
+ */
+int64_t
+xfs_freecounter_available(struct xfs_mount *mp, enum xfs_free_counter ctr,
+			  int64_t free)
+{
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
index cbcfb89c67a4..eca9b17c68c8 100644
--- a/fs/xfs/xfs_mount.h
+++ b/fs/xfs/xfs_mount.h
@@ -726,6 +726,8 @@ extern void	xfs_unmountfs(xfs_mount_t *);
 
 uint64_t xfs_freecounter_unavailable(struct xfs_mount *mp,
 		enum xfs_free_counter ctr);
+int64_t xfs_freecounter_available(struct xfs_mount *mp,
+				  enum xfs_free_counter ctr, int64_t free);
 
 /*
  * Sum up the freecount, but never return negative values.
diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index 1a509bb20778..f87b58ec5fba 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -915,9 +915,7 @@ xfs_statfs_data(
 	int64_t			fdblocks =
 		xfs_sum_freecounter(mp, XC_FREE_BLOCKS);
 
-	/* make sure st->f_bfree does not underflow */
-	st->f_bfree = max_t(int64_t, 0,
-		fdblocks - xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS));
+	st->f_bfree = xfs_freecounter_available(mp, XC_FREE_BLOCKS, fdblocks);
 
 	/*
 	 * sb_dblocks can change during growfs, but nothing cares about reporting

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0
