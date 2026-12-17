Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514507;
	b=mTtCNKSQJOe3Uds2w7Q3nFwpdIqg9m464yjcqfD7eI0Ss1QF4/3WBj0OYgShGvXg8Q8v
	 rcxug724OKMstb2Ovbex5rXxxwBKRvD2pYyXM307SW7vIOUhT9oR15cfwUZLKDQVMINfC
	 V21VqMJV6hdjDRS+uiHtqCWHVnWSTpcvVkE6ZOMf+jSO9sdSyJJQrePs3PxNkZpJ7Ot+u
	 cWkvETPLlYb9oyuoqzlSkTUnl8GMdb9qqd6LJiRt57wz+ZrNcbUVCgPEPTREdtL4k6ain
	 EN2lk5f2V92Cz7cyZEoDmmYDAu1pGq6PlmaURp5LjLgr48cJ5pPLyY9W/aJjzgumh/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=psUBrHvIm+JK9tD3SxBl4YYY8j4Fl/7nj4Lcc54v3E0=;
	b=vo0ucVLsegBUNwIzXx9eEIlHwuy6zapR+khuvFhX8QCcEMoJbtVP6NN2MCI1UzgTTNxi
	 6dyy/RXps1+FrGl3kz7oCt5DHzGW5Ai5j44pBce6Ej7RWMsuVUOCcsSn+3JSS9IkcJi2U
	 MP594eDNeWoI8HpBh21XQ68TEwGQbgOTwpnv/OYl5cbknZF9TvoZ6efRdQ19vgK30vsqv
	 Zj4e1jf9+CQcM2giLe6tbFzovWRap55YeeSEiOPpqy4jln4Oqahhcj8m9DzrUXZhsZ19g
	 13OCg3DOiQEodpnkk7xglZevsdqh94HcYtESgplcdV/JY1U1WE3Iqbn9xthNEgHj2xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BypgECU3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE483606A334;
	Thu, 17 Dec 2026 13:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BypgECU3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514507;
	b=TmGt8PFyvG9ENWvh/xMkP9Ei16hMTmRuEjHqzais8cnSCNKKsWKga+xlkjRxALbtWRj0
	 QWMGyou9GM96zOPu9jfU79c2jJz2SVlZ10pqwl7JvlVlC2JsgxmrGTfyve4LU3J8XryXp
	 0eUFpffowR4URmP7igUR2dD22nON0b+6Wpy7Ck6xmquSX0zFdGCA4lelIEY7jYo6twIQH
	 LGhrUUPtejKdXbOBZ/RslQ27qC/3lWiX+CtPADnbdX3qO9P0IOIRocqQuP9t6sAgwCAEU
	 F/20B4XwpjPCXhqSlBKrquIQMmgAc4aAIIwmsitssmTXM17eilp+Oqg2wT3mjWVMw3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=psUBrHvIm+JK9tD3SxBl4YYY8j4Fl/7nj4Lcc54v3E0=;
	b=ZC/R50V0wA0Dfnb3k8W5R4J9PEc00dcVYG48SZnDc4TXPZ6/TVBNjk21gaWus6yTATqt
	 Bl5GNdZ2I7Rg9/otIB6Wp5HPbsxu+Mo0lZgOicZDHzzqIJJLTtnIFFdi8mInf802BAA/m
	 9001OBgQwp6RkpfP0vHs/0eEoYNUilQFcttoaHQlP3Tw1fguvxSBhry92QkCL90VeVPuS
	 In9IB3A1Qd2FJd9d2ygSRk7oYr5e86KCjl1KDUHRAF3mwggO2CofM4Nj5zy036hc7I83W
	 l0NhlXRX8ZwedLam6xdLI7GCZb7cPyZenadyBbADTJigNVlErPA8emYTGwe9jw7bDdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0EC171F01564;
	Thu, 17 Dec 2026 13:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514507;
	bh=psUBrHvIm+JK9tD3SxBl4YYY8j4Fl/7nj4Lcc54v3E0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BypgECU36voF5dyxvFGu1yEGUXPAxHDEiR3E6JdCFTKW3iC2yGt6MMeljQXAqMyA8
	 IJpcmHN6hbHxOtpdz8vuV6SWuLOwvf58C+EI3tV+g4YBvXo28lhrqW77ht72YEgA7z
	 iLQG8YQBy+CSryTru1rzAojG2OBT6sNrjauB/FsOVs/5Fp2zfIDkg4gaFhUUc2//1W
	 xlz262lAi83iBQC8mPaGf0E7jr3ODowhgrmD/e/XSQ5Jjx1MSJTyFTquZI3oBcnJEq
	 +dER0NJB4AFlWtFUgjklIV1jeAZwkZeoc8ZvF0fQd56lP2tdZVLmnhDTz7yFGHkx5S
	 EiYLMr9rd7SKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E47854CD9;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Thu, 17 Dec 2026 08:34:58 -0500
Subject: [PATCH v6 4/4] iomap: don't stop zeroing for a fatal signal unless
 requested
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
Message-Id: <20261217-b4-ext4-eintr-v6-4-f54730d2cbb5@northecho.dev>
References: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
In-Reply-To: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>, Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514504; l=1400;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=/zGHP0lfsQZvo9Ko45H9a1zVcxL/9ZkHSwz/zbdudo4=;
 b=Tt6YToQgHuEa5AIQreYNgp+URND+dO1/nWVcIjVidSgeUWdjEPOI8m6pOC6U+ADS6UiJrdoWv
 42eYumANiByC/sga36oSeDj962fTLohZ06tjH9U8ag41fUC0MrXvvEx
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

iomap_write_begin() returns -EINTR when a fatal signal is pending.
Commit d1908f52557b ("fs: break out of iomap_file_buffered_write on
fatal signals") added this for large buffered writes, but it also
stops zeroing.

With buffered_iomap, an ext4 truncate-down zeroes the EOF block after
recording the new size, and the -EINTR is reported through
ext4_std_error(), which can remount the filesystem read-only.

Only stop when IOMAP_KILLABLE is set. Zeroing that doesn't pass it,
including all XFS zeroing, no longer stops for a fatal signal.

Found by LLM-driven ext4 concurrency testing.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Fixes: 68738d77ce86 ("ext4: implement partial block zero range path using iomap")
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/iomap/buffered-io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index c736777d7ce2..203d11f3ffb9 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1045,7 +1045,7 @@ static int iomap_write_begin(struct iomap_iter *iter,
 	*foliop = NULL;
 	*plen = 0;
 
-	if (fatal_signal_pending(current))
+	if ((iter->flags & IOMAP_KILLABLE) && fatal_signal_pending(current))
 		return -EINTR;
 
 	folio = __iomap_get_folio(iter, write_ops, len);

-- 
2.56.1


