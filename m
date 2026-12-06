Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560953;
	b=pIp+tLXkYPo5Ru5Rqt04+igMbLjVyYcxe3tMHKGWXXiFQYWKWMQVYdiH2Hy2/0T2uyC6
	 4kGBfJ4eyAm1mg/COzFSxd8d637nrjqgVl6i7Go+aIJis3Wi5nyU+2bGd9yOO5XWMzG2s
	 JMI9598RHXrGkjCm3wGoM2jOWozWgMmWZunZqiPrxkXgzr4uo4sus3x28ne6/MKFtMlCR
	 YLFlvBft8TYuswvpLvMCm+nvlopMPHMtW5qyRJFflXOcTRq05L1tv9fX1XQaqMKKFfeIT
	 lPTYmT7vY/JJgSvbbh/ny5T119hwgOImxJk2GFinbxG3ooq+N2vJZHMprCdPIFZTg7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OONATEbdWHFIiU0xg12AtaLeT+4AnmmePbDOWCvFSb8=;
	b=ReAonQ+s26Mh+Bxi/3fxUWE6X8OcnRGnLts3qVP79iw+kWIqYXNZSkS3P09wikYls3WM
	 0LSuP9VGm074Ws5+OiZ1/YKr9nxEFJkhb5QF+/aATsDZc9XwAOV4BKKeDg6xuuOI5ySL6
	 sfNNh6GB2vyoAZkiQHOHOJ68Dx0NlExlsNyRWC+2kzog96LD2a2eOC2OcYthoq5GDeB+Y
	 XmJLUT/Ls+5gCzYmB/bUYRvdC2ZbtsxtsjcqaPfHxuQ6XkHHyG1aWzhD6xAr6z5pyKKvZ
	 yg3OhY1SPdMMPmq8K1IkN09aIkwDYiZ0d2fmXkYh5XgR79Eb8hpbe13FKvbn6abAb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RwTpsXvS;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EF9606A335
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EF9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RwTpsXvS
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so4427192eec.1
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796560952; x=1797165752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OONATEbdWHFIiU0xg12AtaLeT+4AnmmePbDOWCvFSb8=;
        b=RwTpsXvScrjn0mYAVQpMQEBEqjd4VYMc8Uy22cIlZ9uClC17d6aFmIdGp8u/SL60SY
         NG7hO8ncUO27DfrznKrc2VQdAKJUoOdQIe5SusqTZsq4OyYjUsPbzHnrZyXTCxOwh2JK
         j1cmGOJ0n2MrYysg4iG+0xk2Z9Teoarq0fizU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560952; x=1797165752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OONATEbdWHFIiU0xg12AtaLeT+4AnmmePbDOWCvFSb8=;
        b=mtdAQUUTBjVGUOTQD3f7utmNJC7QaD62ieWCQNEipTtmk2U1siUS8PDdnaskyktE7H
         1etaW72hOtA/88Hn6LWVuXsVv7aRt+dhcvhgzZaBJ6DNQk7QlNSY0iaX6uskmtosAe6M
         nhL0MACZ9d3JvI4mb/Gs1jPe0B9xgY8DIHRe8OS2zWaXMEZZywW4H64V9V1qoygsP+Sv
         gv5cS0lsxiBxi4xUdMGwEkWYxTS2NkOnjCaHqaK02kL3pRQMCkoeKjeSQ9uQv59JtaEm
         72mm54kxUSKVuYR/ZNqhrWhCGprch7fgzts70RSvtAA9cH+65UEK4UZWZqUYMu4sRW+b
         pNYQ==
X-Forwarded-Encrypted: i=1; AL+hErGXIHcKiEZZhl/xvZZDnvrtkmDf7QanfpBjD9MRzxYJ9st/Au7XulrND5pyrCICyiGZ86JBIibl30c=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/zUoFP7BPKUSONzfZSrRZcbN4/ALBK0iaFQBGgiQIeMp38SOv
	wP+5RW9SoDqxw3YUr/f78pv9iZ92Sz2bY0WWrxnDol/C9MKBXL0b8+/PUXSZwxOZY2c=
X-Gm-Gg: AZFdTZfuEX5PIbOboSw+1BT8BfX4y4dfkLA692XW+SE/NySJKAB8Y2UHInW0fmcPR+7
	FnJ1B9vHpOMaTnbQzTBIPHZZuT77oItdQtMAuRWdpxyOQ9e7mz4iBVr9sNYt43srkOglhay6sQ4
	+dmDG53+XIoJAeF++QOpenkmLhkapRK526BORWdj0K9yGtFIDQt3Da8do9ew21oLqUPfSe54sC8
	yKDK2a+5ozKtVB5vyAn2DwDgHd9uO5ozFTK91goZ7jzvKci2oUZXQk1AccVBJUvClI9BQNBdInf
	ZDNkUcHIikvkdDnw4EAqVecb+kfS23d45APGCLXLBZujJEXFqBI9i05/utTSepdYpA3fYeJ12BW
	V+12UNJIr59tbZqeqtnwm4ELuVLBEkD92NTkuyNlTK0dGJyF6kxfxTMZP6Lm7p2ZWydEpouwdi1
	JrYLeQqcHwSxThv8YaxGTspE0Sdklvzj//Ltthy7T5dGmSfTCxfjbnUw7eGKPyOLM2yh1Ulg1il
	Qlt+pgfdXHxOikunfwLeFsCnMOIMWaBNulOmIuA7C6x7PrKb1zm0H8N3u1hD5ITavmk7Me2117f
	1raXTVCRj6kkobS5zv15VYGueX3bdkw3mdumoyGwhlM6498ZXJwt5m+7SoYVpES18Ao9DQ8bn/5
	r90hNjEaCi/rTunmJ54L7m4hRY7P1CtF8IWpmpTU4F7bRUs6ELurT7ZPeutAv6i0d0fSdoAIgxp
	ZceppPM2jO5A==
X-Received: by 2002:a05:7301:2a16:b0:386:2184:42a7 with SMTP id 5a478bee46e88-387520d0570mr8503537eec.10.1796560951873;
        Sun, 06 Dec 2026 04:42:31 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm28906404eec.6.2026.12.06.04.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:42:31 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: check the inode log item's region count in recovery
Date: Sun,  6 Dec 2026 18:12:26 +0530
Message-Id: <20261206124226.1308793-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-log-inode-regions.20261206@iiitd.ac.in>
References: <xfs-log-inode-regions.20261206@iiitd.ac.in>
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

xlog_recover_inode_commit_pass2() takes the inode core from ri_buf[1]
and the data and attr fork regions from ri_buf[2] and from ri_buf[2] or
ri_buf[3], as ilf_fields says.  ri_buf[] has as many entries as
ilf_size asked for, the item may have been committed with fewer, and
ilf_size and ilf_fields are compared only by ASSERTs.  With ilf_size 3
and both a data and an attr fork flag, the attr fork is read from
ri_buf[3], one entry past the array: first by the bound that
commit 9232301894a0 ("xfs: bound inode fork length against the fork
size during log recovery") added, then, as since before git, for the
copy itself (:560, :561):

  BUG: KASAN: slab-out-of-bounds in xlog_recover_inode_commit_pass2+0xb47/0x1720
  Read of size 8 at addr ffff88804956c638 by task poc/9458
   xlog_recover_inode_commit_pass2 (fs/xfs/xfs_inode_item_recover.c:523)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   ...
   xfs_log_mount (fs/xfs/xfs_log.c:621)
  The buggy address is located 8 bytes to the right of
   allocated 48-byte region (kmalloc-64, xlog_recover_add_to_trans())

With ilf_size 1 the core itself is read from past the array.

Before reading the buffer, check that the item has the core and one
region for each fork ilf_fields names.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-log-inode-regions.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6) and to xfs/for-next (ab1a77ab136c),
where this applies as is; KASAN, the same config and image before and
after.  A dirty log with one field changed and the record CRC
recomputed:

  before   ilf_size 3 with data and attr fork flags: KASAN at :523 in
           3 of 3 runs; ilf_size 1: at :369 and a fault, 1 of 1
  after    no report; the mount fails with EUCLEAN and the message
           added
  control  the same logs written back unchanged: both kernels recover
           and mount

This touches xlog_recover_inode_commit_pass2() as our patches "xfs:
bound logged inode fork roots and the fork offset in log recovery" and
"xfs: check the inode log item's buffer offset in recovery" do; the
three apply in any order, and the check of a logged root the first one
adds reads the ri_buf[] entry this one makes sure exists.

 fs/xfs/xfs_inode_item_recover.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/fs/xfs/xfs_inode_item_recover.c b/fs/xfs/xfs_inode_item_recover.c
index 8da95131ab55..fd86715f9ec3 100644
--- a/fs/xfs/xfs_inode_item_recover.c
+++ b/fs/xfs/xfs_inode_item_recover.c
@@ -320,6 +320,7 @@ xlog_recover_inode_commit_pass2(
 	char				*dest;
 	int				error;
 	int				attr_index;
+	int				nregions;
 	uint				fields;
 	struct xfs_log_dinode		*ldip;
 	uint				isize;
@@ -348,6 +349,25 @@ xlog_recover_inode_commit_pass2(
 	}
 	trace_xfs_log_recover_inode_recover(log, in_f);
 
+	/*
+	 * ilf_size sized the item's regions, but nothing ties it to
+	 * ilf_fields: after the format come the inode core and one region for
+	 * each fork that ilf_fields says was logged.  Make sure they are all
+	 * there before they are indexed below.
+	 */
+	nregions = 2;
+	if (in_f->ilf_fields & XFS_ILOG_DFORK)
+		nregions++;
+	if (in_f->ilf_fields & XFS_ILOG_AFORK)
+		nregions++;
+	if (XFS_IS_CORRUPT(mp, item->ri_cnt < nregions)) {
+		xfs_alert(mp,
+			  "Bad inode log item, ino %lld: %d regions, fields 0x%x need %d.",
+			  in_f->ilf_ino, item->ri_cnt, in_f->ilf_fields, nregions);
+		error = -EFSCORRUPTED;
+		goto error;
+	}
+
 	error = xfs_buf_read(mp->m_ddev_targp, in_f->ilf_blkno, in_f->ilf_len,
 			0, &bp, &xfs_inode_buf_ops);
 	if (error)
-- 
2.34.1

