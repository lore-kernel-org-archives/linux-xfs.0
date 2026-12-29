Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529447;
	b=vubpyu5EQWhfcVl3kGqIbAhR7QNopfqgjb0oRyxvpHcTck67Mvgw2X+JmtxhVrxT0fAw
	 sGUDqgLfH3UzW2vGuFat8stfWHHsdO8Qo7Cr6AEkkbsSt9GhVvAjEoBAugn3Cs3RbBPW/
	 1djtHqGIylJvlaR+W4y7veA3+lVjdNp0Yk8Xd47oib+0Nk8+ONOtR4kCCLF3zFg6ybLL3
	 c+HxdSBPogIotQdjLzP81w2AWxnBm9B9VA4Ui6iV5IxniE8bJFKt8sOZys9dqth37c1UC
	 DMeSCwEVlW7sXjnlWM0P0qAgPpvt9gY8RJ4lvf6qF6+uZOPL2WQcFHVVoqx+ltP2T2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5KwvAaApIeTBynbH22D+sZSG+Ym62vTA0q24lSgxMVc=;
	b=VsVWYHPKdl5N0pdfdetZ+HDNQp/tlr/Ez3fao6SBgC2Xz7vayoKx28TQ0vJc93b60g/I
	 hzU0wYdIii5EBczCMJJcMYNtfOlEMq9qa2reH/IiZTmRJsx98uZy5X3K4fAkcXQmfrwiT
	 c+6mF6NUolOGhld4QU/1oVRjI4SrhsgsdEmxcwBYQ4fdEciEg9QI7yuDtu7wTADT2mp0q
	 aULnQ2Knxc76JTw/dysnwrcb9JPavoOiulsC/XQwrah1EZaQXhNqO1cAKsu8Ajw/w6bXc
	 qpXbDpwnvp4jIsjDII2UsYNbJW28KhXKRENPol4UwoTNFdR6rG37MKYj+/MSX0RqkjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJgSwO7g;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18462606A31F
	for <linux-xfs@vger.kernel.org>; Tue, 29 Dec 2026 07:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18462606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJgSwO7g
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f743644693so33834915ad.3
        for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 23:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798529446; x=1799134246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KwvAaApIeTBynbH22D+sZSG+Ym62vTA0q24lSgxMVc=;
        b=wJgSwO7gYywXX0Vu8vspzjFq0D09Uuhc2qZ0vA2TjegXzU00YlX5/SKtmzHUuAKesW
         8Rf31lM5p6KR31UTC2H/UebAjmIoL/3LhA1Pc4OYy8Nfaot+r/ctxD3c4mMlbFLpaAgC
         ozTsQ9mwuEh7MRrnYtmSAljoMPOiZnwcxt9kYwXT+0/Oa0wPavoNuEo57spckkPjlcYd
         O3F3yXVN515y2a7gB352N8j/dzSRT6p/a34reXuEzQsvSJekuI1/5kEafIuSMcKPrKwV
         J6PVtgPX4gFd9zKDUJdtU3zvdErsWAn9QDHQT5/IOESxrBp5ZYi2WsEnrxLZGtEjVPl3
         e3Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529446; x=1799134246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KwvAaApIeTBynbH22D+sZSG+Ym62vTA0q24lSgxMVc=;
        b=XEfMH7+d1updWvA5K38JMYuaS3O2FNtMfVW6n9Azom1p4UjFputJA+szPI47mPhiXG
         isAGCO4MGaxq1Y2ckaL+JWTb8Z5YU+znfuEMhExB7ZjTsu3lMF1qkIYT5URPqkjEjTcX
         MKbhH66V//yTOhTUg92w6DVW/SOarHx0LWfBFvfj/UJD7Bx7m8y2p4BmLcBu2ewPb2o4
         fp+/rEr9O6QENnZKId3HDPxhO4k+Bf5CPBvOl7pDVCy03Er9hW13q68IsHvLVT8TtZHN
         G581CjJ3u0Zqo+CfdxSdw2+ydASx4XP3qcYrhEJ9bMt/8empJW+QiYMc3gffmOXO8Noq
         2Gcg==
X-Gm-Message-State: AB4q+uE17Hbqvj59rZTCINwVL3J1gi4wrp80MRcJ/C15HCaPELLwlLA7
	Vz5wqibTymCIboBtKgzs/JzyqXBC1cAQM7xuvMJ1deuRoYXu+Oy78gGW
X-Gm-Gg: AZFdTZefMlOtRdAbwAHFfhBstd50hdRXDtElr+zXYPZfLm2qtYppmhY4/m+x8xg0FTS
	aGwwTRhPCNfAeP+lwFumymAE1GyIw350qug0Qa+A6G8kGXr2Rew5V+d7hVMY4+bjz+FZ4s5+h6p
	xlAJN1m+nHMjedx4tDlVTgOzijPFZ+RPKzvYXlxXqnawpK7gFsAu4jD/kHQE3lfYEVcsFodPYtM
	K+ZnvUlBc0dwcJFpeaH94gFtmCYyfjU1kpR/LFnJvXUutaMgEGuAUBZtR7gnh7I2vCLiL7uB8uq
	9Z9yW4UZ2ka0SA2yilOIbW64JoteoyfMJMx3NHvxsKwghVVN2z2h0VQgXtadSX0cb0n4y7ILcgJ
	hOfCU/Vq5fGJ6Nlk37m8955w1Lr77gYHHP372dUlv8He1MLqRZ4rWYLkjFoHBtB4Gj26Lyxrc9R
	d+ElupWx3TJ9oHygQJbeKzLdpka6WffYP0Ht2VRcZHKsEkIeOKWOB6Y7zTKbhuk61pfJHc66N/J
	0qYz5gjzl+pRnmPHq7lWB+tYWbE+OoXTHhX0zZsY1x6T68ZfN1o+3JuA5TQsK0f+/qSXyG+DwfG
	8fplQrW+MoUFlkpYCQDZBXQ0y9aBlj8HvxBS8MDvF5bhqSnEFb+eMb1cZgqg+Kd9SJ+jFRwPrdw
	cgJM7M2tjHT+w1r83XfKpSHXSR7gWFSw=
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr185015925ad.42.1798529446360;
        Mon, 28 Dec 2026 23:30:46 -0800 (PST)
Received: from yafangs-Air ([240e:46d:2500:494:1862:5b07:3eb2:a58e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm202152225ad.19.2026.12.28.23.30.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 23:30:45 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: cem@kernel.org,
	dgc@kernel.org
Cc: linux-xfs@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH] xfs: use a NOFS scope when reading dquot buffers under q_qlock
Date: Tue, 29 Dec 2026 15:30:27 +0800
Message-ID: <20261229073027.5602-1-laoar.shao@gmail.com>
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

xfs_dquot_attach_buf() is always called with dqp->q_qlock held, and it can
be invoked with tp == NULL from both xfs_qm_quotacheck_dqadjust() and
uncached dquot lookups. In these paths, no transaction (and thus no
PF_MEMALLOC_NOFS) context is established.

The xfs_trans_read_buf() call inside xfs_dquot_read_buf() may then allocate
an xfs_buf while q_qlock is held and trigger direct memory reclaim, allowing
filesystem/dquot shrinkers to recurse back into XFS and deadlock on the
same q_qlock against kswapd or other reclaimers.

Wrap the xfs_trans_read_buf() call in a memalloc_nofs_save()/
memalloc_nofs_restore() scope so backing memory allocations for dquot
buffers always enforce GFP_NOFS semantics.  Transaction callers already
have PF_MEMALLOC_NOFS set, and nested NOFS scopes are harmless.

Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
---
 fs/xfs/xfs_dquot.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/xfs/xfs_dquot.c b/fs/xfs/xfs_dquot.c
index 6d22ead562da..5d7c87254652 100644
--- a/fs/xfs/xfs_dquot.c
+++ b/fs/xfs/xfs_dquot.c
@@ -1271,11 +1271,22 @@ xfs_dquot_read_buf(
 {
 	struct xfs_mount	*mp = dqp->q_mount;
 	struct xfs_buf		*bp = NULL;
+	unsigned int		nofs_flags;
 	int			error;
 
+	/*
+	 * The caller holds dqp->q_qlock. Unlike transactional callers where
+	 * xfs_trans_alloc() has already entered PF_MEMALLOC_NOFS context,
+	 * tp can be NULL here (e.g. during quotacheck or uncached dquot
+	 * lookup), leaving allocations with __GFP_FS enabled. Use a NOFS
+	 * scope to prevent xfs_buf allocation from recursing into filesystem
+	 * reclaim and deadlocking on q_qlock.
+	 */
+	nofs_flags = memalloc_nofs_save();
 	error = xfs_trans_read_buf(mp, tp, mp->m_ddev_targp, dqp->q_blkno,
 				   mp->m_quotainfo->qi_dqchunklen, 0,
 				   &bp, &xfs_dquot_buf_ops);
+	memalloc_nofs_restore(nofs_flags);
 	if (xfs_metadata_is_sick(error))
 		xfs_dquot_mark_sick(dqp);
 	if (error)
-- 
2.52.0

