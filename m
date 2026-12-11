Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975454;
	b=ofwrKEqRr6Ke2oDf8FrWlQ+pT1V7ACEoeVAnMlGYjUi1qXAokeoVIHtw1jU+dnORk7RL
	 0H1sFu6k7Ejb9JtPPTObl3K+rPNwE98qxVS7Z8q9Ijh5JmHkpy5I5rdlot5HtmqPqCB5f
	 XX7FAUtWhyGpvRWhDofwWspSOFve1cZcHwdkqog/5MBSc68Pe5JWUKq4wENRi5GEoJVnm
	 db9mlExvcJoeqYk/qnNSVw3E9tavlZDh+9w+h08sjThCJndX60zGIZORMxhTlXpfbii3m
	 1rnl5YBNoSFj3ak/bNyV5NhTSs89CW33fEVpoKystqFQGeTGCFlUxaG2sYqq9sdrrXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975454;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=WwnVtQjutPbBsDAi5fyUBd33RAxt/3mT5rBWUGTS5+0=;
	b=ULNunRo2jXN+tVwEnwWjgLjjHMTQtUh4VtxxdljUIBzfOoyzgWHfuF5DSvZZqqvKlcdH
	 zY9piXK+8K4TR7CB7gYlzXfxmQpsT2b4GGiiSqR3MyJ47hgHO1/G6U4jw4Rfld8LrH/sq
	 W3RRno9HdM3UhAALFsYVLdWzVvgOim4rLROdTsm6gv55cVGXGmDNKMi1x1LkW7EW/VB6O
	 2Pewf4QuK+M5RF6yuTuP9MXB2G48i8yCSBs0lEzJh6lM8suAhxEQufRe9waElq3PBUyyb
	 wujGlQSj4Tv1tdbE/z/sGA/+wR7D+vkb/vW6Y9dlW1vuOLl/WcnjpQppd7F32ge7QxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fg+5zJ7w;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF399606A329;
	Fri, 11 Dec 2026 07:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF399606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fg+5zJ7w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=WwnVtQjutPbBsDAi5fyUBd33RAxt/3mT5rBWUGTS5+0=; b=Fg+5zJ7wsdu8ax6Q2UVnjrkLz5
	MyZuZrzkDYLriKEwMhg4bMD8PI+afnaM2P4R+aqV9isCuR0BbYOBXMOJ+ezRtT8tsmIjenal0Qa/I
	y10mDEYZjRFDI4Kz6Vx/yKq5ZDvuKxSYYQ+L/XRKm7trJ1QEuj+Vk5LFsgmHg1J+vdEeCjw9Yy27k
	qCarWzUu+P4OcCz8H5nAp4fjPMnLpvFD2gPDglHIk8wKHg+RoO3sXK/TfyVt2/EYddCK+D8ighDq3
	b1Lx0QOUuAff4o0ewNy13YJakW65/jXPqtUZ55Z5IMuOnlMPchhIJuDHfU8ctKY0x6u78HaAN0Jhs
	guNY9GPw==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvP3-0000000HZyd-07qj;
	Fri, 11 Dec 2026 07:50:53 +0000
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Fengnan Chang <changfengnan@bytedance.com>,
	Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Carlos Maiolino <cmaiolino@redhat.com>
Subject: [PATCH 1/2] iomap: don't call sb_init_dio_done_wq from the simple dio read path
Date: Fri, 11 Dec 2026 08:50:34 +0100
Message-ID: <20261211075044.4000714-2-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211075044.4000714-1-hch@lst.de>
References: <20261211075044.4000714-1-hch@lst.de>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Since commit bcb0d867a601 ("iomap: use bio_complete_in_task for
buffered simple dio read failures"), the simple read path doesn't
ever use the per-sb dio aio workqueue, so don't initialize it.

Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Fengnan Chang <changfengnan@bytedance.com>
Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>
---
 fs/iomap/direct-io.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index f00b0841fdd0..0d6ce1a30b2c 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -1001,13 +1001,6 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
 		goto out_dio_end;
 	}
 
-	if (unlikely(!iomi->inode->i_sb->s_dio_done_wq &&
-			!is_sync_kiocb(iocb))) {
-		ret = sb_init_dio_done_wq(iomi->inode->i_sb);
-		if (ret < 0)
-			goto out_dio_end;
-	}
-
 	trace_iomap_dio_rw_begin(iocb, iter, 0, 0);
 
 	bio = bio_alloc_bioset(iomi->iomap.bdev,
-- 
2.53.0

