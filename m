Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462418;
	b=KK25YrXNdWtiB0XIbL2+4DUnNaPltK/HwT5nLp2t64c20Iqj1TVLGkt+olpi5b+ygrtZ
	 yGAuue3X8VKFSFotov0AGYu9ecPTFAsd2nVw/BtfCfmhwVUejLr2t7m8K1wh3TxyIKl2J
	 g0qvhpKBvpC0b7wAHjdssDXXd0yAL36n83uGJdCi6Ghbsty9FHvHjcGtzuosqUGm7kQBp
	 pLn7zMVhYloGWVnwxVOIlaDMgFIWz/rt6GabU46JMiPFa53WsrgBYibqhidmDdX9AX+C5
	 0noM82ywWM+288b72xgCS0JTRVItEBSZbBWI6CDUcTxY8iredmiMsXKFu1yBVEM9K6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yRRZ4/yfCTH21/P2mmQ07bapRVRHV9jiMN2NWtvoeQ8=;
	b=aGaibyOuwJ0PbFlJZn5AFm7nwsxTnrhFTge9rku6u03NEuyKe1o7S/M0LVtzhrUhfhQt
	 Zy1xhi1HvAOnS5Lde7xkB924PKICc44zBKJztCUHZew6G8v6NmxMelprs4e6PUtKTXdvJ
	 3dT/qsvQdVqtOsFLDgir42YNtOScGUFfBhkbQnVCkY/B8mOj/Tp5GiT4t3jfZP4juJqBZ
	 ivJTlnYtA0cnosH04zF2uQzwbv04MIpRV/BOa8++dlO2PoKjphMM/H069WKl++i6EcoAL
	 7CEABQKARH2YXfHLLZ9k4m+jhVbEa4ZWgOiCiYT2qWcoQUUyaO3LSgdccGat2zKoWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r1HrD/Xi";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DE0606A31F
	for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 12:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1HrD/Xi
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f776e574d7so50085115ad.2
        for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 04:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462418; x=1799067218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRRZ4/yfCTH21/P2mmQ07bapRVRHV9jiMN2NWtvoeQ8=;
        b=r1HrD/Xi+v6+u1FRZ1egHHnln/wGRjPmcHCs2NjBLLEDCyf69mzvGY/nc18f7OyZZA
         w+I8hsZdchFCB6E13qUDJ+49hhGUGn5Qkb95SXnDwZrrTHzetU+S0gLOjyVFICWfwETw
         GvCDp2jkp3BLQy/TF4rSOfMAzxO4WxFM7gMiMpEnTyL1koa/1n3ChqwF+h6WsvSA3FOw
         7acxdB9PfNzt8Zc4jsgKoreaG0qnHv3O3hc1/fAahpZJfmSRDaTWbxN+2yfhqL3IE05z
         qzQSc3c9xXNtMpPy24FxdvU9JjI0CxTKAXXvwPLxirQL3Oi2ISJuQ4PLxW2LE8Ib3n2C
         XONg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462418; x=1799067218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRRZ4/yfCTH21/P2mmQ07bapRVRHV9jiMN2NWtvoeQ8=;
        b=v01JkIe34VzKMY0FEXhB58ffqCbXzO6rP6fEHPEucW0E2ARrM2+AxXv/+o8XHnmKm0
         zeFeJbw/HgOgASlpB9RqV00olN8WuPKya/egHWebNkuXFXagv6FSPiWZSrrWBXLgDjnK
         A1IbeGs/xQC08A2wJ8otzwHUkkZ7SWNpcYq3zI9QgHhIbW6YWyghNnN4Nd/seufQ6LOg
         s+ReDxWhIzwh59SpXst9V9AS7z2c5Z/o05t6g89VHCQvx3JHzaZpERzozPx13VAX9qA8
         vKBjnS5O13e2XzDDcjHRtnciMJTwvVfDKQyVXo28GJU/lsHuD/KxRbx8NxYkLPA1re+t
         SRXg==
X-Gm-Message-State: AB4q+uH4ZVctBgVAMpSBT0tE5vkRdg8LgusMMg2hC6GP8zP+bPrB6HH7
	K+TqSBmAzIXtsghIldKzuLRFVte9jN4C26Enn5kPqzwFvAXHPem0AqOl
X-Gm-Gg: AZFdTZcGCokmXNPbveJEUpfI/CPt4HAG8hdre/Gs3pE5UuVBGXbR6+16vi0v09Lo6ft
	Wa7Xy1qdhgcpSyyIGlLQ4Nfd24B7XYQz4E1JizwhIJLNSyfccI+hbbKBHxofxk1jnTGgG/4K6/Y
	Pu7bJ47M2GNIZc968HYF8Y7CCDoy1Od4YPj+wAMC6vY/TKvdjGAF/YjMPJX7nqziPqhC2ZX8thv
	JVXrl3t4pZKsbtaWuLiRqx6ViDcewPHzaepI/u9KCly45PtJ5SONEY341W8exI1rb5JBPSZyO1F
	WjXFWSbMNveA7n8L14oXNshC3I3oJ70YTYDngnrcZyqJyRPp4rxYIa7MnvntUcU5cGlHN+kiFVo
	b9yXMS2Sobr0R4A+LmD12G2Rxifg8k2tb6d7xncs42/hvp5nABfUo7Xz9ZGDVD/xzgP0qL6vkPW
	deHg1Zl7r5WwiXIFmD2UDhsiMGSn6SxkVKKuG4a7xclhDs3tGItTxjNMAVSxmso3GZi6B6dzMWj
	PgdErc3KtLtKU6GSW5Xi6qnqz3IeVs096E90Mg76ymV24p+QcakjZrXKJqbRu8SQsb+H382oa10
	Xxp7C3Ka9hdEDUeBxtQWRs82i6SXKoQYtFXc1lyysh0NBbRfQ4rOHOags70YbCe8Toq9x+slIxm
	y9q0vTZnWXmUplIydbPhVpgKb+/8iZKZcHA6YmaIyOZDi30KwH7w+gA==
X-Received: by 2002:a17:903:950:b0:2f7:2723:668d with SMTP id d9443c01a7336-2f7721290c0mr168690895ad.32.1798462417764;
        Mon, 28 Dec 2026 04:53:37 -0800 (PST)
Received: from yafangs-Air ([240e:46d:2200:6d39:dd1f:d1be:3c1b:87f6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7a4f45381sm92686675ad.14.2026.12.28.04.53.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:53:37 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: cem@kernel.org,
	dgc@kernel.org
Cc: linux-xfs@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>,
	Christoph Hellwig <hch@lst.de>
Subject: [PATCH] xfs: preserve XBF_READ_AHEAD for buffer backing memory allocation
Date: Mon, 28 Dec 2026 20:53:21 +0800
Message-ID: <20261228125321.24568-1-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Commit 1ec1207722c8 ("xfs: call xfs_buf_alloc_backing_mem from _xfs_buf_alloc")
moved xfs_buf_alloc_backing_mem() after stripping transient lookup flags
(including XBF_READ_AHEAD) from flags.

As a result, when allocating backing memory for a newly allocated readahead
buffer, xfs_buf_alloc_backing_mem() never sees XBF_READ_AHEAD and fails to
set __GFP_NORETRY. Under memory pressure, readahead allocations therefore
cannot fail fast: small allocations are forced into __GFP_NOFAIL, and
larger allocations fall back to an unbounded vmalloc retry loop.

Fix this by only masking out transient flags when assigning bp->b_flags,
keeping flags intact for xfs_buf_alloc_backing_mem(). It only inspects
XBF_READ and XBF_READ_AHEAD, so leaving the other transient flags in flags
is harmless.

Fixes: 1ec1207722c8 ("xfs: call xfs_buf_alloc_backing_mem from _xfs_buf_alloc")
Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/xfs_buf.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/xfs/xfs_buf.c b/fs/xfs/xfs_buf.c
index 6c93b4f5629c..77d5878d7d08 100644
--- a/fs/xfs/xfs_buf.c
+++ b/fs/xfs/xfs_buf.c
@@ -309,11 +309,6 @@ xfs_buf_alloc(
 	bp = kmem_cache_zalloc(xfs_buf_cache,
 			GFP_KERNEL | __GFP_NOLOCKDEP | __GFP_NOFAIL);
 
-	/*
-	 * We don't want certain flags to appear in b_flags unless they are
-	 * specifically set by later operations on the buffer.
-	 */
-	flags &= ~(XBF_TRYLOCK | XBF_ASYNC | XBF_READ_AHEAD);
 	lockref_init(&bp->b_lockref);
 	sema_init(&bp->b_sema, 1); /* unlocked */
 	atomic_set(&bp->b_lru_ref, 1);
@@ -323,7 +318,11 @@ xfs_buf_alloc(
 	INIT_LIST_HEAD(&bp->b_li_list);
 	bp->b_target = target;
 	bp->b_mount = target->bt_mount;
-	WRITE_ONCE(bp->b_flags, flags);
+	/*
+	 * We don't want certain flags to appear in b_flags unless they are
+	 * specifically set by later operations on the buffer.
+	 */
+	WRITE_ONCE(bp->b_flags, flags & ~(XBF_TRYLOCK | XBF_ASYNC | XBF_READ_AHEAD));
 	bp->b_rhash_key = map[0].bm_bn;
 	bp->b_length = 0;
 	bp->b_map_count = nmaps;
-- 
2.52.0

