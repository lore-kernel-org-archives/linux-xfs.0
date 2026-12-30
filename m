Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642007;
	b=NPcwact7MTQn/ZurcVHOzP1NJFa2tJArS2Q+3uB3IaeHCSeCkvNMs7/NsNFECGrNLXGt
	 YwIeY3yWfaMuK3eIVdwrpLaHZ3CvXfiPuglEF9PrGnlfpOJQ97G8BkVHGU/s7lBuGr7rE
	 jqWbEHq//ixbl3s2Cw9tBtGw3ny73kKpIfT0UH3/WrU5yCqUOCOvC97XLyr5n6w6umbkz
	 ZAVbmb9E+w4zk3xbvcrstj8+ssYf1olFv08sgXSg7aMrZSMPOpq/Auwy4Smr5xwVWL7Yl
	 0GFl3utdINvoL+/faBldtfmoeY//zf7v8xPWz0cmo/IxHG98BTuJNnIec1zvtt5v+Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642007;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nbPSuuVZUSx3SzDul6/bAQtUNOhgE2x8aryhgZvl8bI=;
	b=5lVmvB2906QG2E10+845aK3419U+pg9t0dtDSwgi7rjUuylmXlUITpuU7HVycnO/shrW
	 EdPep5AFZjDXGsrsWAd54KRy0tixM+nqNPogi4LKmfjiTAuymJ5azoDPMtFavhRkeqibE
	 iuVuwu9BGzPeCY3J7BEQcICcKW0t1kjfzKM9t1Z4vVzgHIQNgiyg16+yd+xxNa99rHqqj
	 9iWq/Tm1CQTAg5o59N2BU+oVFnURPcS8XGrWcwYOamXNJ01EP0fL/mZ7EfgwWkY+BCjRF
	 AQKlpqEgZDb+MLP6y+JNoZPHzfZo4/8bnT8nEa1Y9Dyk7eaBAND9mdyrcQMKVkBHtAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVB6O3l+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E82606A31F;
	Wed, 30 Dec 2026 14:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVB6O3l+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798642006;
	b=YE1UVOqpGHGosrBD48H5bqF5IP0nTH2lMaC4YGayEorUI/TQ7pL3f27SEh/jIiCXmsPP
	 flqPxCCoLH05+QVhOJHiTIdQ+VvN5Z8Ys5YE/+5e4zJ14I1VcEX7mzxUO/rz50vSdpS5P
	 YvvyXfkV5Ak47YjH4YlMJUChHcIhzalkEAG9g7IdEunWjCluyJH3eq/GaQzjDcPMorM27
	 fwxzrdblBYN2p82EWNX4M1mfdorrdK5XU+hJnd5BUZGOXTdTe/nT3SRZi2r3Dp16TJKNZ
	 LM2q/tRKihmQGhCJpGiRo4tNnxPFUl9kcpsJvqPlb7Hi0lSEYslK5baHh73NuBhYbcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798642006;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nbPSuuVZUSx3SzDul6/bAQtUNOhgE2x8aryhgZvl8bI=;
	b=XxOpD+er7uM7yu0gTBprB3zYYW3k5wJFnNJrEXskw1ovEVQZeckIZaCpWZ7IRxvjCyIj
	 W6aCxY1ipd/srUE5gXxYM5Hy5SeY7a+0gfckDqfd4YtJLUTuFPzwU639TrljJUduOlv+k
	 nkvIWZZbCJQY6IK1R40VooAu+WT4/4CbaRiWxdpt/zto3DpgFtbuk6rVjvemaqC5QklXr
	 OdPP3kgUJmXz+gqm1IWrDv+NGKPsGvMnuaMWVEH+mMCZRkRAu+PFx1D9r5GiEGxH/y1CJ
	 SFXXPfO5jGardm2bbY1Fjb4tgcKGl/wCQ4v/qvcSFw/eoBdv+BH4qspSMxOLQfdZ8LA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DED911F000D9;
	Wed, 30 Dec 2026 14:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642006;
	bh=nbPSuuVZUSx3SzDul6/bAQtUNOhgE2x8aryhgZvl8bI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dVB6O3l+ifVHSbdkrZfUydjli9HHnul6YcVBX0vnqFZWXda45BTRj/Bmeut3lkkBm
	 540XEZ5516d00p36HjKVEdW2xrRTnbAVG/fn0+K0ejL9GC9EVE+2n7tqSqPLyyXlm8
	 PJFC+tROrzc4iliAeN6deD8rpKi9QOi3ucO11bR1tATUCp+CYUDGybre/ueL5/B4N8
	 cNcE58j4XL9qDH3iVpXq/ZoEwVfI4y0OqtZXOc5VThTJIZ6XGYykYgXaiuMkxNdkDW
	 yL1Nxn4JwDm6uXAhE68Tealxi+SKMOTZiEGWI/n+jCEjQPDab/eyM5V5mAmFRlx7DJ
	 W+4Oy5MOdaVaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B98958B5D;
	Wed, 30 Dec 2026 14:46:45 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 16:46:45 +0200
Subject: [PATCH v2] xfs: fix 32-bit wraparound in the buffer log item
 bitmap bounds check
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-p-28-v2-1-7368ad61f313@akamai.com>
X-B4-Tracking: v=1; b=H4sIAFQZNWsC/zWNzQ6CMBAGX4Xs2Zp2tSKcfA/DoZRFVsNPWmw0h
 He3hXjZZJL5Zhfw5Jg8lNkCjgJ7HocIeMjAdmZ4kOAmMqDEi0K8iknEo1FjY/OT1LmBqE6OWv5
 smXu1s3/XT7Jz2iajYz+P7rv9CSp5/2SxJ4MSStDZoiwK29Za3szL9IaPduyhWtf1B6wvlmOrA
 AAA
X-Change-ID: 20261228-p-28-5252dc73057a
To: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, 
 Ibrahim Hashimov <security@auditcode.ai>, Brian Foster <bfoster@redhat.com>
Cc: linux-xfs@vger.kernel.org, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798642004; l=4049;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=TeHuOmpgs3p3dlTZoayUGLfJSMc6nifxKfuivFqzEFQ=;
 b=iYgwcD00jiMbpM3R/TpawX0XWFrqCWG3yvP0g3haIdLPnerqSJOVoOFvwqaJvVm0D5YpmUy7u
 xu2ER76+EglA4g/gCnYA27mIAQEJR++yIdyMc5nAspq5vup3lMpR1Du
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

xlog_recover_do_reg_buffer() rejects a logged dirty region that does
not fit in the recovered buffer, but computes the end of the region
as ((uint)bit << XFS_BLF_SHIFT) + (nbits << XFS_BLF_SHIFT) in 32 bits.
bit and nbits come from the on-disk bitmap, whose size is only
limited by the length of the first log region, and that region can
be grown far beyond the size of any valid bitmap with continued op
headers.

A bitmap of 2^20 words with only bit 0x1FFFFFF set makes the sum wrap
to 0, the check passes, and memcpy() writes the logged data to
b_addr + 0xFFFFFF80, about 4 GiB past the buffer, at mount time.

Do the bounds computation in 64 bits, and reject buffers that are to be
replayed with a bitmap larger than XFS_BLF_DATAMAP_SIZE words. No kernel
writes that for them.

Cancelled buffers are exempt, because their bitmap is never used. Before
commit e8db2aafcedb ("xfs: fix memory corruption during remote attr value
buffer invalidation") in v5.6, up to 32 words were logged for cancelled
remote attribute values on filesystems with blocks larger than 4k.
Compute the end of the bitmap without indexing blf_data_map[], so that
UBSAN does not warn about them.

Found with an AI-assisted code review. The fix and this message were
written with AI assistance.

Fixes: 813f8136a2ce ("xfs: bounds-check buffer log item's dirty bitmap")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Tested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM) with crafted
logs. The oversized bitmap from the description crashes the kernel
without the patch and is refused with it. A log with a cancelled 128 KiB
buffer and a bitmap of 32 words is recovered with v2, as without the
patch. v1 refused to mount it. Not run through fstests.
A reproducer is available to the maintainers on request.

Please take this instead of v1.

Changes in v2:
- allow larger bitmaps for cancelled buffers, which kernels before v5.6
  could write
- avoid the UBSAN warning for them
- Link to v1: https://patch.msgid.link/20261229-p-28-v1-1-e4c2099cfb50@akamai.com
---
 fs/xfs/xfs_buf_item.c         | 13 ++++++++++++-
 fs/xfs/xfs_buf_item_recover.c |  3 +--
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/xfs_buf_item.c b/fs/xfs/xfs_buf_item.c
index 1a4ef34af8d5..b0b4c44592a2 100644
--- a/fs/xfs/xfs_buf_item.c
+++ b/fs/xfs/xfs_buf_item.c
@@ -99,8 +99,19 @@ xfs_buf_log_check_iovec(
 	if (offsetof(struct xfs_buf_log_format, blf_data_map) > iovec->iov_len)
 		return false;
 
+	/*
+	 * A buffer that gets replayed never needs more than
+	 * XFS_BLF_DATAMAP_SIZE words.  Remote attr value buffers that were
+	 * cancelled by kernels before v5.6 can have more, but the bitmap of a
+	 * cancelled buffer is never used.
+	 */
+	if (!(blfp->blf_flags & XFS_BLF_CANCEL) &&
+	    blfp->blf_map_size > XFS_BLF_DATAMAP_SIZE)
+		return false;
+
 	item_end = (char *)iovec->iov_base + iovec->iov_len;
-	bmp_end = (char *)&blfp->blf_data_map[blfp->blf_map_size];
+	bmp_end = (char *)blfp->blf_data_map +
+			blfp->blf_map_size * sizeof(blfp->blf_data_map[0]);
 	return bmp_end <= item_end;
 }
 
diff --git a/fs/xfs/xfs_buf_item_recover.c b/fs/xfs/xfs_buf_item_recover.c
index 57929f115055..f4575062c319 100644
--- a/fs/xfs/xfs_buf_item_recover.c
+++ b/fs/xfs/xfs_buf_item_recover.c
@@ -498,8 +498,7 @@ xlog_recover_do_reg_buffer(
 		 * than copying past the end of it.
 		 */
 		if (XFS_IS_CORRUPT(mp, BBTOB(bp->b_length) <
-				((uint)bit << XFS_BLF_SHIFT) +
-				(nbits << XFS_BLF_SHIFT))) {
+				(((u64)bit + nbits) << XFS_BLF_SHIFT))) {
 			xfs_alert(mp,
 	"Bad buffer log item dirty bitmap (bit %d, nbits %d) for %d-byte buffer at daddr 0x%llx.",
 				bit, nbits, BBTOB(bp->b_length),

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-28-5252dc73057a

Best regards,
--  
Shahak Morag <smorag@akamai.com>


