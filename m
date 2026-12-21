Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841243;
	b=0JRS6Ko1TWCFSmfTH48rJKXt4lG/k5TB3X+aF9wtOp7GJ4VWxn7gSVvB15qW8/EpHSKa
	 9ZAVEyUgk4XyZcDw6BRiIbPceK2Ku7EkkIn8OJLAbSNrXuVCOC7PThj3El7ZJ0Dd8R47c
	 aBy6u0vrOoHs3PnEO1oRKB7k0sWL+G24ebNU1HFQ0qeqA0+Ah13hbeMDcS0X1wgDOeZTC
	 mDXpd6wtbYf7zkzT6QqNaPF1W2pfE82fp72V62K3NLBqpq5q9151+d9IkhQcbjb0mFZZ9
	 TdHG+mRxriLCQ5Bl8QQ9a4FtuT21Yu39npx3eKBj1WcZ/bppCoUrTmtbtyJKvVecHyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841243;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EbyXEDfbzO4rG4/H+VRCi270ZMqXqp0J3pFE1vnlFhQ=;
	b=3s6qFYnHV4d1RGMXL2T+4QuVXGtCC6xeAKLLzYH2b5mtK/tNC0IKVdL2wZKiONqb44Cq
	 Vdj350EkCWfbL7FGUJMi1xg15mTsI8E/7Ys6REG1gPbYPx1CG8/lpHVieHjRkXefMxnja
	 Zs6MTGZQ2xFGw4iitr0uHVmAQu4vVZq28HwpPd8E4Q84D6mOMoRPCFDYDdr36NPdC4elH
	 m3PVVI1683xVWm9FyHSkFqZZnZUhOrinYFxR6kDQWK+VtpoO66l3/AOKqOs2lO0/3CIDK
	 t0ihv9A2pbEH1o+s1rnXaK9b28kREFmCjgLvrEXiMMKO+R/EdXeDqcYN5c7IgKaA+/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKyHPxoO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BE1606BC02;
	Mon, 21 Dec 2026 08:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKyHPxoO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841243;
	b=yUjmwMywW5V1UKSv6sRTGpySOmwJJOFV9cxqGD+QmtlEQ/vCz4DZx0K4TJ90SBgwX2ck
	 o9m3mmc9Fup4RfL7OZOOziboyw6GUl/NIOar9BQWsTMHy2gFsKf5lBvh2V0ClStNnqGbA
	 ayh7KLesjt2cl0iV+NekzOkNjApjue36Z2acUf+Tet11AWqXCCv58t0fwOGOmNC/mlLOX
	 g+9iRb0lDBvhHZcRWU3jmQsqFYnM+tMs4ufpPgrF4LP/ZZeJxSlf9lZFbRP1rlU9Wfp1E
	 F8mGur2IYHqR2s/eE0pyuLJiVkFZQFt5wF8h6B7eVUzM5eUxistnpdXuKaIJTzOeuqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841243;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EbyXEDfbzO4rG4/H+VRCi270ZMqXqp0J3pFE1vnlFhQ=;
	b=Rv6phncioEv5BRMwjaXTRil2BXbYeppDaYYqUl3Y/1/1Hl5VqfTzhnVHkz+snMn+AB5G
	 PdPdNiUJD4duXiLXxwSas9DQ4p30E5QA2uUdX4Et0hLguiEYSK1aRp+Tw8KTb+BB4JgYV
	 jo8+Y7j1UF/bCrRahLDe83WhKCEQc3joj3H78SHThBodvcdOnWJD+OiRDuo3vnnCCumwW
	 OIusxOa5iKVcXznAKXc2MP/Z1uRFYWqfbcY2IFCExSk7lKTJyiMXGUN8suu/1DJgaMzD0
	 c/UV9UEzSGYSZFNI3+6h2M9R+8bUa0ORfNzg0ILSsJdH0wlo8zo3d9P/4YSR3VG7JLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 820D01F000D9;
	Mon, 21 Dec 2026 08:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841243;
	bh=EbyXEDfbzO4rG4/H+VRCi270ZMqXqp0J3pFE1vnlFhQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gKyHPxoO7lslkUuEa0oaigRrGHgah+SsKVlW5/cNso0MTUYnYqsxoh5WmwB5RYae7
	 1OlXCJ5ltowwF/kkx7CplRGTSEwXmjjDO29a4cJjPaukUjCKONgURC7R4JlLHxMU/L
	 494TyiPmw4feedzwHVp+dtQhuItolHuyjQn1YHVhc6VB7w4XjWYhhrSD+R77EGr1LF
	 MCLf8OdU0YPU13x1N9V6MNd27gqCQ3LnIOvJLaH7Msyla89Otkh+JX3BotJGLu4uUc
	 MhZ06C/f0Qj3nJ+MBz5SKBGXY0i7N021RThjOor/lZGbTtEZLQlhftNMNNvY8/RqmR
	 PbvmIJ7pzhBlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E531C560F3;
	Mon, 21 Dec 2026 08:20:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:45 +0100
Subject: [PATCH v12 19/21] ntfs: count the delalloc clusters of every
 attribute extent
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-19-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2384;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zT9aB1qTsow9i3IJsNzNOCDZsZ3a46xHf9uMyW1geqU=;
 b=kA0DAAoWcwdpo3piFP8ByyZiAGso4U2gocTFOyOue69p4XZLf5K3SiaMggcEAsL8b6hlVx2PS
 Ih1BAAWCgAdFiEEiP/YVExU9vKmXiqOcwdpo3piFP8FAmso4U0ACgkQcwdpo3piFP8d7AD/fT97
 bU2JuuX1YtL7zoRRDA/68pSjIMdm8pzULsJ+y9sBAN/7GOE66GpmdOk/j6J1K0MnsjxlY0qEtsQ
 pdfRsT7UJ
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When the runlist does not fit in one MFT record,
ntfs_mapping_pairs_build() returns -ENOSPC for every extent but
the last, without the number of delalloc clusters in them.
__ntfs_attr_update_mapping_pairs() then sets i_dealloc_clusters too low,
and st_blocks is too low until the clusters are written back. The next
patch also needs the right count, because it takes 0 to mean that
no delalloc cluster is left.

Return the count with -ENOSPC too, and start it again on a retry. Count
a run only once it is stored, because one that does not fit is stored
in the next extent.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c  |  3 ++-
 fs/ntfs/runlist.c | 12 ++++++------
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 10066880300..b8be89c43c8 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3973,9 +3973,10 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	bool first_updated = false;
 	struct super_block *sb;
 	struct runlist_element *start_rl;
-	unsigned int de_cluster_count = 0;
+	unsigned int de_cluster_count;
 
 retry:
+	de_cluster_count = 0;
 	if (!ni || !ni->runlist.rl)
 		return -EINVAL;
 
diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index c94a3696e82..9b998e7dca0 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1555,24 +1555,24 @@ int ntfs_mapping_pairs_build(const struct ntfs_volume *vol, s8 *dst,
 			if (unlikely(lcn_len < 0))
 				goto size_err;
 			prev_lcn = rl->lcn;
-		} else {
-			if (rl->lcn == LCN_DELALLOC)
-				de_cnt += rl->length;
+		} else
 			lcn_len = 0;
-		}
 		dst_next = dst + len_len + lcn_len + 1;
 		if (unlikely(dst_next > dst_max))
 			goto size_err;
+		if (rl->lcn == LCN_DELALLOC)
+			de_cnt += length;
 		/* Update header byte. */
 		*dst = lcn_len << 4 | len_len;
 		/* Position at next mapping pairs array element. */
 		dst = dst_next;
 	}
 	/* Success. */
-	if (de_cluster_count)
-		*de_cluster_count = de_cnt;
 	err = 0;
 size_err:
+	/* On -ENOSPC, count the runs that were stored. */
+	if (de_cluster_count)
+		*de_cluster_count = de_cnt;
 	/* Set stop vcn. */
 	if (stop_vcn)
 		*stop_vcn = rl->vcn;

-- 
2.56.1


