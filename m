Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337409;
	b=oMtSp+VycLAlFplQ1pg3bo9jIMS2nBKWbJxQ93msJAF6mwhaC+LFx4igpZJ4meN4lb51
	 UQt2/DjXxVzk40Kw4auIrXDUKpLlW1CNN6yxwMbI4x8y35v+W/GLGEDOFRxmf4+1ohZmo
	 kbAn/agXYiyD9B45V1Z6+xScgQvXQDVpaPvp73t10ulXruy0vrLKirhOs83Vnn0apYewu
	 bOZg5k/UBh0cD0WU499EzYAzwcSmFMLsr5qLFMWKWfP22S7ZiXcHn1nfsXk/rnl+b+y1w
	 ifMZpMUyP9OBeJn35ALihLMkAv9uyYl65DwfHEfm2LQ4zT828jh2KObixZ9esIy57fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=QBzT8PzEry90B0VDWrI4PE9//ddHlL8jjIZPd8fry7s=;
	b=TAPnrb0aPaueRxM0NyKND/Fe1zRtlXFPcm3BPaoZZ7iVhnuDKyipIg2+yQy3gfR0uKo/
	 8yHQgmUxqDQ4WVMMTjhi7HFIFyWFDIG6c+AZ31XADMhpoABrcKJe2+c5zcmy6/yfwgkxK
	 OekgkCcbnp1zMN3JD3AcKyNnYyyhh7ejvd/WZb9RXGCbRx47RNYeBOL/ZKZryWmrU2dHr
	 jleLGuCol0IT6o0raAQDHKLQUwXepyl0MapkZ2NfD97xivXxEbUVlV119kbjSfFegc5rv
	 Gqfrh9IIPZvl0nK2m4WO6nFC1JqeYnJcdFO9wzDDLOZdCLaASO/GbUAmIHBcPQyzsvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=tAVDlxn8;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78171606A322;
	Tue, 15 Dec 2026 12:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78171606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=tAVDlxn8
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jpbmt0xQFz57DCd;
	Tue, 15 Dec 2026 20:23:26 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797337406;
	bh=nl/M9gDR87R9zMqA2cy1lmAIB68P4Z5wVlGK8hdLoZg=;
	h=Date:From:To:Cc:Subject;
	b=tAVDlxn8CjLnNracfPF0OLdbIXGjaVs6LSzVKXTQ5L3aIL98GInpBu+w5lgsNrDGD
	 lfcPqXZ+maqj/HOKyxkf1iFupyIvragB/YRJHny6S2JJfx0otDPanHmqyAh0cMj6UJ
	 GiUBBnf5t8/WzA4JWPJQaZ7mHpF9vuRFBEs9Ew11fSGXnj0pZfbvWMv6vwh6t9/UE6
	 hxptXY+iEXiov+Opfr7wer143Q6OtAoD+Be9r9+ZA/zDFjVCiUn9vrNnDp4NImeqsP
	 MIc1RajgTjvluo7nTyJ/9Wk0+Ye8kYAtpQ1C/cbjZQiIdB5WEpR/5H016kltwV0ECR
	 JnKu0uNSCs13A==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6BFCNIhK072666;
	Tue, 15 Dec 2026 20:23:18 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 15 Dec 2026 20:23:21 +0800 (CST)
X-Zmail-TransId: 2afc6b213139cd6-7b79c
X-Mailer: Zmail v1.0
Message-ID: <20261215202321957gMPzwzHLKudZhnVRvhNPh@zte.com.cn>
Date: Tue, 15 Dec 2026 20:23:21 +0800 (CST)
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
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSB4ZnM6IGNsYW1wIFhGU19JT0NfRlNDT1VOVFMgZnJlZWRhdGEgdG8gemVybw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BFCNIhK072666
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 15 Dec 2026 20:23:26 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B21313E.000/4jpbmt0xQFz57DCd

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

Clamp freedata to zero the same way statfs() does.  The 5.18-6.14 code
uses percpu_counter_read_positive(&mp->m_fdblocks) -
xfs_fdblocks_unavailable(mp); backports to those series need the
equivalent clamp.

Fixes: 85bcfa26f9a3 ("xfs: don't report reserved bnobt space as available")
Cc: stable@vger.kernel.org # v5.18+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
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

 fs/xfs/xfs_ioctl.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36dadf95..e5332572f623 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -1245,8 +1245,9 @@ xfs_ioc_fs_counts(
 	struct xfs_fsop_counts	out = {
 		.allocino = percpu_counter_read_positive(&mp->m_icount),
 		.freeino  = percpu_counter_read_positive(&mp->m_ifree),
-		.freedata = xfs_estimate_freecounter(mp, XC_FREE_BLOCKS) -
-				xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS),
+		.freedata = max_t(int64_t, 0,
+				xfs_estimate_freecounter(mp, XC_FREE_BLOCKS) -
+				xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS)),
 		.freertx  = xfs_estimate_freecounter(mp, XC_FREE_RTEXTENTS),
 	};
 

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0
