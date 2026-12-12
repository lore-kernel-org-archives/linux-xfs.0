Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797083894;
	b=ZbykS2xWDew/WN9DXPp0aA/B53ioRO2VGGgtWGwb3rgNV0LV+kNvDc9w7mtlB/wsZ5dV
	 U6bsyKdu8ANHzeeCPoGMcwp9o120klcbBpgW4fyFDffKB9AsAw8XHa4cQ5xIZM4lFIwnG
	 1O7DwnazNHCaa7iXrKj/RU4EObU0QW4PcZO5g9kD4Ubq7AN8SFO0IyiEoeI8RXMPdGWhc
	 C4SEMwJ+Ch4JXnxDJtkUn8Cwzg0zgiBFNM1CvPrjroJbbFC6FH0yAYd6uSaqddSNeled4
	 Yc2AEnDN9CLBXpc1n/BI1OCSBbrER3gQF0Q5kSI54bKNvyzWrcjA1WWoyZzPHLPl4Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083894;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GGo8H6nAOhebNcsY+Ypepss9jFKdmlzEsdkGk7IoTWo=;
	b=QhW3eartGp6qLuE3BnYgWyh5/6d6PLjkEOlTJl04Spm5FJKN5QRs4Ev5/2Ofl/zstqRt
	 iulNGH1zPChLIkXetlVOhNzsrI5+h/cWGUUkLen1h+Ou8Pr6+l7HDnS/9TAGoUJOHa0YX
	 vNgAU80ONqO8vW6kL3+aRLIv0TOR73OTL61AKjtvqssT6SZlVOZc4wpsJoxCBLYefn30E
	 SAc5CMnkjGkKgcW0Jh3Wj8oy/1+lOgPxs9jgOi6YdzfudQH3AkE+LM99cUg0WC7N8bIBK
	 X+kkbvdJJpECPDlGgdWGJBXvJdj4oRD+aCsMzxpVEFX7mjlEjIAJWPaMpXBpV0326lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFaAdpCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8F0606A32F;
	Sat, 12 Dec 2026 13:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFaAdpCk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083894;
	b=tstroRS1yWW7USYAeDpCwkp+3Ll1g7s9KnMkSK/2SBhhTI+Uwjxa2FAW5xvLKl0rrDqs
	 hR2YaIHdgPIFTbIlFYD8z9dgrruQY6s3d0Q/cO3GWawzTmRgQE1+nSS5HkJHoJcwln6gB
	 e7iyt9LxzBuJBFOUNXi1xCoe/BVNP30NA4q2wIvh1rpTLTTMWoJTKWmFI2o7fI/fgLRzY
	 UWM0aT+pq0qxYjmHPc7FOog9sS8ZELEs3dLf3J/192bkIZRSCcoeRqgm0tY+ZnjU2uxzE
	 PWRKT5IpAnOwUWK/VAcEYkxsBW3DRl1F93kr+vEUsq1hIvubuor72+GCYI97V2Kc44w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083894;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GGo8H6nAOhebNcsY+Ypepss9jFKdmlzEsdkGk7IoTWo=;
	b=w2WbVz7jJox0kH0d2hSggyQaUaJJHUPxRJVe7WUzu3hfVTFvKmTwAwLfK2lZmKIUOeBl
	 Brm/jlmSIRQlHJshNixxdhLLZMjk9Ywui4BRRZH+eR5HHmZUSi9fyny28731Qz944glhA
	 Jsc8zksGm/D/gSW/XhEbzeEVbKLGkQCwjjh5CEdKZBBzfPm+D+jJPOTEaFBnH3lPg9o6o
	 pgkdRoVaXgSFgoufmImv82aPmR/UcxTmtLYMTXbP7nMsO9UE0QsW30h1CGgN5/YsH1pRQ
	 up+KhDo8xz48SPIzVfnS7korQida24e3ECGXFPxE3tXP7yCyomnp7mX35PVUGP6lW9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 670B71F01562;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083894;
	bh=GGo8H6nAOhebNcsY+Ypepss9jFKdmlzEsdkGk7IoTWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HFaAdpCkbRD6B4inK6GOxZgrKbq59sz63tdSF7pZ/jrGgWU78FJyKo5h76+RN68bc
	 5qbQJtoLoiYdGaLb7/FzI3NHh74xlP2ONxr7GMPoTm6vNhiw80QhGhyh1aVnWJy3xk
	 jWxtc+vUnkTofoNx6JmUlVESUT/uEua5j9wdGVW77QVEk+MZHABicuo2ofOsKG9caQ
	 LdoIel4kLXVgr4DdmBB9aj6qnavGdsg9rnabb759j6sTHHgBKjrld7+fjx5WG5zGet
	 VVbe63L/SCHSAFjhr0anm1cbM9EL6BPce+0hFUmtVE1hZEO26hIWl8JtuR62B8//My
	 GBmeWiQ4qm+KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E526452EE5;
	Sat, 12 Dec 2026 13:58:12 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sat, 12 Dec 2026 08:58:03 -0500
Subject: [PATCH RFC v4 1/3] iomap: add iomap_zero_range_killable()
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
Message-Id: <20261212-b4-ext4-eintr-v4-1-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
In-Reply-To: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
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
 Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083892; l=4148;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=HpxsiFQnLfUnj/JFlvqWVy5Ol/U4QP4yIYaBAZ8cQbM=;
 b=k3HbQPkcAnDO8M5Xhkf0U485LpjOelyCcGi7GlAiAkOIZKRK6n+bxMrqNWeWHjt2b+SWvvzKH
 YLHxnupsarlCcbm3ldl5cke4R40EJ7X0sthxQlW/N2DzAVDC7VY8slB
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

Add a variant of iomap_zero_range() whose zeroing stops with -EINTR
when a fatal signal is pending. It sets a new iter flag,
IOMAP_KILLABLE.

No change yet: iomap_write_begin() already stops zeroing for a fatal
signal.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 fs/iomap/buffered-io.c | 34 +++++++++++++++++++++++++++++-----
 fs/iomap/trace.h       |  3 ++-
 include/linux/iomap.h  |  4 ++++
 3 files changed, 35 insertions(+), 6 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e1c..9bf7eed9b2b8 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1767,17 +1767,17 @@ iomap_fill_dirty_folios(
 }
 EXPORT_SYMBOL_GPL(iomap_fill_dirty_folios);
 
-int
-iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
-		iomap_iter_next_fn next,
-		const struct iomap_write_ops *write_ops, void *private)
+static int
+__iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
+		iomap_iter_next_fn next, const struct iomap_write_ops *write_ops,
+		void *private, unsigned int flags)
 {
 	struct folio_batch fbatch;
 	struct iomap_iter iter = {
 		.inode		= inode,
 		.pos		= pos,
 		.len		= len,
-		.flags		= IOMAP_ZERO,
+		.flags		= IOMAP_ZERO | flags,
 		.private	= private,
 		.fbatch		= &fbatch,
 	};
@@ -1816,8 +1816,32 @@ iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 	}
 	return ret;
 }
+
+int
+iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
+		iomap_iter_next_fn next,
+		const struct iomap_write_ops *write_ops, void *private)
+{
+	return __iomap_zero_range(inode, pos, len, did_zero, next, write_ops,
+			private, 0);
+}
 EXPORT_SYMBOL_GPL(iomap_zero_range);
 
+/*
+ * Like iomap_zero_range(), but a fatal signal stops the zeroing with -EINTR.
+ * For callers that zero a range as large as the user makes it, such as up to
+ * an initialized size, and that can back out when the zeroing fails.
+ */
+int
+iomap_zero_range_killable(struct inode *inode, loff_t pos, loff_t len,
+		bool *did_zero, iomap_iter_next_fn next,
+		const struct iomap_write_ops *write_ops, void *private)
+{
+	return __iomap_zero_range(inode, pos, len, did_zero, next, write_ops,
+			private, IOMAP_KILLABLE);
+}
+EXPORT_SYMBOL_GPL(iomap_zero_range_killable);
+
 int
 iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 		iomap_iter_next_fn next,
diff --git a/fs/iomap/trace.h b/fs/iomap/trace.h
index d36a77b854aa..9b7f8a8255bb 100644
--- a/fs/iomap/trace.h
+++ b/fs/iomap/trace.h
@@ -104,7 +104,8 @@ DEFINE_RANGE_EVENT(iomap_zero_iter);
 	{ IOMAP_UNSHARE,	"UNSHARE" }, \
 	{ IOMAP_DAX,		"DAX" }, \
 	{ IOMAP_ATOMIC,		"ATOMIC" }, \
-	{ IOMAP_DONTCACHE,	"DONTCACHE" }
+	{ IOMAP_DONTCACHE,	"DONTCACHE" }, \
+	{ IOMAP_KILLABLE,	"KILLABLE" }
 
 #define IOMAP_F_FLAGS_STRINGS \
 	{ IOMAP_F_NEW,		"NEW" }, \
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 78a1b7603a4f..59b76b3a5481 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -212,6 +212,7 @@ struct iomap_write_ops {
 #endif /* CONFIG_FS_DAX */
 #define IOMAP_ATOMIC		(1 << 9) /* torn-write protection */
 #define IOMAP_DONTCACHE		(1 << 10)
+#define IOMAP_KILLABLE		(1 << 11) /* zeroing stops for a fatal signal */
 
 /*
  * Return the existing mapping at pos, or reserve space starting at pos for up
@@ -454,6 +455,9 @@ unsigned int iomap_fill_dirty_folios(struct iomap_iter *iter, loff_t *start,
 int iomap_zero_range(struct inode *inode, loff_t pos, loff_t len,
 		bool *did_zero, iomap_iter_next_fn next,
 		const struct iomap_write_ops *write_ops, void *private);
+int iomap_zero_range_killable(struct inode *inode, loff_t pos, loff_t len,
+		bool *did_zero, iomap_iter_next_fn next,
+		const struct iomap_write_ops *write_ops, void *private);
 int iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 		iomap_iter_next_fn next,
 		const struct iomap_write_ops *write_ops, void *private);

-- 
2.56.1


