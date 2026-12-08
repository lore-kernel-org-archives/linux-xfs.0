Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692962;
	b=xjjH4DS2l2o3nKN5bM6Zx8pduuP3Fz1t2S4TRSEbhk/7BN7U0ibpyJR0dB1G5wDkIH4p
	 0aqDaeb7wLjTaRnAkY8SQoFlR6RmI2BPa3K3KmsKeI9QufMqEZ8qQ0VCnzYbnS8cQj2R7
	 V45CItf/op8zOlThSRMjjbN54SRQeuAHlKB+QVqOCvl7ew8cHO4ZTPjStu069DJRatHP5
	 W/O4HdpIIq1zsj9bA5KmGc+rIo6QivaEaJfpGYRpHtRRoTjKAXkKUngnKWFXVA6zPa+1P
	 4G3NjS5ohoot17T8e/gZtPoB6OumOlhrX1ioygpagQ4rCft86DNyO4+z1a1fZtMmBtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692962;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oeMSa0P7VVGhtY29RhpdQpfvjpJiO4wLtF+0LFaMuQs=;
	b=LGWnfKeh9JHnTBdoQtAzBpAKoczMhyZoM7DIsh9/wfKAqPNxrrB6H3zWZT6aC2DRkOjl
	 3T8/qcTmisSlrmm3KsA5kR9UyWL+u+1b6zi+aSbOtveQ3q+RhGe0dUgisBz92cgFK+LrN
	 QIswDqitjqjJVFaMGTtGAaSWMRg3002qjaOqshNdhfgvkIGqNE1GYVtX/O3Yf7BeficiP
	 v9Vv1vjF3lnDGwWHbGwGNARiFPMl8asiaY21t4AY474DakfVGPFAW29G5OwK3fV6thymQ
	 Y3vrGb63036jPVcFkCpk1av04G5amhPfe1j8wMp+22qn71XM4jCXPIfXomwQUeu4l9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6dRDKnQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0D7606A6AC;
	Tue,  8 Dec 2026 01:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6dRDKnQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692961;
	b=TTBtFTkghBZRuFwfzXmc+U8vkrgl6z2W3du++pLUQrUDJFhxetOQfY1HtOkifxtHzYrp
	 58+Lu+wch37Y+XR7CqnzVniXwFrOariYZA/1eWvcWPDxzp8ESEJ4hSbkM9hcUycQd6JJZ
	 q3Na05BB012Bu6WFbGJf7B2f6b0UPcxXEVfRenN1eigURbITWHdXoin5fIn9yrVfRRwLU
	 P3wi6HKwiPs48rk3k6ZuBNuK+71rhJ4IPK2HHbjP5hPbmDWeaPs+nm8ONhK82xduVoF3w
	 Gxg7aL/b5yG3IdQmFoDJlkaDw9gwZnSJKl9EJvXH5jO9HT4iXGptHq9Bb8bRm9DdY+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692961;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oeMSa0P7VVGhtY29RhpdQpfvjpJiO4wLtF+0LFaMuQs=;
	b=QVlnHPEYZ8BHB1N/gI7YBGUkGza8WDY7e5yGkZhf9aYJN+mr20FcTh2n4VzHOfT5PT8g
	 q2qiUaunWNoaAp71jijplevNBpTjrpyxHGotzTV4CpqESF+28sl9wy633AzH1WeMloM+Q
	 5e0k2f3FnbXcD+dFG9wUnBSKqsukaOmdbBa9qvfaBi9dpiHVkHCwxgUDqAIp+5s8syWRt
	 UtJvcpJK75Yru13Ls2I2h1eRQ3HGNq7f0F/zucxRxBgOZxDoMMuuea1ZV34hOcs8D/pJq
	 rhgX6qpBKYFzcDykfPrEWVE2cYxEYU2dVASirYHCljuc1TLMmZNrZFKUhwnPrwTXP9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 503C01F00A07;
	Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692961;
	bh=oeMSa0P7VVGhtY29RhpdQpfvjpJiO4wLtF+0LFaMuQs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V6dRDKnQ6dKTA9tKT4BeCWll1LnYVxWLSl0yoLo7COU0IUd5CIYQPMbQa3ZuAthjy
	 pchZRe9iNX9phMb64FU/8CDMFRNrmc8dZr8R2pFZw+h0LSF+AhGJxBtYlzcIkFC0LT
	 QL/EBGZCmzNqazZf4ZVnJDDWte7G4IMVeouH3dicQrkyTOmswAStK6hh0bdkDD6tKb
	 YsgMeO92SzwDyJFKK/mYM0PLItVXPGG0s6/sb9+ntT0Nw5pXZg4eK/94MPp6kdNSdY
	 BO9AkLRVLDbhu+V6sVAAgwezbyTtKq+Dyoq3hwI6lwzPWYjkNRVhMwTaWOaOqHwfkb
	 Fc+B3Kic+0hFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CFD015101C;
	Tue,  8 Dec 2026 01:22:39 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:38 +0100
Subject: [PATCH v6 04/16] ntfs: do not consume delalloc reservations when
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-4-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2208;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=2j3wPD4baRE78D5FksCspylxrlBlUwRFlh1ejMKEVv0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6NsJEe7+EVpGs7fEdz2xDj7f+e5wTfr7da+rt9fN2
 fvc6qNxRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACaidIHhv4/IgzjWm5YxL/f7
 VuefWVyYc4A9qK32YxTbNuGZiw83yDD80955RLhb/OSbl/tkXs+Z+KgmVYXX8HPnFjXRtd5q8ws
 CWQE=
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
and subtract the allocated clusters from vol->dirty_clusters.  That is
right for writeback converting an LCN_DELALLOC run, whose clusters were
reserved by the buffered write, but ntfs_attr_map_cluster() also fills
plain holes for fallocate(), direct I/O and page_mkwrite(), which never
reserved anything.  Those allocations release reservations that belong
to dirty data of other files, and can use clusters that are promised to
that data, so writeback of the delayed data can later run out of space
although every earlier check succeeded.

Reproducer: write 1 MiB to file A without syncing (statfs() free space
drops by 256 clusters), then fallocate() 1 MiB on file B: free space
does not drop at all.

Only treat the allocation as consuming a reservation when the run being
filled is a delalloc run.  Filling a hole now fails with ENOSPC when the
remaining free clusters are all reserved for delayed data, so a write
fault into a hole of an mmap()ed file gets SIGBUS in that case, as on
other filesystems with delayed allocation.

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


