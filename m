Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756532;
	b=wimqqm8GRB++99RVkustzB+KOXaRc+ByONmRiQaQE0QSVmZVO0wwz9u6PyF1VkCEgpw2
	 bRBFElaRzzuo1YwLZMfWbFZqpW2o3o5vxYnWIKUO+YJj4nSqgBVYgUjuomcnS/LLEjz96
	 JDfJcL0xJYFm8sqvMiT513d3JzzMpBGq4wtHeUUPpikZFk85xR7jngAaSVMfZjUlnG2oW
	 YS0EoKEUh5vA1S7/dRBN2s8Vyy7Ol8y8Pu78wYgyQz6iOwu5vCkMYDIfIMGd/x6aPnbCN
	 NbEHA33Rfn+wGsfvR8ubOhisf4n7yoideU1JrxNRtcs/Aa4uaCzz74Eou5KxRErPYyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7gbUUHvCs7TkfJmb3Moe7bhm4W5yHtR6vtW7FZ440eU=;
	b=rC53mhHui6LJGnoygcvhLvVAMVe3MCsPrTDvDBDJiXPabV/su4N/L0WPJfio2xHcaylq
	 AsQ/0C1U2IbRYNkp6GOOwEMFxMVTLfYUr3J2tzfAUdUtpO/BbetcMiT3h5OuFmB1KGFFK
	 c4DquG/X7WvbIgEeY/rZIHu65pL7aXldA7ekTm6JeOw1pNgDLzCOSdrranUENaNOQlzsP
	 frL+eVH1k092dCwZ901ez8SBZVafAFeb9Cju2STARt2IKCX3U6kC/c1HyWC/NAiPnziFK
	 I2CLqoh8XFgyPaCP9+yNzNnuMaqJs6NOnzWue0HEaWfvzGzi3SVUQJw5QxPDZxbtJyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCp8rnl8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E583260A261E;
	Tue,  8 Dec 2026 19:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCp8rnl8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796756531;
	b=Ps8MmphVUZk/5sd8zq7Svm4PBvqDgQkT1FZBXYibsZn0zEH9YmH6M7dQl9XpMDW9mreS
	 +0SkicrfOf0HuAOaHBHRdVqP2UX+YWaf4rSdvUZ7k7daErdQ+HmJJavjhrgW4rCQTbeS2
	 ev3K+LOB05Af3xjAngSg2yvriPJz2aC2k0p+4axvw/Ui80CXFTyJ+RMQZDks5gDpRPVfD
	 8chOiUXo/Eb9oxHjOEiOcab4+OgQ5FnRrLjL8b/5TJh5OMEdt8hcPg7mLRKoSDdWvsxMO
	 G0EC8Ob341BF/aF3rqPOSBeF7Ef9K1osex8UnWYLZPhIJmZvQfbuGN+OwTsi6EHiQvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796756531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7gbUUHvCs7TkfJmb3Moe7bhm4W5yHtR6vtW7FZ440eU=;
	b=GR58pY419vOk+2wdAFnpAOfvBOxSTz5nPThC1ptvtuM4kYBGZ2D/b03FTz0kYLDSK3h0
	 QuZOJCBfbWDCv4A9eArkNYMdyamFXi2H8WQLlA6lI7B7YExorh0v/8nJJX0YZRoBCxeXf
	 IwiLr19QKceX+jX4B+I4gnhoUbth8CRs34FXVMVBpN6GiDNmXkGcW4Ebx4YTYYhF0zcuW
	 VWJlvFhmqa7lW44VbZZChwuMQKOvnDNd/M9Qs8yt03iv6aWiY1xPoQrzIwlSYefh9TIqq
	 imKuOHMk4tcD7VIh75AIb5/+4MYaDp8RzU8RwOCFsXuZqhPREs+pnGGoL00j1bYTzNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B629D1F00A06;
	Tue,  8 Dec 2026 19:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756531;
	bh=7gbUUHvCs7TkfJmb3Moe7bhm4W5yHtR6vtW7FZ440eU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TCp8rnl87rSH7G73dfetMxy5R4dbVZDpf/PFbG75VJDvBaZ0Dn16kzCCahrVCmjZ0
	 kHuutjgI/OmShqb+nIK9SdAlCO6ulFAOliw6wjZAeDFHEEkYq0CoWjXB8Puv10aWNx
	 NlPkaZ5eIB19TI1GL4usoHA9FiaW8NRevwn9FbRnI2ubuw0D2aO9BQ6qw4BNOtZNN8
	 bzef2MjRRYze7Xke18RiqqPzZpw5VbDKkepHNaxRGwEDYdCg9dOI9nKo2VmYohDey5
	 d16By23+4SI3scGK3Jr6KAqZGW/qbVseq91ldBofOz0lKJXWFXMTnHU21XpzwVLMCo
	 007PxqwT78j8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7446B514CF;
	Tue,  8 Dec 2026 19:02:08 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 20:02:09 +0100
Subject: [PATCH v7 07/17] ntfs: do not shift the cluster number of a
 delalloc run on split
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v7-7-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3685;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=lVScH6hpLBQl0h49oKmvrgTCXMV2BIIrfScnKrPoMj0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyJEJ1tyVG2cUast9wPRAhcSP/wak92j+pdF1seoS8d0
 +a6eJp1lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCJZCYwML/0e3Tiz1Od9Q+9/
 8cS0Rt0/BpLTI5dptNif/1+39bXFXIZ/eqahHyJisuJ9kp3c0rKCMyoNvvgxFZybnuovWXempoE
 TAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_rl_punch_hole() and ntfs_rl_collapse_range() advance the lcn
of a run they split with "if (lcn > LCN_HOLE) lcn += n". LCN_DELALLOC
(-1) is greater than LCN_HOLE (-2), so splitting a delalloc run turns
its tail into a run of real clusters starting at n - 1.
ntfs_rl_insert_range() advances it unconditionally; its callers insert
holes, so only a hole split for a non-hole source and a split delalloc
run are affected. ntfs_rle_lcn_contiguous() has the same problem and can
merge a delalloc run with a following real run.

The punched-out part then goes to ntfs_cluster_free_from_rl(), which
frees clusters that belong to other files or to metadata, and the part
left in the runlist maps the file onto them. Delalloc runs normally
do not survive the writeback that fallocate() does first, but a buffered
write that fails after ->iomap_begin() leaves one without dirty folios
(fixed by the next patch); FALLOC_FL_PUNCH_HOLE or COLLAPSE_RANGE
through it then corrupts the volume (ntfsck: "Found 1 inconsistent
bitmap block(s)").

Only shift the lcn of runs that have real clusters.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/runlist.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 76ba6ab72b8..1e87db35ce6 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1770,7 +1770,7 @@ s64 ntfs_rl_get_compressed_size(struct ntfs_volume *vol, struct runlist_element
 static inline bool ntfs_rle_lcn_contiguous(struct runlist_element *left_rle,
 					   struct runlist_element *right_rle)
 {
-	if (left_rle->lcn > LCN_HOLE &&
+	if (left_rle->lcn >= 0 &&
 	    left_rle->lcn + left_rle->length == right_rle->lcn)
 		return true;
 	else if (left_rle->lcn == LCN_HOLE && right_rle->lcn == LCN_HOLE)
@@ -1832,7 +1832,8 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
 
 		i_rl[0].vcn = start_vcn;
 		i_rl[0].length -= dst_rl_split.length;
-		i_rl[0].lcn += dst_rl_split.length;
+		if (i_rl[0].lcn >= 0)
+			i_rl[0].lcn += dst_rl_split.length;
 	} else {
 		struct runlist_element *dst_rle, *src_rle;
 merge_src_rle:
@@ -1988,7 +1989,7 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
 
 		(*punch_rl)[0].vcn = start_vcn;
 		(*punch_rl)[0].length -= first_cnt;
-		if ((*punch_rl)[0].lcn > LCN_HOLE)
+		if ((*punch_rl)[0].lcn >= 0)
 			(*punch_rl)[0].lcn += first_cnt;
 	}
 
@@ -2008,7 +2009,7 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
 
 		new_rl[new_1st_cnt + 1].vcn = end_vcn + 1;
 		new_rl[new_1st_cnt + 1].length -= first_cnt;
-		if (new_rl[new_1st_cnt + 1].lcn > LCN_HOLE)
+		if (new_rl[new_1st_cnt + 1].lcn >= 0)
 			new_rl[new_1st_cnt + 1].lcn += first_cnt;
 
 		if (one_split_3)
@@ -2136,7 +2137,7 @@ struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, i
 
 		(*punch_rl)[0].vcn = start_vcn;
 		(*punch_rl)[0].length -= first_cnt;
-		if ((*punch_rl)[0].lcn > LCN_HOLE)
+		if ((*punch_rl)[0].lcn >= 0)
 			(*punch_rl)[0].lcn += first_cnt;
 	}
 
@@ -2150,7 +2151,7 @@ struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, i
 
 		new_rl[new_1st_cnt].vcn = end_vcn + 1;
 		new_rl[new_1st_cnt].length -= first_cnt;
-		if (new_rl[new_1st_cnt].lcn > LCN_HOLE)
+		if (new_rl[new_1st_cnt].lcn >= 0)
 			new_rl[new_1st_cnt].lcn += first_cnt;
 
 		if (one_split_3)

-- 
2.56.1


