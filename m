Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297194;
	b=NgrIbNOZCtoyjrEdU5c0fjsoB+k9czNBqh80kj5WGi6EA3NbbqNbkdE6rVB05mjQ5emR
	 T8occdc72x1tDSbo3xTNHacqPj5BJ5p11/V1unRU6FF4R065vSaXM4FaHINrEcQ/dKJ+d
	 U+tHH/DKhiTbyEi9kOrZkOsnyQBbvYLTQPiBaCKEtslSAw8FFUsFIZsRZD00QWxiZVEaC
	 GOVdk25l1GUWDG6HvjdELkuMzLQhqaU5o7fx/ct8IxNg6EY1NHakHOpHExM6hyFDiIxwX
	 bKUno7aRlYl48tjfsxzmM+kfICGf0tFlxTR6wGFIs76r9FfZHGyzzf5dVECNgusAC5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297194;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h1XPHdxo/eOYZSUbE230JlDiKt+8F8C/IiE1oVrSDaM=;
	b=FuLWjzq/poUzgQ236KmJycQXVMAcvwKUwShTHpqKtKm/KFsXGj30jxjxuw8ugLCjnFms
	 cu2EehTZspJKzLC/k2158o+ibMRMX5YXOmM6IGEc1obXFkUe/cgUpHuRE3yvNqu/Wb4c0
	 dgiOj3vZPIp4b5IKkXKKRAXsqR78QNqfG0YLDJbbTgWhXf642ckHPr3aIzAXtxQQTH41H
	 eqoR5MVG3nZY5X4fJZotp+4X2UxIo1AW2gr8NmZ60+S3wDbOJvne7X2BvfnVIFWLBGn4Q
	 GYyIMqSv++Z2xaGPZACcu26ZWvD8EHGZ6EVInHiayPuiKBpd7f/lIXr0rB4Bhg6ThAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f9/ZW5/n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1223606A33E;
	Tue, 15 Dec 2026 01:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9/ZW5/n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297194;
	b=EjWj2lhQE2xh4ibFqcu6pvlDRwMPWW+VCpow2H22g58205ivyLCyL4S2IXtYtxWN3w+3
	 5ULhoCke6yWEIRmjtzdPNh9Pr+FkPwvGoTLLjShLKG4XdcXB+7bmAx3/saSw7oCKZYXL9
	 IXDuS9gVV8KQoGldJc+wQ2/to+aRaeALjEh1S90O05SB70mtiI/kUWfDshylTrlrYK9oT
	 A144iurypi3/fzuWTGHQjqnGWcGLMveGGGPdz3jWcK9YEBHqW7RtZtEd/SMs27jgg1sbv
	 amV1qKTC18mwwzYTX73+png0PoEcMyLPqs2xKtqUEYVtXuMRMeQe/M823MNK4bIkG1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297194;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h1XPHdxo/eOYZSUbE230JlDiKt+8F8C/IiE1oVrSDaM=;
	b=zNq990GPeq29JD/YvJpI+j2qpB9Tf/zX2M7SLr8vLzr3jp+zSgJOkXOqDNf7yVtwE7l4
	 zL2gZycDkvpp/1vFSLIrWKE57iTEdNOYaxx3Frl1KGloqy8mR1U4QcWzY9ZWNJ5Ds2QcW
	 B1Ydv56o23wghl9w6dhqxC7Nhdw8ZLeg1fEBvdZ50cXbEi2B9nwTnRNVbRvaMi9DWzqX0
	 X4lsdAFe2+2aPhUIo2somcaqTT+jQ9BloFtOqeRtZgwjufzSYune0XZlS9FKkh6UDUrLE
	 BqhNFqw6WTQkRe+gwFHDJC6Rjoo7FfM6cON1z6PhBDpgc5lM29PpbXNJ4qr8GHUZCQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44FDE1F01568;
	Tue, 15 Dec 2026 01:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297194;
	bh=h1XPHdxo/eOYZSUbE230JlDiKt+8F8C/IiE1oVrSDaM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f9/ZW5/n+5+mfMSmEmPXeUJWnWkQWBZteQYkZ+U7ytgp1gXs/FidXUWLBpO+RTlQk
	 uRGFzg1OwOWbk7q7EF9LpjmFhbbiSnlON4uLc8kNH9qFfoeh4/AkshStPXkUZiX5Ny
	 iLO64oSFmdNfbAFRXpJtu1Or/KFg3rUZ32fAgyZrQKYAX3l6xE+vETi76G87g7YXlv
	 hhe4xeZ4W15q3d/+MMbvW5HX36m4wE6DHe6cANft9AEvjIcq1GF9vSsOLNgJ/xUlEK
	 S7TQfjDcRkRFdD+gBzYeRXIJfX+FkuhRHqRlMEKky5I+zpVGSzGm+5c/MdlF776P4g
	 ozE+Cily+S/gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7D8353E9A;
	Tue, 15 Dec 2026 01:13:12 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:10 +0100
Subject: [PATCH v10 04/18] ntfs: do not consume delalloc reservations when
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
Message-Id: <20261215-b4-ntfs-delalloc-fixes-v10-4-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSoeh+Pb97SqhCxy/F9vGtxztzDny94DvLmWVVuvy
 OT+j7jcUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImclGX4Z7x1CtfGPbcn7s93
 /LRn5VPfl7PsA39I39s749+0KXdP5+1h+O+42H/R7dC3c8MkmppZV6bG9m5X17qd/vtL96y20/3
 m/5gB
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


