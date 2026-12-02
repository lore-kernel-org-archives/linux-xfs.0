Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174548;
	b=WfNpYzfZ0ZTdopPRnMH2S9dYldWc0PiQc5ORE/iANAX6C6gAWx4yC+yaq659lZayRqmR
	 0TpWlu/c72D5AqSzkHlJILe4ijNBKGuAzCC0kTDIFodz5r9HjZ6ueV1Ticx8o5gAHoAr+
	 pMydhPYdegDGov6r6POixiJegX6HdHWqND8yZW3HdL6Y5hA3EXcPUTGZO5U8j1UMELdj/
	 XHMsWKbZfhISepktb8jxdqXfVLISYxz4ZwY7jTBuSSQn4ZuvlC6FoDcqeTrSI8OTtZq+M
	 aQj+gnRW8cffgjM8vsb8GxxWP7LNn0+qB4Zrx3UNn+kFlMJoWnltUpeBOqr4tLPPlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174548;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=iOfyjN58TivdwHrOUG3tP/HVQMqkTSdOfUBI7QotXgk=;
	b=ZFLoV/EIIVrhAcXGRRTHtTHKZjQBYdR9eUmI/zNRkoBhCPqY3a0pcvmO5/TAZ4C/t5V6
	 6n8Dpr2Ji0IGPm7jtpN9DGGjppSbnFcLm8ws8ErEQpqGlR+oKjsqlzBENcI4b8A3cwN17
	 oVTsQGDzar9PcCjQnrwc6a0Hwnbi5vjACfkzChHd0WBWTZVb4UE66CPjCH15gZKnG40lW
	 wD1hau4gDxbUPmM+WPhgj9tOGfsRumjtlSK04S6DrDcuCygayZT6SjPU3s0dUidMRxE3R
	 VLUeLIQmCvgxv//cFbBRSM78OQunihOwhsrI1q6BEyyCInvv2pZTI1uez/gsI+iXi0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q31xQS3R;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB787606A322;
	Wed,  2 Dec 2026 01:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB787606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q31xQS3R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iO
	fyjN58TivdwHrOUG3tP/HVQMqkTSdOfUBI7QotXgk=; b=Q31xQS3RbiGu69oidh
	B3Tw2DQa45sdY3W+YtwHMCHzG7x0P2GPmHycrYQTQwfne6skSSQ5G9A++a+jGBty
	iRV65lKfmONpxyJonTTtU1uGXH+nDZCZHrSRE/IpHS4KttSXp/QJWQlugpYme+Ct
	8mX8lbpgGpWMwD8sd3WidVNhY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD376Owcg9rCSiYJQ--.18561S3;
	Wed, 02 Dec 2026 09:21:54 +0800 (CST)
From: zhangshida2026@163.com
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangshida2026@163.com,
	Shida Zhang <zhangshida@kylinos.cn>
Subject: [PATCH v4 1/2] xfs: factor out a xfs_getfsmap_del_cursors helper
Date: Wed,  2 Dec 2026 09:21:51 +0800
Message-Id: <20261202012152.3846288-2-zhangshida2026@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202012152.3846288-1-zhangshida2026@163.com>
References: <20261202012152.3846288-1-zhangshida2026@163.com>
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
X-CM-TRANSID:PygvCgD376Owcg9rCSiYJQ--.18561S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFykWFW7Gr47tFykXw1rtFb_yoW8tF1fpr
	ZrJa4fKw4kKa1kWF18J34jqF4Svw4Fyw48Kr9xCa429w45Jr13J3sYqFyFkayqkr4rZrW5
	Xr98AF18Gw1SkaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEjXd7UUUUU=
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC6BJnc2sPcrKQPAAA3m

From: Shida Zhang <zhangshida@kylinos.cn>

The data and rt device getfsmap walkers open-code the same rmap btree
cursor deletion at group boundaries and at the end of the walk.  Fold
it into a helper in preparation for caching a refcount cursor across
the walk.

No functional change.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Shida Zhang <zhangshida@kylinos.cn>
---
 fs/xfs/xfs_fsmap.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/fs/xfs/xfs_fsmap.c b/fs/xfs/xfs_fsmap.c
index 041bb2105ec..6cef6f95026 100644
--- a/fs/xfs/xfs_fsmap.c
+++ b/fs/xfs/xfs_fsmap.c
@@ -202,6 +202,17 @@ xfs_getfsmap_dev_compare(
 	return d1->dev - d2->dev;
 }
 
+/* Delete the btree cursors used by a getfsmap group walk. */
+static void
+xfs_getfsmap_del_cursors(
+	struct xfs_btree_cur		*bt_cur,
+	int				error)
+{
+	if (bt_cur)
+		xfs_btree_del_cursor(bt_cur, error < 0 ?
+				XFS_BTREE_ERROR : XFS_BTREE_NOERROR);
+}
+
 /* Decide if this mapping is shared. */
 STATIC int
 xfs_getfsmap_is_shared(
@@ -545,7 +556,7 @@ __xfs_getfsmap_datadev(
 		}
 
 		if (bt_cur) {
-			xfs_btree_del_cursor(bt_cur, XFS_BTREE_NOERROR);
+			xfs_getfsmap_del_cursors(bt_cur, 0);
 			bt_cur = NULL;
 			xfs_trans_brelse(tp, info->agf_bp);
 			info->agf_bp = NULL;
@@ -585,9 +596,7 @@ __xfs_getfsmap_datadev(
 		info->group = NULL;
 	}
 
-	if (bt_cur)
-		xfs_btree_del_cursor(bt_cur, error < 0 ? XFS_BTREE_ERROR :
-							 XFS_BTREE_NOERROR);
+	xfs_getfsmap_del_cursors(bt_cur, error);
 	if (info->agf_bp) {
 		xfs_trans_brelse(tp, info->agf_bp);
 		info->agf_bp = NULL;
@@ -989,7 +998,7 @@ xfs_getfsmap_rtdev_rmapbt(
 			xfs_rtgroup_unlock(to_rtg(bt_cur->bc_group),
 					XFS_RTGLOCK_RMAP |
 					XFS_RTGLOCK_REFCOUNT);
-			xfs_btree_del_cursor(bt_cur, XFS_BTREE_NOERROR);
+			xfs_getfsmap_del_cursors(bt_cur, 0);
 			bt_cur = NULL;
 		}
 
@@ -1027,8 +1036,7 @@ xfs_getfsmap_rtdev_rmapbt(
 	if (bt_cur) {
 		xfs_rtgroup_unlock(to_rtg(bt_cur->bc_group),
 				XFS_RTGLOCK_RMAP | XFS_RTGLOCK_REFCOUNT);
-		xfs_btree_del_cursor(bt_cur, error < 0 ? XFS_BTREE_ERROR :
-							 XFS_BTREE_NOERROR);
+		xfs_getfsmap_del_cursors(bt_cur, error);
 	}
 
 	/* loop termination case */
-- 
2.34.1

