Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756529;
	b=ZjRSzR4QIb0BDodSfsqSulV92uO5wpUuo6+ygq4JbkM9tHvyr3OiMbSNYHRtuGbMyYGp
	 eJG+auf/07GvLvnL0W8CRRQnu9VMRD7ZHDQtOC2+16Bm1kS2CDru280LReQ4jPoj/vqkY
	 2A519LMBNY+RT7Mg+XYiZ2CPOOLS5UZNU0dEXAjR7MPnEUlFz9bpQZEi2m83UvrFrdv7H
	 6miDofup2rhvyVlff5h1NQDIopHU/gA9I6DA4jiLuhRDCtonK0NSkRdqkm+Jk9SxqkcM+
	 a78i4Z10L2dFDISM/Cpx5GKYJFFMZhiDKmXyo33wTExulD8Ocf1qJLEmywYKUp0mGXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756529;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H3WQqTjH1tH2vSVKBdseChltZf3mP+taVsrgBNpmNnI=;
	b=1iEYY2Fz8p2oggE8Hu//ZINHScVG7nPgWSWWqowoWNK8b895pJxvk55fL0AHVWUIungJ
	 gNAs8QKuDK+GrcXjlEVWw/9wxPmuHHkuzcDOrQCCY3LhvwOg/1rh9lJVJisv+xyIDbCC8
	 zrWqL+FWQeXlpyyZylRrQeLk7OIRARGDBDzKj/8C2aWgj958cqXG6ElvxRTtZHXbY4dN7
	 kwhCNlHFUvymTF2qI6l7u+0fJhjDH1UtZTyYvSrGr/NlwMxrn7LyAf0WswtE5dpgAtFHa
	 PTlxo6tIXkX0Z86B1fb02L4x9xZ0f/Y74ViBX1cKdogT+sfllFIbZkygKgP7bkyCFvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+MQ+Hms;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E1F606A687;
	Tue,  8 Dec 2026 19:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+MQ+Hms
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796756529;
	b=CrwGPOUALA+9JXyVCZmD7JZ+SvHU8eqsFQDIDyyMICwUlVSJPlzEK5g5f+8YxQ3zgGuc
	 LiRFfnO1ezmaQbONy9Bifoyiq1PkIwz+dTihwFhcxqgx+ffvq0sITHxjVfvYO4bgRYMy5
	 QpbZSsxIzDRIy6D+w2nDQB8W6yI1p6uQdRs0Q8xPN4A6YiNFUiTyy3qBCEn0fHoaqsIJX
	 JNXbf6J6P37hjh/lXCLsXfqz8FVse975uDOZnlzjeUr8IgBuaKLC6C+swbvV/ilWKMrFL
	 /NJmQ61vjBFHrSRdyNjgO37zv/ypCqV5X8cDrLDilVH6bH+ZDRgFsNJyTKdnAgJ7S2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796756529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H3WQqTjH1tH2vSVKBdseChltZf3mP+taVsrgBNpmNnI=;
	b=TCB0w+O0vBVTaUCyI0w+bF/G2ojNfoSjv8T9w4FVyIi2gm6kKJ2lAAAYaZ7q6hY7kAVD
	 trGT0T+R9Lx8ilpIj/dRkzkTA9oMbybpcNVVa7oLv8VdDliy/X4BsV4AZiMHwdMNNhbHk
	 06+cBY6CFlP1TMIRnV05asHJnMX5PT7Fs1MNcus3mK+b7kvdd89N4iUtEUe5U8MI8eTM2
	 h599l7BQoKSR8G8GVAWr06vKP9+SFBjMzCgz9DEd7nEyjiIOxV6TB6BlqQ3aaMSn4kYJv
	 XX6mf8NCx3Kdhbvw3aju54LLfcVgwhckUI2uEG/Yk+j5PD7Z9smkihaOjMW9ANdrb8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65DD51F00A07;
	Tue,  8 Dec 2026 19:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756529;
	bh=H3WQqTjH1tH2vSVKBdseChltZf3mP+taVsrgBNpmNnI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E+MQ+HmslBqxYVN4IluoI3ugLeCfIE5MXzgfeZjE8rFU4GgVYkbYamINhd0/brtk4
	 F3inOFdQ23cYsAnmrFgGK5zm+fJvcdLlTMpe1W8mJBJpSr6RLLVhiy5MSodg4s2QRF
	 c0G/DKELLWo+mmvf8RsSnr2K6BIrJnFWkItRBdRVYNvbmAY6JkDDpNs5/ExDvAV/Cf
	 dPn/uO/AbKjQEY5+/ix45VhSG6W0lVuWtTMd7dULMe9svutlI6FNQ0O+kQEi8evGz3
	 xBWKnRMD3s1Risk2hU2BwRa6bel38sRLKkjzSGnnT8gaoRuuUkEmRKqD+rJoKLQR4h
	 GRi/tzV6xEAGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E4FA9514C3;
	Tue,  8 Dec 2026 19:02:07 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 20:02:06 +0100
Subject: [PATCH v7 04/17] ntfs: do not consume delalloc reservations when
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v7-4-10746df5a0fa@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2205;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=LNO1rjAHWzzQJ2v2Asw7ksfdn2+Iio8mP/3UqV0X0TM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyJEB1GX5mnbGudFXnMPTY5+RruTH7HFu/AG7zC2EI+f
 +7V7Qs6SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCcJMvMTK0bp/++/rp/UYzOA/3
 Hph5yVL/eNzKJ4GXbvzNMakTv7LgACPD/aKMZ+Yz+qb1tV18FB/7ir9QYLu38Ks3BcdM7msmSDd
 zAwA=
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
index 3f19fd2ec76..31ee8114588 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5557,8 +5557,14 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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


