Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404932;
	b=cAfiOEY/Rh8WJxgukZD1t2wb0Z1NRh5Gj9o5VC2IHSgkd03W6TONWdG+Tg2j38xDrcpp
	 Sbe+iT1NL5WrheJnM4g+Fvabpn/0vpLcOndGqKHok/TN9oGxU0FLpdTYbVNzBq5clJAne
	 mpBU5tWopRLmbBlsFoNO0vdrAF3szxE+2MzOtOyUf1DtUJoInyeoHrDHUdMsEEn2pzomp
	 lqah1I3rJ5G0ynl0Arn28qyY6hnJCAJqTZlWKQScZjnZ1vMmjw1a/dbUwqaHYCFDIhUbC
	 /Sufjpgd6rEwcuRGZyj4ZwFrNUkigpoPVTwVEHlF+VrstFIpWSoUabzRE9N4w4fVGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404932;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bWrogTgeA010k0FOOxBTDXgImtJnqulETzQQLdJTfSY=;
	b=jejI52cD1rVROJeVJd+Nt13HMEvR55hPECzks6WC99YTn01wRFi0JESfGHyYbNIl1zDs
	 lIRBkq7Qn5idoB1Azj0uovtO2lBR1dBKpMJ0JkzwFJEyleI1wRmroWlNvTZtCHYcxpWcd
	 /Xe0h3b6hRFW5luVNKCvm0M3eTyK6yv8uRw0r86t2YZDxIdJsQjUZrItuvHqMvbSXgC1w
	 opcHieMu/VOMOMr6wWTH7I7+O9/xpAIEE2kjRg+S2cOvH/aX7DM+nVLI6cxpIdgJdW/d9
	 kbkLg00i9mN4ojnmjYF3UHjn7FKcBsVYky89bFbjdRJxiBWTqv8DIEFGLb5lRtmR74g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WK5tRF++;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F1jCGPnC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA216606A325
	for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 20:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA216606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WK5tRF++;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F1jCGPnC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798404930;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bWrogTgeA010k0FOOxBTDXgImtJnqulETzQQLdJTfSY=;
	b=WK5tRF++8C9w2xujDCjkJO9jrTSUqQNJfHMu0rLaSDlarUYlFHpfSWhXszHYODR6wCzsP/
	w1zgV6ZlCeyLOs7uJvFx6JLHkIEhNrzwkii/Xxi/rhF3bfRnrEUmFeuEsegsmSf10cR0IT
	W9JD24FkQ0lbPIzQEmrc1vJVI8SAKVQ=
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com
 [209.85.160.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-676-YCYnKNAtNBiFmptJd3rnsQ-1; Sun, 27 Dec 2026 20:55:28 +0000
X-MC-Unique: YCYnKNAtNBiFmptJd3rnsQ-1
X-Mimecast-MFC-AGG-ID: YCYnKNAtNBiFmptJd3rnsQ_1798404928
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-49dd26d6f07so4044776fac.0
        for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 12:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798404928; x=1799009728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWrogTgeA010k0FOOxBTDXgImtJnqulETzQQLdJTfSY=;
        b=F1jCGPnCKcRi5FdLKc0i2dWPTaNt+Hu2uijknl0NXYoB304x5BI8ugqLkEp18ZvXWy
         OsSfFf1nb80UFdrczeKGZ4Goa9NrqZNwKB7pZGOBAE5GLNpwJVhz8uM/OUxC1qjorHap
         1E3RobYVDVYoyddg2lnQHNzcRlmJq4tCFVQFF1e2oyceiwl/1d1nSdjiKYGj611Abx6S
         qSGPInurjS5WIgTHjbacukUCOdUnw0ooqrg9ai6jzlLU7a6odsIFdE2Pj4DwzhqtKuGC
         J5C57BCl8MLvIva4tv7ZDloOYnnj+sGdYeBwRLiAo9EX0r/O+TCWltqTOo9Xogctk4Yz
         2UYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404928; x=1799009728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bWrogTgeA010k0FOOxBTDXgImtJnqulETzQQLdJTfSY=;
        b=J+I3ZHKS9ALcnGzs7dfd451K4g0u3nGnGACpxK7bKIZ0D1TxFdJ96/I2BndHuzt8vr
         sjQ5U+F97pdN33nsRXeDWaDuZEeILF+SvFVwUJHtcpYbTxu9Hi0ef08J30REJmGV6UKE
         tjSu/ot+umpbXH4E3X4udOZgMRN88DY/E9e6M2gzCKHrJVB5Y8Sj+aXbJK5w6WXWLpck
         xc6EKvpCjL1zvNmyB+F+2RBcxvdXiQJigsavAk0QPA3siSRhGot/4AX1dBcubsa8TrA1
         ZMbOiKS+oH823StFXV5QmhIm4RjSfC0k6MlBAqx4a/JPj4OFnf0AHCCr1hlNeSmnmVr8
         5j1Q==
X-Gm-Message-State: AB4q+uH8yyTszKKaDnPlLfN9wuMrllCAfbMLX+rmR0en63ivm6Ffx/7K
	qxtll9jT13arB2Mg/nL4KuxAGof4b2/vMLuoupRDgxpdvHcewGQ+t7F+VqylIZ2OJjcUZnXKB8V
	mZONeF1Ku+klNmv1Sba/H+VypBbjpx6GAPGCLkBi3KRufXa0LP0FBGP7DwL69UQPAhl9D3rtJBZ
	ipuA+rpbLsXlye/PFNka2itB5vplx42hL3usBAU149zLPbuZU=
X-Gm-Gg: AZFdTZecO6lZDYS6FE1bwx6lx/AJ6R9UstIRZmUcGp8n6UrMmOdGF0W7IeIUzZSnse1
	iye1IdL5xyEKaNuLbTTKG6y7q6XGR9mfRTapBYrpdvF2t/mz1XA0VQpDo4na5QQQBzhUJBfr9qW
	VHhEZLBtxUYC3G5CVlf09Vm20uIzqAvcoXRr2+rSa7ypPHJ8iTOuHL53daiIqVs96jdV9b9jl7j
	ltjs1LRKdxGyEDjwID/eDvzfsiBoPplEAIzbRNwsu0D8tMuQT47zF6G4ZcE/wBsIe3wviueL7kC
	Dg5XAmGKSD9ajg/mn/yrwvou0wZz5VeDBSiymYsXCQFAk0WZLm4GGZdHLYVFsCyn1Q4PxRZM3U/
	8mLTtEWQYKAH2TfMosL0dd/rzM7+jgNNuZbbR3paiJMq3wcI6JYPPj4b9RMus02AUgV90zKgk8S
	D+fH4n77e8kdO9pqndkE+tibbp
X-Received: by 2002:a05:6870:c266:b0:50e:da25:6b20 with SMTP id 586e51a60fabf-51a7a6564e3mr15711943fac.60.1798404927706;
        Sun, 27 Dec 2026 12:55:27 -0800 (PST)
X-Received: by 2002:a05:6870:c266:b0:50e:da25:6b20 with SMTP id 586e51a60fabf-51a7a6564e3mr15711929fac.60.1798404927138;
        Sun, 27 Dec 2026 12:55:27 -0800 (PST)
Received: from big24.tailafb26a.ts.net (75-168-236-4.mpls.qwest.net. [75.168.236.4])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b31a3c9acsm13487767fac.3.2026.12.27.12.55.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:55:26 -0800 (PST)
From: Eric Sandeen <sandeen@redhat.com>
To: linux-xfs@vger.kernel.org
Cc: cem@kernel.org,
	hch@lst.de,
	dgc@kernel.org,
	Eric Sandeen <sandeen@redhat.com>
Subject: [PATCH 2/2] xfs: discard device range before growfs
Date: Sun, 27 Dec 2026 14:48:12 -0600
Message-ID: <20261227205522.1136213-3-sandeen@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227205522.1136213-1-sandeen@redhat.com>
References: <20261227205522.1136213-1-sandeen@redhat.com>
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

We discard by default during mkfs.xfs; doing the same during growfs is
analogous.

We have also seen cases where a "write golden image; growfs" leads to
xfs log replay stumbling over stale metadata blocks with the same
(golden image) UUID and a higher LSN from a prior provisioning, which
stops replay. Clearing the range we grow into (assuming discarded
blocks will read back as zeros) can solve that problem.

Issue an info message to let the user know what's happening, and do it
in a chunked loop to make it killable. We have nothing in the growfs
interface to control whether we discard, but discard can be prevented
by setting the device queue's discard_max_bytes to zero.

Signed-off-by: Eric Sandeen <sandeen@redhat.com>
---
 fs/xfs/xfs_discard.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_discard.h |  3 +++
 fs/xfs/xfs_fsops.c   |  5 +++++
 fs/xfs/xfs_rtalloc.c |  6 ++++++
 4 files changed, 56 insertions(+)

diff --git a/fs/xfs/xfs_discard.c b/fs/xfs/xfs_discard.c
index cdf660344c28..bc6aaa3b1233 100644
--- a/fs/xfs/xfs_discard.c
+++ b/fs/xfs/xfs_discard.c
@@ -75,6 +75,14 @@
 
 #define XFS_DISCARD_MAX_EXAMINE	(100)
 
+/*
+ * Chunk size for opportunistic growfs discards.  blkdev_issue_discard() waits
+ * for the entire range it is given, and discard can be extremely slow on some
+ * devices, so bound how long a single call can block before we recheck for a
+ * pending kill.
+ */
+#define XFS_GROWFS_DISCARD_CHUNK_BB	BTOBB(SZ_128M)
+
 struct workqueue_struct *xfs_discard_wq;
 
 static void
@@ -894,3 +902,37 @@ xfs_ioc_trim(
 		return -EFAULT;
 	return 0;
 }
+
+/*
+ * Opportunistically discard a device range we're about to growfs into.
+ * We do this in chunks, so that the operation is killable on a very slow
+ * device.
+ *
+ * @start and @len are both in units of basic blocks.
+ */
+void
+xfs_growfs_discard_range(
+	struct xfs_buftarg	*btp,
+	xfs_daddr_t		start,
+	uint64_t		len)
+{
+	xfs_info(btp->bt_mount,
+		"discarding sectors %llu through %llu before growfs",
+		(unsigned long long)start,
+		(unsigned long long)start + len - 1);
+
+	while (len > 0) {
+		uint64_t chunk;
+
+		chunk = min_t(uint64_t, len, XFS_GROWFS_DISCARD_CHUNK_BB);
+
+		if (fatal_signal_pending(current))
+			break;
+		if (blkdev_issue_discard(btp->bt_bdev, start, chunk, GFP_NOFS))
+			break;
+
+		start += chunk;
+		len -= chunk;
+		cond_resched();
+	}
+}
diff --git a/fs/xfs/xfs_discard.h b/fs/xfs/xfs_discard.h
index 8c5cc4af6a07..f1e98e110640 100644
--- a/fs/xfs/xfs_discard.h
+++ b/fs/xfs/xfs_discard.h
@@ -5,8 +5,11 @@
 struct fstrim_range;
 struct xfs_mount;
 struct xfs_busy_extents;
+struct xfs_buftarg;
 
 void xfs_discard_extents(struct xfs_mount *mp, struct xfs_busy_extents *busy);
 int xfs_ioc_trim(struct xfs_mount *mp, struct fstrim_range __user *fstrim);
+void xfs_growfs_discard_range(struct xfs_buftarg *btp, xfs_daddr_t start,
+		uint64_t len);
 
 #endif /* XFS_DISCARD_H */
diff --git a/fs/xfs/xfs_fsops.c b/fs/xfs/xfs_fsops.c
index 21114bb6d4ff..b9db8fb7b02b 100644
--- a/fs/xfs/xfs_fsops.c
+++ b/fs/xfs/xfs_fsops.c
@@ -26,6 +26,7 @@
 #include "xfs_rtrefcount_btree.h"
 #include "xfs_metafile.h"
 #include "xfs_healthmon.h"
+#include "xfs_discard.h"
 
 #include <linux/fserror.h>
 
@@ -161,6 +162,10 @@ xfs_growfs_data_private(
 
 	last_pag = xfs_perag_get(mp, oagcount - 1);
 	if (delta > 0) {
+		/* opportunistically discard the range we grow into */
+		xfs_growfs_discard_range(mp->m_ddev_targp,
+			XFS_FSB_TO_BB(mp, mp->m_sb.sb_dblocks),
+			XFS_FSB_TO_BB(mp, delta));
 		error = xfs_resizefs_init_new_ags(tp, &id, oagcount, nagcount,
 				delta, last_pag, &lastag_extended);
 	} else {
diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index 31d90828b4e9..734bb1929582 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -34,6 +34,7 @@
 #include "xfs_rtrefcount_btree.h"
 #include "xfs_reflink.h"
 #include "xfs_zone_alloc.h"
+#include "xfs_discard.h"
 
 /*
  * Return whether there are any free extents in the size range given
@@ -1475,6 +1476,11 @@ xfs_growfs_rt(
 			goto out_unlock;
 	}
 
+	/* opportunistically discard the range we grow into */
+	xfs_growfs_discard_range(mp->m_rtdev_targp,
+		XFS_FSB_TO_BB(mp, mp->m_sb.sb_rblocks),
+		XFS_FSB_TO_BB(mp, in->newblocks - mp->m_sb.sb_rblocks));
+
 	if (xfs_grow_last_rtg(mp)) {
 		error = xfs_growfs_rtg(mp, old_rgcount - 1, in->newblocks,
 				in->extsize);
-- 
2.56.1

