Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917774;
	b=BqIG6uhL1IjMLjFo7dWuDcfuXDY+u7fDPe926th812hpiHhhxB084cusahx8prD0Hldt
	 ydMq3RXOFzbLjjp9qOTspNOpdyssNy4j4YZJTIQAirfuJXnyvsrYEf6VDeq3J9ELkSkwP
	 y/FmrYfkM2ZDMWkNooCrlfzvI0yNuBr2x/Hgjs2xXIIE+2wWX9fsMLPUKn9ak8H103pak
	 Z/cpImGg8NGwTI4/V3wk9fpBXo1Cg2PbsKSJSTdCH/n/AZwROte8vrIoSFHE9e3jmD8Nm
	 CX6Ni59MaJaHYBiacz5IhmSCvtpE1vVUTjs70kPMMKfZjEhLdUwsO1j7nR0Io43P3/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917774;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=yO+Fv0yFlKuiS9WtRUJontVmypUEZAMDNHbQ5Z/yvN4=;
	b=fJwCg5SaA9yzHKUT69eXyfoOY5tX8isInMpdJT5btYcBvkQHzikHjXZKJp7xJfiecY6J
	 8Qm1lYRaiA3RZWzL4qgY4dwgBKfDs6Km96HWc/cAMyEN8qUKhBBt7d5/aE/TAJHy3ZgXo
	 /LCuJPmRuelz59AkgWYUw5sZRkv/VjppVNWTDC7JKscpwGtnYtJAo7H5nVn7z9kJ36SGE
	 NdfmVrVaTEt+Us/elwzRTR6qPQURxDhgKXXaKCnu7POOtFfSVfAY7kYr22zwlBb1RqMh8
	 v/EQP63pNRnux/JdHX4C0pmkJX4NAlSiaxjMa2Q0pF8Ae8qBrr4DzBkXoCQRWmA+MYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wqbCPH52;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0021A606A327;
	Thu, 10 Dec 2026 15:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0021A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wqbCPH52
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=yO+Fv0yFlKuiS9WtRUJontVmypUEZAMDNHbQ5Z/yvN4=; b=wqbCPH52AuDDGhaIJSW/w/HCus
	9DkvjZX0p1Bc42nDO7BpkumlNPzQMTy3KNsCP1tcegN7gQ32S0koprwFA7bINJlS4ktcn8leUS/Bp
	UKig6pE2A6mdwTTDcReWVccuAXsw+yV4fkwfaPqQQkEzVu0Ne2AqXjJ0/qg+IriUfZ0UwAkAXvdAm
	tgmy44I5LNRuZ56nkTm8lhRMxUjtVp3spQchpa+ozGEKpjsB4VufFr6e3pzlHWZ8HsVtKIiz7Lr0V
	VpUjDoqi7mPTeeoTAtPEFnk1+nsdoNMG3wVL/gFVKPxfuhqpoZIYRcLLJ0vrvPoNqOYD4iUblqxL0
	nFWF1n1Q==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgOj-0000000FpQC-0jJR;
	Thu, 10 Dec 2026 15:49:33 +0000
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Fengnan Chang <changfengnan@bytedance.com>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Carlos Maiolino <cmaiolino@redhat.com>
Subject: [PATCH 1/2] iomap: don't call sb_init_dio_done_wq from the simple dio read path
Date: Thu, 10 Dec 2026 16:49:18 +0100
Message-ID: <20261210154924.3831950-2-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210154924.3831950-1-hch@lst.de>
References: <20261210154924.3831950-1-hch@lst.de>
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
index 1326cb0af0d3..6a839ec95013 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -1004,13 +1004,6 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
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

