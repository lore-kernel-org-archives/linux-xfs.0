Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614000;
	b=by/Bj1nDiscZGfcJIeGjI1Vg83ziafDuVlGX7BwPNc6puTJ9DcWTcq7qYN74uj6RVT0l
	 yn29n+BZ8EfOwbuCAIMnY+MQeMeVBVuJXCvBF5TnkrMsVFDqqZpJqKeRuj4K9+oNgol1a
	 65F2bWLPFq/kARiCMjkuQ9wNyxQ2Am1iP37nuG+4eHc919hKKD0jI3vDW6tQ7rfGt7azb
	 gKErQpG84DKcn2GJOIiNrZgRI4VH+nF3TWovZsOUt7cQELnlk2z5Guz+5ljFYdGIh6NJ8
	 oP6DEUtjRfbOvN4w4iFCzPzoTCMB/ycx9N7KXv6obbbe+yOLVEAC0InIsPDMXh7HsAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gSFuZzoRljAy8bfQHwHsiMA1CpeS/6hJUFKxg3Eo4Tc=;
	b=W6EvPz83IDveX1jRXExccxDi9KMQSvGnVi/ILFJ6LYxW5GWm0ehHCgiO4U6ehdrv7h51
	 PqRsp2oHxAslMVA7n8d2XOzvQR7Po+OVxR5RM1sSVPHsBUnNA//lhmpPZt6SfR6qsnUKR
	 7UHikfarI9vyIuq2MAH2azAY9DuvSTiODkv94GcbOHegVh6WNB/qTb3SsMsMcvws4vrv9
	 rUbCkDa16cFRvobBPKjbjbAwoSPdanEP/pVGK97C6zISFbXt65Htg3Lz5hdmGdxchjHjM
	 mt2hJUaXwwgukIzlal9QTqJgIhGYEZ6+g/a+E/oHVi95MOYtDtMnbilnM3Z0xmueKLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=iJ0T5mM2;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245D0606A31D
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 03:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=iJ0T5mM2
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so4379824eec.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 19:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796613998; x=1797218798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gSFuZzoRljAy8bfQHwHsiMA1CpeS/6hJUFKxg3Eo4Tc=;
        b=iJ0T5mM2lMWkGR3M9M3sIa6ZQoT3jB2KirGquC5GTtzI7imU//VdQHADQ3R3/vxXTz
         wJJqGtoWY6USF/qBile9nd0+8KXbK4lImqx4KTBXFVWiuZUNQjClirosTlaUDN8XQbJC
         roqa1lLTqwnOwhmnXwd03h/9ndG6dn4jgPlR4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613998; x=1797218798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gSFuZzoRljAy8bfQHwHsiMA1CpeS/6hJUFKxg3Eo4Tc=;
        b=V6CPP2PgbBU2I9VTmcbWy3aBsESGvLcWqMUiDKzLoEdwLZseFY/r1gaQr/eWb6jG1/
         RT9l1EhDBNUH04LXiE2e29dTDLC3nGV/dCBTUmcgKWIyOGOehz8f9adKZL/c8BF6hJq4
         4+H4ayy23w7kCAQfoDHHs5peaPi6nvowAlZu8vxCH2XQi2Cd9lptmNWIHkT03YCnkmsz
         swgaSGiGx9MSA6qfuvQrEv1NChWilt3oFibkDULBO1AvKwOrNA67G22r5mqP+KRvphH0
         IdA8dy48gaACQ4R17lxLFMQlEVHp4K4xOMPUwqM/HZ+Yf7PSrDezmEe8n37fvWECD579
         RKXQ==
X-Forwarded-Encrypted: i=1; AL+hErFKrS/zDll+1lrz+AI6Dr80MmNgKictiuPiG4rqMIlSifi0RAHDBr64SarPCOQDDHX9KMWn6sWEBzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhAIe+/QX1doOEVtBr9GLWZ4XTLO7nYaXdYL7bc5uL7um60h5a
	t3wKrqEVng/+PyDz4hlL93wW7t6rinYeNrOuw0nlo7ozZXmIIXgBxmYlfnh3Seie7DdQtzK0mhc
	SWy8MeVQ=
X-Gm-Gg: AZFdTZcCU1luC8K6nSe72230xjncIM1DybrMcmCtaMIlhrKwypVZeXD7fbH4+AM6zY6
	vnzoc8MGCys65zNPNz1sLkZGbl28gM5ED8BH1aXur6YyGbQGBQKzQnOWjMSdEcKuMW4sc231kCT
	6kNugzSomFGnqdUYdeN5ci31a5gjZu3YCRt0ZsUJSzgwRW+bzAEaJhrCYC5NPkeAi/tANm+oamM
	9xbfNpMFv9xQVIxCA5VhU07El6Q/kLmqf/XEd/C4i9JGg5NoUyevrnDrPadMzhKuJBbM3B1LBns
	jOi5+5DWfpvoJEu5nl9OQrymETfXFjgOPInC5iyLZw7y0N8wh0w9656VpZg22YCZ+lRHgGGzxqH
	9dbE3O4XoY3qR7UON01cpTGz3bEgyCN5oZ+pQd9HkQO9zX/iCwVjYkTXuXkxiNfBCHYTetpxHua
	D5+Y5O6wM0a4L68um4MPUbe/exHPXi14ELckm3Cx+wtXTqob3fc3l76QVbDP79j3fQ2/RxvHz2R
	X4DFBqsbox+lc1KXUHh6GjqCXoAivKKSjFOigTr9xGYElbzRD/Aq318rQfz83ro27mlyvEotlWb
	sEDqofB8M0/kF0jrGfMkOKP315TkO8mUld4HK/lXfsNYMjZEfEQzWI4G+kN0SdchYmE1j1dmH5D
	5jQlaQX2PZMa1Oo2lNeZrmFi9bB/iWcWcmNLf2yZ6hiZqVLjN8EoDeREbm0NJMXdV
X-Received: by 2002:a05:693c:20c9:10b0:386:b26b:d67a with SMTP id 5a478bee46e88-38756aa4c35mr7476136eec.12.1796613998065;
        Sun, 06 Dec 2026 19:26:38 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36726249eec.27.2026.12.06.19.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:37 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: skip the rt rmap scan in inode repair when there is no rtrmapbt
Date: Mon,  7 Dec 2026 08:56:33 +0530
Message-Id: <20261207032633.1942898-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

xrep_dinode_count_rmaps() walks every incore realtime group and calls
xfs_rmap_query_all() on the cursor xrep_rtgroup_init() set up for it.
That cursor only exists when the filesystem has an rtrmapbt, but a
filesystem without rtgroups still has one incore rtgroup (sb_rgcount
is 1).  So repairing a broken inode on an rmapbt filesystem without
rtgroups passes a NULL cursor:

  BUG: KASAN: null-ptr-deref in xfs_btree_query_all+0x91/0x110
  Write of size 32 at addr 0000000000000028 by task poc/9546
   xfs_btree_query_all (fs/xfs/libxfs/xfs_btree.c:5310)
   xfs_rmap_query_all (fs/xfs/libxfs/xfs_rmap.c:2595)
   xrep_dinode_count_rtgroup_rmaps (fs/xfs/scrub/inode_repair.c:823)
   xrep_dinode_count_rmaps (fs/xfs/scrub/inode_repair.c:843)
   xrep_dinode_core (fs/xfs/scrub/inode_repair.c:1600)

followed by a NULL pointer oops in xfs_btree_lookup().

Skip the scan when there is no rtrmapbt, as xrep_bmap_scan_rtgroup()
does for the same walk.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 1bd084302716 ("xfs: repair inodes that have realtime extents")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Reproducer: mkfs.xfs -m rmapbt=1, one inode with a bad di_format, then
XFS_IOC_SCRUB_METADATA with REPAIR on it (CAP_SYS_ADMIN).  Tested with
KASAN on d70570cf8003 (fs/xfs identical to mainline 9437ee8b6cf6): 10
of 10 runs crash before, none of 11 after.  With the fix, the first
inode core repair after boot gets a lockdep report (IOLOCK taken at
inode_repair.c:1648 under sb_internal); that code is not changed here.
Reproducer available on request.

 fs/xfs/scrub/inode_repair.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
index a9ccf763c059..4d069e784123 100644
--- a/fs/xfs/scrub/inode_repair.c
+++ b/fs/xfs/scrub/inode_repair.c
@@ -816,6 +816,9 @@ xrep_dinode_count_rtgroup_rmaps(
 	struct xfs_scrub	*sc = ri->sc;
 	int			error;
 
+	if (!xfs_has_rtrmapbt(sc->mp))
+		return 0;
+
 	error = xrep_rtgroup_init(sc, rtg, XFS_RTGLOCK_RMAP);
 	if (error)
 		return error;
-- 
2.34.1

