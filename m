Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253093;
	b=tGfMLcfQEzY8IqOegmUR/I+UakvSYpFd64AyHXTA45LULSSPPN2WP6SIYlZIoXs1Nwio
	 xZoXSrJVzPc/qwCqedL7b3tAgWRnvukSu0BPLJvks5sVFHkqqx7kd80b1/tAGfMOQIFDq
	 BN+L5hbCSaicRCNDr7CPXwMUOWvWHXsnJ5pQxoOdakLE1PXAmxGfmmvtkCrm/KKySylJB
	 aZcSVDfcGo+O7fT2Qtd9SMpKNGsMw0a/bpjK0tq5vB+PiWtaycD7iJ0k7kXs7Xfo35oU+
	 lVjierFFPSD7l2VvougkTkzBNofIBkrFOrqXivq8f0hAqgOPX1Pdd2uW8P6NRsNlrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=S7J4X4MiYmbNVVknn58n+Bw3EPSM+IxB2WhBRRG21qs=;
	b=bd9D7svn9ZKp7e93n+jFnNRWVTLqZIsVlrezfFadqzS6mHydrP9Xxhsnpm8mTMRJNH8F
	 31zpuyD4FXzrM4aiUvrIOzAs3bQhD64rtvNRjXEpjO9KqrVXpmbu8m/3i5qsQY5FT5Ee+
	 +1sK72Y2U9n1BKIN2MDibkNMCsZX4rKRRAVHe3Ku3oj0eAmmHOCxsxDQ0TtY+/8SfnSvJ
	 oF8cCFqC/m/i1aIFzJzO9PH9xLAuHS9ne9M2W1iNcDyYKt9kpBsqy2ClTnxchi22tGyH6
	 09H4pE1Gul65MNwxz0HhfBPYhEIPAdMz4aC3mzSxV8Q2OeBemY3nbesaodRpUhwZK3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsUFOXgp;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED31606A32C
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 12:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsUFOXgp
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b877050391so1671039a91.0
        for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 04:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253092; x=1797857892; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S7J4X4MiYmbNVVknn58n+Bw3EPSM+IxB2WhBRRG21qs=;
        b=QsUFOXgpwwQgmkcBHvJt0o0ZgA2ggETBPx1v3qNcTTLwIkGsCVe3GzKDV5RMi3b9am
         bNBm7zsfWqVeJMdRJDr2OWpG5IWjVTLZRVBd94R/dW29AHbMye088mks7mZX8QNaah9g
         eJObScgPxp2754p80Ztfbx9Xkxej04PaR1Kte2mv49TPdrU0z+AqvyfXcQOghvD6oRvY
         ssZCJfya4PLwLUfPQglk0n/OfsW7zNMIsfWny0o/mwr/3D48sAfyQB1wIIVP2246lU9g
         2f2AgEp1yi1YdTB/HCcECPxxmjGqfAPYs4CEBG68bY+U5HTddogHJ2m/31Y/101OxjU4
         NLBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253092; x=1797857892;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S7J4X4MiYmbNVVknn58n+Bw3EPSM+IxB2WhBRRG21qs=;
        b=DzUhH2rxFsfr02OXSW0yr28JD/R5VB73zBH5AdlYMz/RDsZoLpsfMdhwq+FVJCrmQm
         2BGnubs11mYc2HcQavrlKavgrtAHQhWj5pdGn4GEMTuybbUJY1SWTa1VyLj9tB/Pf/aL
         1Xi0AMMJKbXOlXz9eHWtN5NZl/erPXp5KH0SLcsFbi7SyKFzsK9LB4EUMBM3GrJseH49
         bpe7CwCPgk0jn0tJXMmZydPrZleReuISsxOLPcy+LkRe+j5Nq2OkX7snmoZ1i9kGkOkM
         VyOAmaagre1j9Ewmr/krt2Wx0BkCiEPCbWd2OJgGN9uetKBm54y49ZuPNPStRL8BOxpS
         44ew==
X-Gm-Message-State: AB4q+uFvxByMT5O2zefIBCR6QgCBbiu+I3C6EPsK696yehTNEKiD8fXJ
	EFHnq9BfdAcBFcfThdb0F/EpiFflPV4NeuJc4nwMswD8wRjYuInSiNdRk3jRrhkoSXg=
X-Gm-Gg: AZFdTZfedQuZKBMHeNoq9eOLdzhuW92UeK5n7OCRlbVxVn4BrD8oCwI51zK+6GRutTL
	UWPXEkcgX31oJKfI38LStCCqEcUUKpH65jhCP4aYr1YrjSfXj/IlIcuc0zTIAkfpH8U96xCTcpF
	aGLq7gd76kk3NVkNsVexC058DHDf4zXpnLgsLEXt3J3792eojTP35mJhWrrJlmw+gweXvkIl7U9
	MnOeFG5EJ8yDYkUMpW0Xn9tOg6MbyU+KOZnhQy+oLJI9uAnMiR48Yz4Z7eX+IPfo06p2kRb3zt7
	JCnsRjIZ+GZHpueyvW4V1hTmncdM+CLiUTSvUyTp7EnfXqSE2Y8NkYoIWMKmpuegODOxfPg0XNX
	bVoFLdDOZ32UFnC4XTyuLl3/a2XL5vpqlVcgHxIl2rqp8NPgR2utubEpRwuhrwoMGcKVjqgCxZV
	fchVo16BEp//l4VMA+GAwipkdrdpbGk6A3SuaVwysoaiN0Xd2k1BXcNkzq30tIlVOWnd19//uhi
	is2U9tO3lH0COWMzXhTVHmtp4/6RCczlo/iMIrDKOYri3Y+etRMkKjeK4KZWyBMu7vJID96NlAW
	PScxVltWjqkfAWOaM6eP2WEVZs1z51XZJNEnRk0MbVwHwc4=
X-Received: by 2002:a17:90b:55c4:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b8dd7ac7bbmr4120619a91.32.1797253091763;
        Mon, 14 Dec 2026 04:58:11 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm13795390a91.11.2026.12.14.04.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:58:11 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, hch@infradead.org,
 cem@kernel.org, djwong@kernel.org, hemanth.selam@gmail.com,
 shinsj4653@gmail.com,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
 stable@vger.kernel.org
Subject: [PATCH v4 RESEND] xfs: fix slab-use-after-free in xrep_newbt_free()
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 14 Dec 2026 20:58:02 +0800
Message-ID: <179725308284.18692.16181336781417994929@gmail.com>

Hi,

A failed deferred operation can shut down the filesystem and free
deferred items referenced by autoreaps. During repair unwind,
xrep_newbt_free() can then call xfs_alloc_commit_autoreap() on a stale
pointer from the junkit cleanup path, causing a slab-use-after-free.

Transaction teardown cancels any remaining deferred items, so remove the
autoreap commit from the junkit cleanup path.

Fixes: 6bb9ea8ecd2c ("xfs: log EFIs for all btree blocks being used to stage a btree")
Suggested-by: Christoph Hellwig <hch@infradead.org>
Reported-by: syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e7f24354da9f7915bc54
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

---
v4:
- Resend the same fix with the missing context line restored; the
  previous v4 email contained a malformed hunk and did not apply.

 fs/xfs/scrub/newbt.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
index 584076b2a6eed..d7de07296edfa 100644
--- a/fs/xfs/scrub/newbt.c
+++ b/fs/xfs/scrub/newbt.c
@@ -514,12 +514,11 @@ xrep_newbt_free(
 
 junkit:
 	/*
 	 * If we still have reservations attached to @newbt, cleanup must have
-	 * failed and the filesystem is about to go down.  Clean up the incore
-	 * reservations and try to commit to freeing the space we used.
+	 * failed and the filesystem is about to go down.  Clean up the incore
+	 * reservations; transaction teardown cancels any remaining items.
 	 */
 	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
-		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
 		list_del(&resv->list);
 		xfs_perag_put(resv->pag);
 		kfree(resv);
-- 
2.43.0
