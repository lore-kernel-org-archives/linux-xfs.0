Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957634;
	b=qGTmNWbUq1sZ+99fPkh+MPGpLkM1DgVmWqNkfTsSo1X1hCVN6YaZ35VE6mtHmUi2l2nY
	 goE69hvkI388bYUNaP+CYpctbSMmGOO3Z3FmIINgjC4r7DX8R42a6hWDqS0V/A/Wd+rm0
	 79zxrtAV3zYQZYw1GVUCZwEoXmiZ0kjGEz8q205YX3qnDPSbrJcwnEcbvqEN+GHB0hZys
	 kbckHI7xqtHjVi4cyAZD9txtyun3QWSEtR+IZbDAeGBJNBAYx3ug6yNRggwcbu62It9Wg
	 qY+TbH9OoQFFoK3oV1SqdTp79DC60+lNao8uPfHfs+Du/yl8HKZgxLmb8//iBAnwhiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957634;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	b=JMM62qkZL/dEsque2zuO35RFiMZA1muVlP6buH6zQ1z4RdYwFic+Wpo13ITQltDYZx+8
	 NHGcbpAGWzLGsMtW2ik5PtPO82rRCNvz70X7H7hsq/qwVXKfn1zuCKvexGUoqlgmim+TM
	 AFjSVEd+slYcsCiswFFrcYeo42/kDlwrWHEyu3Nes2v5wb6dAj5M5zXi5YslqGuNhqzGq
	 jzpGTBoo59FzoKTpHe5SJtJFwcNBzwe7JGqCri/tDuO97BwjcrdYCwruE8ZEYKWI2AD7s
	 fFBwwIJ1WjX07525UBUA1Lm6rSZHaRqOKhRBBlMSRrGigUJFmiNqq1MHtrHohGNl8QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZWIpnvy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6627606A692;
	Tue, 22 Dec 2026 16:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZWIpnvy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957633;
	b=fw8Kbk/mY+kiQx1Rdh/+WDypHSS6mOmru4TjZ1zBbKdrad7JgcSo5Xr1com7wm7dj/XA
	 dADzHSDyFs2rYbZ9R2tPWlPsCcStdwvYIQiOTgIz6m0LR4gNPmzp4PFQ8xPz9ZHvIr9Sk
	 xqrxMPhLO0VRCNpkW0Dvw3gFjII3RHPw6hntgWs6VyEnacNxzXDYjURMZYy4TKliCntpf
	 hIByHqQuktDH+zz6jJebLnYnFwdyHtXiGeu+GWfRGBYEypgCTgTw+yd3nH40IwYGrCo+Q
	 tivKcjtCJZ/m2cAWD5PSucGs/vT1vlHpezNBdIzXuhtXbaCqNqueI0HLoDwAe4fdt6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957633;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	b=XsQSX6EVhufKk2DaZeB9JxQ6gEEEYII5udZBY+FjUkCNjc9QR0OdpX02GNmkY/06tgml
	 yxmPat2Gedyd7DfjHUtzViceZ4wn40VnWEfX3I02EMEzOz0RDZpRPVbtFwL8ScLRGtiBt
	 fDg45mDUmwTa5UtTu+A5tLLGukpA1/C+pFWsKCE57yJJlCEH6nlYhRlU4JPgqpgyTb8cj
	 3FCMdVt3yalDF9r8sleSjX9D7r84D/qrvUEbcA+RiqI/Kv6u1Of92DbE7eJEw4eDNeRkm
	 VVjUR2kDbzOCuk/M+3Iq+JAZRnzIX0BXesFbKmLxdl/cMpyt/uXGrVeHEG2zpQPWSkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F22591F000DD;
	Tue, 22 Dec 2026 16:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957633;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cZWIpnvyhmrh6DSfA6r2kIj1kfgidy98YpEx94XmP1QBgxPcF6/Whmtspi4JDb04g
	 xqCPCr5JzsVbo3OaDQ7K0qmy2TJ5t7p4eVMFPuonZ8CT86kX4ieQviAU5sR3RKL4Pb
	 q6PHmQ5cLqGjX6nR3k+UqXlmIempKMJipDxnrQoFRo7QQ25rQkQakfE9fXQFqpZ2QN
	 JtI95ala05zhZZFAYKvjDMk4GsMYPyOputWsgbPPK4/5ZW8wW+DMKlbUAeOsHpb4oL
	 YaONUr3GD3q6VeyE7ec4S3yACmLtgbUc7wG+4spNgp2uG2unjbfvbUwILr1JBNdTsd
	 dqiukG0CCfubQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 297EE56948;
	Tue, 22 Dec 2026 16:40:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:30 +0100
Subject: [PATCH v14 05/23] ntfs: do not consume delalloc reservations when
 filling holes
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-5-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2205;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=sEQn3wD7l9pMCsGbZNqTch1PDpF8A9/GMefRhygiTbI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5b+5Ty3NXsDAev1Gt5o9z7uws9tibDc6HD51Pyefj
 0tfa4pMRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbyro6R4aE/A7uF+Zmsby1R
 Qq4+2vIBSmkaDr4h89dL/JoRnm1UwsiwszHOgH+OksyXyLeCD9gWeio/ubLzc9j8+JXifv+aD1S
 xAQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_attr_map_cluster() always calls ntfs_cluster_alloc() with
is_dealloc set, which makes the allocator skip the dirty_clusters check
and subtract the allocated clusters from vol->dirty_clusters. That
is right for writeback converting an LCN_DELALLOC run, whose clusters
were reserved by the buffered write, but ntfs_attr_map_cluster() also
fills plain holes for fallocate(), direct I/O and page_mkwrite(), which
never reserved anything. Those allocations release reservations that
belong to dirty data of other files, and can use clusters that
are promised to that data, so writeback of the delayed data can later
run out of space although every earlier check succeeded.

Reproducer: write 1 MiB to file A without syncing (statfs() free space
drops by 256 clusters), then fallocate() 1 MiB on file B: free space
does not drop at all.

Only treat the allocation as consuming a reservation when the run being
filled is a delalloc run. Filling a hole now fails with ENOSPC when
the remaining free clusters are all reserved for delayed data,
so a write fault into a hole of an mmap()ed file gets SIGBUS in that
case, as on other filesystems with delayed allocation.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 61614689d90..7897d20bb4a 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5620,8 +5620,14 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		}
 	}
 
+	/*
+	 * Only a delayed-allocation run holds a reservation in
+	 * vol->dirty_clusters for the allocator to consume.  Holes filled by
+	 * fallocate(), direct I/O or page_mkwrite() have none and must leave
+	 * the reservations of other writers alone.
+	 */
 	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZONE,
-			false, true, true);
+			false, true, lcn == LCN_DELALLOC);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;

-- 
2.56.1


