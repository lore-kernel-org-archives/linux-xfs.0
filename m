Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238144;
	b=jtWe93aDNy4kyHmU8keysosgM9OyXIQpWceGT/NGClyhk/EeTR5F0+vsvK0Bm73OXfVF
	 btXIaU+UNZJEymwR1rbAfTccFPfBCw7QBaFbZDjv/7ifJ+U0LTLMVpTSTkYoYoNotlMCU
	 PBAUOzQ2aSBiPkohyldrBRAwbPMa+V6b6BK8BEwSxMPqim5hKemiToc0WdhhipR4MbBg7
	 Rxb+SgZatp+e4fMuTfwjcWgHdJj11o3zPAGRG1xH1UBD9YOyutRhuIMPRpbWvE9GLr5F2
	 xaCDzQOP0vIgLckrQRNltBY1cSMLdDfZCvZLrn6NJFpqyaqK4q9uFYejQAUy7b8uPPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238144;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5hsbOFsd4rZmNZPUd09tNu2I6Zl9BbEvxtIEVrLLnwM=;
	b=pqT6DFdXhwayQmL1rkXlo4g8hCS2qBOuOTiYy2a6MbNt3pHECOjwpC1oICnMgn7Sqo5P
	 oCC9G6dqykzEwz17703QUSmDAl2Hz2pn5LBnHetbdddG1QF6snL7udFHmpDkoVHDMZvjb
	 XAEHO1sVwgEPee12yjKv32TadmFgeyRJbZCoOx1sw8hJrS02KgePnOoPxVxOvR/+X3Z2H
	 qmKmzhHjSEkbMQOko/J4QDC+0Iczql7Fs1EnK5oZ4h4ygWKKTIgk4a8mZQCBVHoqCz9nX
	 brRMwBswcapXuhwbb0E5YdZwUDhb2J02wB3gzpoECG3ObeSYQu99nizCeD3g2GIumUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b="j/LZnuEG";
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4547606A32C;
	Wed,  2 Dec 2026 19:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4547606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=j/LZnuEG
From: Stian Halseth <stian@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1796238141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5hsbOFsd4rZmNZPUd09tNu2I6Zl9BbEvxtIEVrLLnwM=;
	b=j/LZnuEGrdcIPpOtiHsG87CXB/4taGHLHpan7PoNUa1Tk8RHrzYk1iRA1pLzJKlgl6VpCu
	M5WAiNXK9cWq+c3ZBOVTEnbM67WTToXhWfIWjUhIiN7LlxVEDDLNqHuxs+xYTdQzemb6my
	o6lyp3/afIvriWArZ/C0UAZ/rya0s04=
To: cem@kernel.org
Cc: linux-xfs@vger.kernel.org,
	djwong@kernel.org,
	dgc@kernel.org,
	sparclinux@vger.kernel.org,
	Stian Halseth <stian@itx.no>,
	Jan Engelhardt <jengelh@inai.de>,
	Christoph Hellwig <hch@infradead.org>,
	stable@vger.kernel.org
Subject: [PATCH v4] xfs: mark union xfs_btree_key 4-byte aligned
Date: Wed,  2 Dec 2026 20:02:11 +0100
Message-ID: <20261202190211.1241960-1-stian@itx.no>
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

The high keys in a rmapbt node block are only 4-byte aligned, but
union xfs_btree_key is 8-byte aligned because of its 64-bit fields.

xchk_rmapbt_check_unwritten_in_keyflags() reads rm_offset through the
union. The compiler may use an 8-byte load, and on sparc64 each high
key takes an unaligned access trap:

  Kernel unaligned access at TPC[105a54d8] xchk_rmapbt_check_unwritten_in_keyflags+0xb8/0x160 [xfs]

Mark the union __packed __aligned(4). Every btree key in a block is at
least 4-byte aligned. The compiler now reads the 64-bit fields with two
4-byte loads. A plain __packed would force byte loads for every key.

Fixes: 38384569a2a8 ("xfs: detect unwritten bit set in rmapbt node block keys")
Reported-by: Jan Engelhardt <jengelh@inai.de>
Closes: https://github.com/sparclinux/issues/issues/115
Suggested-by: Christoph Hellwig <hch@infradead.org>
Cc: stable@vger.kernel.org # v6.4+
Signed-off-by: Stian Halseth <stian@itx.no>
---
Tested on sparc64 (T4-1, 7.3.7) with a 3-level rmapbt on a loop image.
200 rmapbt scrubs went from 23.7M alignment faults to none. Writing a
file with 20000 extents took the same time as before. With a plain
__packed it was 17% slower.

When this reaches xfsprogs through the libxfs sync, it will need an
__aligned() define, for example next to __packed in include/xfs.h.

v4: mark the union instead of changing scrub (Christoph).
v3: https://lore.kernel.org/all/20261111103047.604541-1-stian@itx.no/
v2: https://lore.kernel.org/all/20261110223927.558557-1-stian@itx.no/
v1: https://lore.kernel.org/all/20261109134853.1659991-1-stian@itx.no/

 fs/xfs/libxfs/xfs_btree.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/libxfs/xfs_btree.h b/fs/xfs/libxfs/xfs_btree.h
index c4337ab24..1fe1137a9 100644
--- a/fs/xfs/libxfs/xfs_btree.h
+++ b/fs/xfs/libxfs/xfs_btree.h
@@ -28,6 +28,11 @@ union xfs_btree_ptr {
  * The in-core btree key.  Overlapping btrees actually store two keys
  * per pointer, so we reserve enough memory to hold both.  The __*bigkey
  * items should never be accessed directly.
+ *
+ * Keys in a btree block may be only 4-byte aligned.  Without the
+ * attributes, the 64-bit fields make the union 8-byte aligned.  The
+ * compiler may then use 8-byte loads, which trap on strict-alignment
+ * architectures.  __aligned(4) needs __packed to lower the alignment.
  */
 union xfs_btree_key {
 	struct xfs_bmbt_key		bmbt;
@@ -37,7 +42,7 @@ union xfs_btree_key {
 	struct xfs_rmap_key		rmap;
 	struct xfs_rmap_key		__rmap_bigkey[2];
 	struct xfs_refcount_key		refc;
-};
+} __packed __aligned(4);
 
 union xfs_btree_rec {
 	struct xfs_bmbt_rec		bmbt;
-- 
2.56.1

