Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957633;
	b=HqgTCpqED3G61t9tyEVkWh3Rg2PFHwp9s8/oCrxSdw2wNB+NM+4nq+ScJ9DKC2l9LsKS
	 CqocLqaiGyt+jEXeEOPVF2PvjTWCSQqnRKw70OkdlAn9y8dd4DuNny7oyRIJFaf7tvskc
	 jqx6t28mfq0OoM1GUtapnKRdTu5NL8TCXFIue6Y5lM6Vp0zbAZVEYAtbCkqoLgtWKYKQH
	 VLwPYcAgToW6u4NVB/l8cQiBPHMHdkQUE7hQDFriBoiwKlWQVWKgt3pzKCmfP2ds5y9VF
	 IArqRscXS2vELdTJHUZbSP2sER7sU7Vcw7kMUx7p0z2u9el4+9VL/Yrc5EZZ3jbQ21Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957633;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m0CGe8L2J6ZkMfRDNMygpLyF8iwzlzzR8b4k7cFa5to=;
	b=l95H6RTSdu1V2P0Olmq+IEtkKYFU+lUt9lmSiusOu9DOg1WhnEWD9iu1E9Ens+26UWs8
	 dPvSPpKxRjav/FpJh3cPfNTX8mYFikp8lLIcqPL4qGCW74xERbUodqJYPn4shLNQBK2d0
	 5MAT2X4WVBsCyt7Pr/cjQfkfbV66x8GFEiMRFsf0WYuJGkYnqeKulAG++DqIyUR6UtFE5
	 xs5EVD2p5kJIEWZQbRM4+Fz96LYQzNCzNvF6Wc6zrXgqrf+5gFLh4yT0bT0197reVYRRN
	 w7S7PA2ssD3BSBcm9d7H6zszW/KmfDApFMat1UBxB1xlu+o04I+SdqQYciRc2Zu1BwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTmEogup;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8127606A334;
	Tue, 22 Dec 2026 16:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTmEogup
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957633;
	b=maGjQd0ZPnEPB+rN9eL+oNaUG+cMqbqnsZHns5aTIQ6Lq2u6RDiG+qboEB++H4xDw8O9
	 0mYldUETDCT9aMN4Dz/1OFLmRWgBzI6FJUn5YD3GfG/2TZKHuzhFk2uIdjYKJuGL0wN7z
	 AoNBT/C/D58wwOmaol8QGsBPRvT3xBkjyvwyR5KwKHXswXlMJYTDXf8jn9c8X3M8pk7VV
	 CKOH9ji9TH7eaTL67LYHIvGIC3ZTX7f+z42ggFvMOkZFoe9LVVkvwe26WQIvilQKemJvS
	 LZogvJofVGisLJTzSSQE/nwrJYil0Ks7Ivn3lBMKEhTFjt7tr797JdTCO8gIVVW4s4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957633;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m0CGe8L2J6ZkMfRDNMygpLyF8iwzlzzR8b4k7cFa5to=;
	b=UrjHJ14MFXiiRrRV94SxXf9SD8mAKr4MN2PzkOx+9d8NRoAwPiCH7hQVe3VTNNSoWNfV
	 aLjbjYC7SSYncBNIJ2J3flRXTPqKVs6P/Qa6mIEVdck0tXygWp5TGen5yK4ZawFVPxYAJ
	 +sMSD6xcbWTEXDxdm7wynhKzDFZ+q6x7CuME+zWvBJ0LYtzy8mONpl35p4UFzD07C0Vhn
	 T53cVowBUph9xSCvog65TXgWeNk1SMVi5guGqBf5c2wZxQvogUIyw/PnQgpKTE4ZR2qeI
	 GCjVzAHLWus5I2sLEHQrpw0ZY+w37NYIixXLL/FIVqeh0j3XzfdNmO331kqzrdcPckg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3401A1F000DE;
	Tue, 22 Dec 2026 16:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957633;
	bh=m0CGe8L2J6ZkMfRDNMygpLyF8iwzlzzR8b4k7cFa5to=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fTmEogupLDf8o2uA3KK3IuY/58MdrWYJmqaZogACtqz7Fom/sflILIqQX47lB64EQ
	 IZGt5a8ltueRT5oCz/XlIb411bZRzzynSFZID9I847UBB+ZBN8DQENH/uLYc/DVyN1
	 T0sp5O2cNphs2n6S2xKPwuaV6Y/e8on8fIrEUeGTrhAspR+6NLUU+H0wMFCKPDm6Vn
	 wbk1uailzxRy4Z4bOOkIGBRttwJFMPMJLlJ8Ggs4bNDoNk/KEHa5n1oKgSBNySprIS
	 71sOdYDt0IEZrZlXDmTYA09IXwOuCIhiIsBionM8V4hU3l4ANgZsjv/swECKMVT9dP
	 QXACJC/jDJNyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AFA2B56940;
	Tue, 22 Dec 2026 16:40:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:28 +0100
Subject: [PATCH v14 03/23] ntfs: do not take a run at LCN -1 on disk for a
 delalloc run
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-3-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4673;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=ZcJc33ayLquPQW2xdsFVyBf3TpNjt1BN8NfizMDLO0o=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5b9uei+vutiv8qTlfE/FpO8HEy5UTDQ1X/Co5sfnJ
 cJWHhynO0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjAR/2cM/yz+fQgq1doz0+r0
 la28qauPHVZaFqxdcKLg6PuXfbF6ZXkM/5Sr+jtyrC15lp/Oq87b+HhazCZWvuilBls0TXwOl09
 cxQ4A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_mapping_pairs_decompress() accepts a run whose LCN adds up to -1,
which old NTFS versions are said to use for a hole. It stores the -1
in the runlist. That was right while LCN_HOLE was -1, but now -1
is LCN_DELALLOC, a run with clusters reserved in vol->dirty_clusters.

No clusters were reserved for such a run. The next patches give back
the reservation of a delalloc run when it is truncated or its inode
is evicted. Reading a file with such a run would then be enough
to release clusters that other files have reserved.

Store LCN_HOLE, and make ntfs_mapping_pairs_build() write -1
for it on the old versions, which store an LCN for holes too. It wrote
-2 for the holes that the driver itself makes there, and
ntfs_mapping_pairs_decompress() refuses that value, so the file could
not be read any more.

Fixes: 40796051991d ("ntfs: update in-memory, on-disk structures and headers")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/runlist.c | 29 ++++++++++++++++++++---------
 fs/ntfs/runlist.h |  5 +++--
 2 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 2399f4b0853..485f7d6146c 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1005,8 +1005,12 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
 				goto err_out;
 			}
 
-			/* Enter the current lcn into the runlist element. */
-			rl[rlpos].lcn = lcn;
+			/*
+			 * Enter the current lcn into the runlist element.
+			 * On disk, -1 is a hole.  In memory it would be a
+			 * delalloc run with reserved clusters.
+			 */
+			rl[rlpos].lcn = lcn == -1 ? LCN_HOLE : lcn;
 		}
 		/* Get to the next runlist element, skipping zero-sized holes */
 		if (rl[rlpos].length)
@@ -1174,6 +1178,12 @@ struct runlist_element *ntfs_rl_find_vcn_nolock(struct runlist_element *rl, cons
 	return NULL;
 }
 
+/* On disk, NTFS 1.2- has LCN -1 for a hole.  In memory, -1 is a delalloc run. */
+static inline s64 ntfs_rl_disk_lcn(const struct runlist_element *rl)
+{
+	return max_t(s64, rl->lcn, -1);
+}
+
 /*
  * ntfs_get_nr_significant_bytes - get number of bytes needed to store a number
  * @n:		number for which to get the number of bytes for
@@ -1287,7 +1297,7 @@ int ntfs_get_size_for_mapping_pairs(const struct ntfs_volume *vol,
 		 * an lcn of -1 and not a delta_lcn of -1 (unless both are -1).
 		 */
 		if (likely(rl->lcn >= 0 || vol->major_ver < 3)) {
-			prev_lcn = rl->lcn;
+			prev_lcn = ntfs_rl_disk_lcn(rl);
 			if (likely(rl->lcn >= 0))
 				prev_lcn += delta;
 			/* Change in lcn. */
@@ -1324,9 +1334,9 @@ int ntfs_get_size_for_mapping_pairs(const struct ntfs_volume *vol,
 		 */
 		if (likely(rl->lcn >= 0 || vol->major_ver < 3)) {
 			/* Change in lcn. */
-			rls += ntfs_get_nr_significant_bytes(rl->lcn -
-					prev_lcn);
-			prev_lcn = rl->lcn;
+			rls += ntfs_get_nr_significant_bytes(
+					ntfs_rl_disk_lcn(rl) - prev_lcn);
+			prev_lcn = ntfs_rl_disk_lcn(rl);
 		}
 
 		if (rls > max_mp_size)
@@ -1500,7 +1510,7 @@ int ntfs_mapping_pairs_build(const struct ntfs_volume *vol, s8 *dst,
 		 * change.
 		 */
 		if (likely(rl->lcn >= 0 || vol->major_ver < 3)) {
-			prev_lcn = rl->lcn;
+			prev_lcn = ntfs_rl_disk_lcn(rl);
 			if (likely(rl->lcn >= 0))
 				prev_lcn += delta;
 			/* Write change in lcn. */
@@ -1551,10 +1561,11 @@ int ntfs_mapping_pairs_build(const struct ntfs_volume *vol, s8 *dst,
 		if (likely(rl->lcn >= 0 || vol->major_ver < 3)) {
 			/* Write change in lcn. */
 			lcn_len = ntfs_write_significant_bytes(dst + 1 +
-					len_len, dst_max, rl->lcn - prev_lcn);
+					len_len, dst_max,
+					ntfs_rl_disk_lcn(rl) - prev_lcn);
 			if (unlikely(lcn_len < 0))
 				goto size_err;
-			prev_lcn = rl->lcn;
+			prev_lcn = ntfs_rl_disk_lcn(rl);
 		} else {
 			if (rl->lcn == LCN_DELALLOC)
 				de_cnt += rl->length;
diff --git a/fs/ntfs/runlist.h b/fs/ntfs/runlist.h
index a61b73d736b..ee6e2a9f2f1 100644
--- a/fs/ntfs/runlist.h
+++ b/fs/ntfs/runlist.h
@@ -20,8 +20,9 @@
  *
  * The last vcn (in fact the last vcn + 1) is reached when length == 0.
  *
- * When lcn == -1 this means that the count vcns starting at vcn are not
- * physically allocated (i.e. this is a hole / data is sparse).
+ * When lcn == LCN_HOLE this means that the count vcns starting at vcn are not
+ * physically allocated (i.e. this is a hole / data is sparse).  LCN_DELALLOC
+ * is a hole with clusters reserved for it.
  *
  * In memory vcn to lcn mapping structure element.
  * @vcn: vcn = Starting virtual cluster number.

-- 
2.56.1


