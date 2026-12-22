Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899166;
	b=46PGmKbj5SSburNmENsExUISfPkX05SB62A14IIpytrGkpcLybBMGsbkR3PDD2zQE9B6
	 Q4lOPaSLwdbRAEjptLCcsBhWfTopvMYVxlbf9NWtLUn3XpNgdlbN7fc6fyMYwH0iDl3JT
	 e/son0S7rARVEW0bREypTClboK/pwZy1VddrnDWdGbm6Ok22aoO07wO5YiOMYM3GEAGDm
	 +487O/jSslgph3g/+g5f+B6KL/bb1zW5lBCWO8OPQ3zDN63GnZ60CZdNgL774L8yurzEe
	 /xXfrEFk4jWGqjTcpjGoJg1eKYYZV+XqYGLLrLMkpCx/fpPBJqZzV5JPcX+ru9WqzaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899166;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j2kH4Uoozk72ub7em8af2NKBwoh1xRxICrGmxbuJtsU=;
	b=X+SXBYPMz6ezhqwuuETAxJ5GslJyKWv9e9S7B3SY+389lYf7PD/coqQ82i/QFGFUmmZ5
	 Iho7GPstAg6JHLdUjb8XZnO0uNXbNr/Hp+QGE/l3WwR03OiK6L4UgrgUoQYN+YNZaHIUL
	 a2JCnUiTvceppcWX5K4dJ5I0yQ1T34YNQZ0asLdUH6pwPDf0H/ZZ6pom3D6iC+/tGKeaY
	 0gh+tzIVfjjkzMpgY8EfRPcNbBxTMT83Ka6TcYNh2uO4DfdsIsapU8I4DGZZuzaGi+UZ0
	 01LtmaPXpfgjQoSG9/HbGyCo7r1T1IkRQDwb3xygHdEpTkqrtzvZU57ycYKj7lzK85g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lism1+K0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9146B606A33D;
	Tue, 22 Dec 2026 00:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lism1+K0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899166;
	b=lbiC9tj+DOMG6eccip4poh0C5iy+WUq+qXx1gYpYcD+7/QR6dRLS0YMFm0eZ6tbRk1VJ
	 dyOej3zm6wqqfKZcrNaFNMoHMDrIX9bpmhOWjvKxSolN6gj+6pO4Dwck7yfdAqi0lZgKY
	 B+OLIJ6wzgndbav4OQarIvDC5iV8wDgnDtorqNMuJzNxmgMPTtezCS7ubAcZ0YmU8jBVT
	 GkTu+qp6Eon/FsomgtESDr1BWe8/D4IoK/ec+TyJc1EQ9YJUtj5ylNCdih8CXKzVd/dFr
	 8SEFXUDnrJ98pONev0UqW9h3Z3eGkEjP7tsPvOCGhAGw6ZUHP3pZuhFH6RNP53ab8Gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899166;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j2kH4Uoozk72ub7em8af2NKBwoh1xRxICrGmxbuJtsU=;
	b=l2PgLmL3yuiJoBLOFkbrUbkByGJgZAXLRiixxDqTcWV03SpsiZ44dQXh1C5v1TErbCJH
	 3oJ8oZJrHz6OIR/+XTJwnocDZMXQfm9KIqaDHfsztsRkN5IBc5UKRC2vNrWx348HsBYCl
	 ihRkHl7VD3xExR2p1iT44rV9oWni/AEyLolABe3pQpPbVpVQMSABDod5z9e1RacKVyTEx
	 t8CWQ7UHf/xzUGQBhSTY3ukumapiIWV3Boue3wZOlL3WO2V0l+ugYxz/y6ayn6wuJoA7x
	 H4hecwJIBgqyCDILu6wUQkcOfZGaat/0tBGTpBfHvM1Os2QD4DS66gB/Hwmbuyhb5iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D8781F00AFE;
	Tue, 22 Dec 2026 00:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899166;
	bh=j2kH4Uoozk72ub7em8af2NKBwoh1xRxICrGmxbuJtsU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lism1+K0hvxj7DL0VE0V/Wa5WK/gIGdxZ/iwGHxQYfrnDV9eppp5CGWVz6z2RyGXu
	 Qi+6ky33Mm2kTW6pgic9zGEQo/s9yChqF9dmUhAPsP7VuL6D83ROPxEGgRtHdhFioc
	 Do3DL4cE54chowk5K9ll0RVXFzZ9+9nGF4VCg9fD97M/K0uOarTeyFQwNKTmOt32qy
	 N2xkbOTHyO2pXk3mnxl3Ya132O9tHXZqT0o9AcKZeOb8N3/eKCl1j0b3tjs2x6cqR1
	 xbKudnwDFlwY4d4WfLBAk1LXccjfUuibDgChVJapFlhA2EWzePH07BnXYHS3VO9RfC
	 HYcF3c6U4zjhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BFF395659C;
	Tue, 22 Dec 2026 00:25:59 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:26:08 +0100
Subject: [PATCH v13 19/22] ntfs: count the delalloc clusters of every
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-19-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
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
 bh=vqc+TrKJTkjf2ToWqIi3xv1rUbm15RXZV29DYhykEug=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNwxN1Jt+5xfdHhFFs8UrjzaJBh+ZKubRKdWtxZp5e2
 b9OZvKxjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExkaxsjw6zLaUvfqD1i0Nzc
 vcDuwTpZ/j67iEtRhVNentK+dTrC5Csjw3PVNXF3b26esCFRvP7tI8cbOdPl/SVeXsm85/zMJFR
 YkRsA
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
index 2e41707373c..d71e60283a6 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3974,9 +3974,10 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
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


