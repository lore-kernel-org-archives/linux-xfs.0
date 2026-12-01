Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111427;
	b=QmH8DLc0quJol+mdgtkQ2ucA0rPv+RDkXiOSxqfaFihS2LuXpmqx90VMdjdEnApkd1DS
	 J/qMCZj3DOVRaGGRzcga9g8kwMvG5lhXUtN8ynvr3AutO96XRUpMzY6fgFTEnDKpb7Im4
	 bBk8llyhvITwuSniWIaXIqq4L7O1q86ArykJslRv0C29YlrCcZaiDaiwI+EHXfP4enZbN
	 O7pE/XCpY9YSdhs+VfV9mIWw7FmGk6ta1buf1W6f7YApjw24WwX+3kEFbyeGbvVGXLYLp
	 TLauC5+8TTxT6qnUMMmaB34boLc07+B9Mxvg+J5aK321lVcZ5gk4EXyQt75/fTuiSzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111427;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=P7MA+gIfiY/TuVi4hs/vRyz8aFWmfFjZOeo850ER9yk=;
	b=PsKeMVoDUiwbbJBnzFz1UdqCg4pg3erMJYUPOK9HWbSH6vzGUZpVH7yPOQE036vCK3rw
	 +Bw+mnFerI+/8gNmjbvGWIbPEy4WE13VT5NjRvWYYIFNYjBFpEV6WBPuDq90JNEJINPSp
	 Jb1AmDoZmhfsvF96tfSaxgg7FoXBDBgHC48DNVsTXV0qkSFaKdPABYEqp4wYen46SefXP
	 WCRIDgD6yvsoLDLTLL/720Qofj8uH0mg7wzVstVyG6KuSIZyOBqv/zT6Yawd1CSRuPWXW
	 gwKUGK7d0hMrr5wg5dv+6gEIItGbJWeGmMrgmng40FJkF1ZLw1ICxlsB8WBS/eKSMPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=h5T5oIpp;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E8B606A332;
	Tue,  1 Dec 2026 07:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E8B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=h5T5oIpp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=P7
	MA+gIfiY/TuVi4hs/vRyz8aFWmfFjZOeo850ER9yk=; b=h5T5oIppXY6l3uYNjb
	RjLeYSQGgb4AkR0mLor2RqHzPxjCdhv9BFq3rdsuBLxg7NYQ0PDTgqkBrlk9Cw6+
	3mVq7Qax6tRLVVtcfs36sm3fZLs1oIWnOOLyUTidzqDQx/3phnkWU8K2F39SYoHb
	VGbyNrX4rsDLLtxhqtk9akbdI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3_7cbfA5rZzUfLQ--.2952S3;
	Tue, 01 Dec 2026 15:49:48 +0800 (CST)
From: zhangshida2026@163.com
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangshida2026@163.com,
	Shida Zhang <zhangshida@kylinos.cn>
Subject: [PATCH v3 1/2] xfs: factor out a xfs_getfsmap_del_cursors helper
Date: Tue,  1 Dec 2026 15:49:46 +0800
Message-Id: <20261201074947.3338021-2-zhangshida2026@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201074947.3338021-1-zhangshida2026@163.com>
References: <20261201074947.3338021-1-zhangshida2026@163.com>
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
X-CM-TRANSID:_____wD3_7cbfA5rZzUfLQ--.2952S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFykWFW7Gr47tFykXw1rtFb_yoW8tF1fpr
	ZrJayfKw4kKan7WF18J34jqF4Svw4Fyw48Kr9xCa429w45Jr13J3sYqFyFkayDCr4rZrW5
	Xr98AF18Gw1SkaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEj2M7UUUUU=
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC6ByEkGsOfBx4uAAA3l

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
index 041bb2105ec..fe9093c0987 100644
--- a/fs/xfs/xfs_fsmap.c
+++ b/fs/xfs/xfs_fsmap.c
@@ -202,6 +202,17 @@ xfs_getfsmap_dev_compare(
 	return d1->dev - d2->dev;
 }
 
+/* Delete the btree cursors used by a getfsmap group walk. */
+static void
+xfs_getfsmap_del_cursors(
+	struct xfs_btree_cur	*bt_cur,
+	int			error)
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

