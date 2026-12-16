Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418196;
	b=akFOu5TvMkjNxN+sfohbaQ/+FirFOGSm9XZfzO4jv6OFQ7GR855z4U2MlEn3Otfq+kYI
	 h36KFFGjBPiY2BmIsnkFknMSzZoCRt4Uwup1Q6X7XPfbFeop0cRnX/asEHiZAj98pwXQ8
	 WHgCLBT2OyDKyKqy3X3uwW2lrcDVnRCi41pe6816ScSYE1sed/RxdUMEFuN8f7azWY6MA
	 V8CVYW49RiHi+N536AD/pfhqBAjZY/bSIcKQzbdMZZTkBU/+Pf+Hyg12FsnGcMb5SRyyf
	 c5X1BBlM4AziUKVLwUtm2v6FX84pDA8WCj2a8FGEwRIGAfm2Yp+lOg9naVNHvrMK3fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418196;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=p5+FwNvlhp8MT0/E0yZbvS2olH4dFenMHu2IHvJl9eI=;
	b=KEknQYzXR2rLOAjUwsRKXsm9cmAXZVdR3yiIVpMxrqTns3pNQeIH+cp7ODKtf0k8LB4b
	 ZJt4bkAUif7pUPGL5tYpK/33V3trLaa0jf3+iAaWo4fQboz2QLizur5i2PRk1Fjj9/cgU
	 ozRBQA1k6xCipxAvSy7naOMJwhXxzFyiYgmZLvM7QFIpiuE+h5cmbogz2fhL/PVVN+LQy
	 A4UkDnKPLIvk7VGwdjKG96MRHvg0eP31fbPdvIx6OwWUkRw+2IppbxrvDDm+0Bxar62To
	 if5rkGgT+oQ1qBQP0BCAZKmiGCoOwbS1szrZ97lrIVhGysVGNuSKcEDJ+Xd05pEY97Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C117606A31F;
	Wed, 16 Dec 2026 10:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C117606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jq9df5RCCz1rrtx;
	Wed, 16 Dec 2026 18:49:10 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id CBAEC4056D;
	Wed, 16 Dec 2026 18:49:51 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnUZjHbCJr3LYtBQ--.8987S5;
	Wed, 16 Dec 2026 18:49:51 +0800 (CST)
From: Zhang Yi <yi.zhang@huaweicloud.com>
To: linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	agruenba@redhat.com,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	hch@infradead.org,
	brauner@kernel.org,
	yi.zhang@huawei.com,
	yi.zhang@huaweicloud.com,
	yizhang089@gmail.com,
	chengzhihao1@huawei.com,
	yangerkun@huawei.com,
	yukuai@fnnas.com
Subject: [PATCH 1/3] iomap: materialize ifs when partially invalidating a dirty folio
Date: Wed, 16 Dec 2026 18:39:09 +0800
Message-ID: <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgBnUZjHbCJr3LYtBQ--.8987S5
X-Coremail-Antispam: 1UD129KBjvJXoW7tF1DJFy5Ar45Xry8KF13twb_yoW8Kr18pF
	Z8Kr4DGF4DXrnruw17uFyxXF10k398XFWUCFW3Ga13uFs0yrnFg3WDK3WjvFWxJrn5Ar1I
	vF4jvFW0qFy5AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmqb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx
	0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWU
	JVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxV
	A2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWw
	C2zVAF1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_
	JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIY
	CTnIWIevJa73UjIFyTuYvjTRLIDzUUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

From: Zhang Yi <yi.zhang@huawei.com>

A folio dirtied by a buffered write that covered the whole folio may
have no iomap_folio_state (ifs) attached. Partially invalidating such a
folio, for example when punching a hole, cannot clear the dirty bits of
the invalidated blocks because iomap_clear_range_dirty() has no
per-block state to update.

When the folio is written back afterwards, iomap_writeback_folio()
allocates an ifs and marks the whole folio dirty, so it submits
writeback for the blocks that the punch hole is about to free. If the
I/O completes after those blocks have been freed and reallocated, it
silently corrupts the data of another file. Most filesystems drain
writeback before punching a hole to avoid this race. ext4 originally
did not do so, but adopted the same approach as a temporary measure in
commit 3c612a5720942 ("ext4: drain writeback before removing extents on
the iomap path") when converting its I/O path to iomap.

Materialize the ifs in iomap_invalidate_folio() before clearing the
range, preparing for ext4 to drop the writeback drain in
ext4_punch_hole().

Co-developed-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
---
 fs/iomap/buffered-io.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b8600..883b2afda1247 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -830,8 +830,9 @@ EXPORT_SYMBOL_GPL(iomap_release_folio);
 
 void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
 {
-	trace_iomap_invalidate_folio(folio->mapping->host,
-					folio_pos(folio) + offset, len);
+	struct inode *inode = folio->mapping->host;
+
+	trace_iomap_invalidate_folio(inode, folio_pos(folio) + offset, len);
 
 	/*
 	 * If we're invalidating the entire folio, clear the dirty state
@@ -842,6 +843,8 @@ void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
 		folio_cancel_dirty(folio);
 		ifs_free(folio);
 	} else {
+		if (folio_test_dirty(folio))
+			ifs_alloc(inode, folio, 0);
 		iomap_clear_range_dirty(folio, offset, len);
 	}
 }
-- 
2.52.0

