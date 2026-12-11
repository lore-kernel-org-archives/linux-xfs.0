Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026567;
	b=zUI7XFeegFM1Pzmc4TYT/yRXHop3sBwxG2H9vfGHJEcfUAWAKiDKMLTL8BgMp0JntWoN
	 3i2WOdeSO+31HtcrThS3FFw4qQH0v0kDvuHB6DS7OKIeU6/+MfnkbvDO4vsO9aaNYsCMk
	 FpsTFYrZs4qX519XHyeNtP2THQ6Kb4XvooV/bFiGUzQgWTFc2/593Z9fpJUix4GlwQtqK
	 nYZOoXrc2ycbi0Eei2qv1j9u/TVOcEtylcubxp5wYR6UscSUM6kJ7Dv7XtjPuVYsktARz
	 bu10mlpmcj4h8yzWtDXXGNPW/FKxaGtjvSqT1BUQ3iI3duQ+5b9JZxMwqFoGlEiyugg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026567;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h1XPHdxo/eOYZSUbE230JlDiKt+8F8C/IiE1oVrSDaM=;
	b=hQIBTvex+1jOHmg+XtYtzSjWQbRYz+PVvDpL+OMuWpgjysGLkB/F2n2l4al2Xtd0Ozh4
	 cEALdItLqEbvIS9XX7bMEOT0VtGPSyfSwIJ1h9ra08HgJefxrTqXaDnIsJqsEOKhfr7yr
	 T//x+STqulvaIA3MY3pz1RA/3ZdUuyhyOoUgwuE7KPDdouTamyLO7cjLVNNqhIrZPLbDl
	 gEZNq6Hnwq1h5JvyUbpLY5/XqpIGqEFHZig6++5zBtjD0f8ycm3FjdcmR81QQDMTELOQp
	 ScKJvtVXs00qN5dKAVQ/rFkmLjeLxj4b5VZK9vive+mj82EN2bYiGFNeNXrNGtg7ONg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mg1yfnQQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0E1606A693;
	Fri, 11 Dec 2026 22:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mg1yfnQQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797026567;
	b=WOPwYqRoZpT+NSrtYTY9R6eUq6ze0SWFpoxOFi3uDAJcSLhgzNcClN2Ir15uaKxsZ3MV
	 /+NCAYIbfDqQhWROLET+yP0FNrQhUmTvQ8PeikeZNKjRrrwiQmnkTKqq4Z4T9tUrPeXmQ
	 O7Drr3VR3usVD29pNeiBkvh7G0W01JK1+2vS3iyQgk0cehJO1iceYWeklkqTqJw6p/tS+
	 rN2drKCvXwiIEsKXq/qqKJW/PmhXJgKZFFZA5kYJucUQoOA6NpeuECmn7YaGMH5T+tdJ4
	 lRa5KFO3ml3vnF5XW30SVvvuTb/lu4Mkv5d04B/aTpad/ZjikyWgmP6tG8bWEViPtSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026567;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h1XPHdxo/eOYZSUbE230JlDiKt+8F8C/IiE1oVrSDaM=;
	b=rh6xrGpvUI8c7NMlyu4CvoPoOi0zRD9sseX97lye4n3EtWokDGDhB0PIcPkJ+CE3FY7Y
	 QY1rDNkM1apcakk250Qu9YmSVTw1nvkB3PGPWSEKb3d3o8ycTcV6nN76iUsp71+etPZwc
	 Y0it8R5nq36LzjLyuHYoRsAcpHaRuc63xQqrxENM1E5MrFkUaaCQBO8R+1x2Cd5xKDHF7
	 1og91tbnB1Cmg1dPEPttuQz/65BMJF5joufwmv9FdHbqJ8YLPLdZvsjrkZzHgf2djjb7r
	 DzgnXztRDLx535VWO3vBSKrQYMAs+Rr/il7/H0Wh2ycXCqJ5BzgxsNx6EHRmAy9Kxfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F8EC1F01566;
	Fri, 11 Dec 2026 22:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026567;
	bh=h1XPHdxo/eOYZSUbE230JlDiKt+8F8C/IiE1oVrSDaM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Mg1yfnQQbQfqQc2QpjusiXIvn8aCIJHRIsTdosy9LagHc7UJMEIxvZVWESYGHlvD5
	 0Qum/J/KKC4XS7YCXJbxyqO2iaw8emVxO+pmNlbhTcftMEnjrp0+DtxX9apf115jf2
	 /yC48QxfuHersLBYukNgHZrIIlz9OBIOo35jz8hsmo9IiTWPv6JsuLpXkV/nQ1piry
	 CLFGl56wKyJLMXIzhxGzFGFMzecLD2uPa+dzqKszWTRJAwxie0PaoSNTp3FKQhd4vU
	 0BnRwweDfyvWqoIaTF5iT/4jdH10H+Cg/hF8rjFBZ5zG6RuvzWISqvx/5aVOqPRLeR
	 kK5XIxpLDOISQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E33E552AFA;
	Fri, 11 Dec 2026 22:02:45 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:02:43 +0100
Subject: [PATCH v9 04/18] ntfs: do not consume delalloc reservations when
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v9-4-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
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
 bh=frkuiqBZ9YrNWuUzPQVEqJPMaaKhJlruuX675kIh0dI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZYkZGS92gF+qfLuR13f8mor+l5uNE+xObtbxD3jF/i
 tK+obigo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABMJa2b4Z+N4buZKxovPeMNW
 sjMKv+v/w3vg47QdX7s8ZYq+aOveFGH4w3WYo03m9qZZLg/Wb1h/WjRMeevfsL/l9vscNzO/W7Z
 4PgsA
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
index 035922a2484..775042c54fb 100644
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


