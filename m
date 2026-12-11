Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978097;
	b=3g/shj57Pxv3B3L83AR/ZOqHvngozbiZ9s+r+I5UOPrQs8B/a5xQz/2gRT5YaRkgJV5g
	 cd1VvVhsHE1HwphXHUO4DpZQMjyyyMdxaPa4ttjWFvt4srdg8Z4iJFdADytdwNzRKpvfN
	 +MSb6ps47Kn7is3Z7Hv3n8UBXgfzlCAbhzuZiURaBOmfFD4Ygry19xqZEc8ebDgL+Jj66
	 y4u38wfElbY2o96aCaHbAllXSm2Gbzc8G36cwKmkzbKVFV6cN0Gy97yqIQ83CYudzXnjg
	 VVT56ecKTIeiOs4CYjtnZhCUSVhyNiYLxdIrCbO2vVDqNf1ktUZ7OkP62Be+i4E3L8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978097;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=16UAyo3HSSBd8xdlaCP/tCneo6xu9iRb6fUt3h937tE=;
	b=Fnvuneey4SAbvhew0Wv/iv55wWZZpPvIraRjvzAnMrjrEdKctuPeBgIew0Rkgv89NVBI
	 QuAv59TPvkK5dDJqNWribJ6oLAXXmN+0tzhBgwOA8LM0ujBADuAWTB2EuOH764wnaeGyA
	 umlAAnA3f0+4EbGd3WRwcvTt7ydJ8lRi9/gPgjUgnkslUv+Gw5lWJQBatcfhQseYqPduF
	 yPCaTEtqD1sD2QbbCcbwXE6+6Z6yHWlUy+iyo3wu/nII3jR2FvPQG+tK0mLAG/3Dp5FwB
	 eia7RwbLvqnKM9rnAOkLUKnLmv9Q21RcRuJy7XTzA4yiTz66TG8/B/VnDKf2LHEy0jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7uidj+L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8CB60A2630;
	Fri, 11 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7uidj+L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978097;
	b=DOuflV7azOGwTOVuaQQerddpTrFJmrEXHYCTHBxNdepU2jWqRzxywQeN9F702Tfe47lm
	 iyAc+sTVPSArpfUAmutpwRYyX/7FYPUyXHZqZOjJJ8zqXdUdDYZtMKE2jOp6kiincymUJ
	 1NFZlRy3zpy0STq3TNlaPEZebapzLt7/nhaFhHuTbBJRlaXuuuVH6YCzcvR2htmBe9EhP
	 CVwBCYE5i2msTuNUAFBHUrzGX7I0sOj7hHFrVTdRh/+gz6T09lSGLWZ9u1Sgr+cdSY9FZ
	 +aV1/XIvGSNNR3qPDxzLNoXJi2nWjvKAv5AaBIjMH+TOYxGRjCC+Y3FuMFnVEJomnOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978097;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=16UAyo3HSSBd8xdlaCP/tCneo6xu9iRb6fUt3h937tE=;
	b=JZlzXkzaF+rkQB7aUqwKF1FiWvNCV/LXdr9K26Sg2lDV7qxeMqgqOZHZ1UCLTZWAabfF
	 OIQ5yCZMUWzjf9oY+AZ8i0sK7ynbkMj/0SdCwUst3fdRx4uDfe7ljpH7px9XuSghd5QE0
	 5EYi8ScgWndde6/xkoLfx8eL2WI5VhpZYSiOo5dJFmpVd5MRbxpelsByDYSnEJJYBAy2q
	 T1d6z5b98bHopYJJZ14J45JY9bGMiJHpILaloTel/eSjXLutkSyewlLUr3rtWW3TFWXlB
	 aCG3GOw4j5k/YOAw25n4jLv1ctbuEspK5x1gA3QApv5Bl0OlAAzV3RC43+jvryFHRQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8255A1F00A11;
	Fri, 11 Dec 2026 08:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978097;
	bh=16UAyo3HSSBd8xdlaCP/tCneo6xu9iRb6fUt3h937tE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W7uidj+LuxaS0czgGyQIVKZKjKcBW57kcywUKbC/JZcQAVefdsPbq992jRV9u62K2
	 jdHS3s3i5t1AealIIkUjl8IZYRw4g18h9TgDKBe1/ZKt03TkKINylJ3/sZLPzDvHng
	 fyJfA1jO92whMuO+juTaSC4vyKgeus10Yb5uJ8boqzD3itg0wgrPc6fO8oqZ19xh4L
	 t0jrDTGjuG75Ec3GbqbcgJmD8fXWwRU6DPcq72czr50cQXkoKWbopPhXqeMgiiObJp
	 nmbvueiYceSdlyO0jj63vx0lkK0ARxtJ5m4DHQiOTuHXWURngwnDwVb5LuqnH8UyAE
	 focYNY3ZQjDcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AA4C526F6;
	Fri, 11 Dec 2026 08:34:56 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:34:53 +0100
Subject: [PATCH v8 04/18] ntfs: do not consume delalloc reservations when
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-4-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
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
 bh=/1drZAFbWx2B5RHnSpMn048Z+wXTRiAyWIIo3HI8afk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzpratWdPpvyhWcfyDbpU50poTgomTuiyvf7+8ReVvGd
 CIi94hmRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbSwsfwv1b/aeZS7czlrz71
 zqi+VHSx7Pg8iflLXiS9Lapdb5USd52RofnttMIpyu+nZnBPW7t6fkCd2q4pJ12/PL7p+KDqvHX
 oD04A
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
index 2f2120573e2..6f3e044c607 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5587,8 +5587,14 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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


