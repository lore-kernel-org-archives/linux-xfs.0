Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603220;
	b=K4Asl3JKXWLKQutWfg1YmV9qkMIG/2468Ij2iuQWWE2Pc8uHbRiK6ad0AUuZ0eVKA2Ja
	 IDSDOjU1T4voUUSrbWb1QhHXuvHk6EwHl26AzAAmK3z9MWSyNmgHNY7WVcG7yGKlI+haJ
	 Cq/90OdAZFLWA7EAd+KoC+W2ADaaCI8tMrzuJqvhn+6Jh+wUvPxYJCTwhc+vwtnKH6RIS
	 eMzaDr4H4/LbF31mY4xiCi1Vhq7ASyQWD0TBvyV5biuP2FNXN7ghdoa0sCQAxijpPpMof
	 kPBDITDSorkBfNdvAPS7YJd2D9IT0XvHFmQ1lwtlYWw38GecFtXid0XxYc2WV+gc+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603220;
	h=DMARC-Filter:Received:Received:Received:X-MD-Sfrom:X-MD-SrcIP:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=fvOXFvSfyh3i8N1SaPeuUjzTJRKSKxOmw6N+7yddcLA=;
	b=vnv03btbSqOqmPPRpqwZDw7gfvk/PxrbbTMjlRspB7ajRE2D6Fkc5sEBh3vkhw2vphc7
	 VwoTlWB7zo5VngHhGsmxOniaoHL4hY3FmRDz1MtOv2Q/SyPDV0wqMqwJ6IXszEu0fnQE/
	 VxTwsur8Hy9+VDKciKSYQt2UUp/FlNRnKpwKxtQ8Ut7g6KUH2GiMjw1xbMDFNZ7vzn2aW
	 nm9OLmlDjvDVsheizaBsfkJcCDVRszsT5e/uHLfsC6y4QVuQC37+Nj7D2tPU9ajXHJfMW
	 L6bsVMtXXPBR75DKUdH0E7yZ+gRmkt7qJzbmh7YXQzUiuOkH8JO7PaAh5016xSQwPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=UY4nE09E;
	arc=none smtp.remote-ip=111.202.70.124
Received: from mx9.didiglobal.com (mx9.didiglobal.com [111.202.70.124])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 5C6EF606A32E
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 14:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6EF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=UY4nE09E
Received: from mail.didiglobal.com (unknown [10.79.71.38])
	by mx9.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id 7D04519D8D6DB1;
	Fri, 18 Dec 2026 22:13:22 +0800 (CST)
Received: from BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) by
 BJ03-ACTMBX-02.didichuxing.com (10.79.71.38) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 18 Dec 2026 22:13:21 +0800
Received: from localhost.localdomain (10.79.65.101) by
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Fri, 18 Dec 2026 22:13:21 +0800
X-MD-Sfrom: daikunhai@didiglobal.com
X-MD-SrcIP: 10.79.71.38
From: Kunhai Dai <daikunhai@didiglobal.com>
To: Carlos Maiolino <cem@kernel.org>
CC: <linux-xfs@vger.kernel.org>, Brian Foster <bfoster@redhat.com>, "Dave
 Chinner" <dchinner@redhat.com>
Subject: [PATCH v2 1/2] xfs: handle errors on read-only remounts
Date: Fri, 18 Dec 2026 22:12:47 +0800
Message-ID: <20261218141248.69851-2-daikunhai@didiglobal.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218141248.69851-1-daikunhai@didiglobal.com>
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
Content-Type: text/plain
X-ClientProxiedBy: BJ03-PUBMBX-01.didichuxing.com (10.79.71.11) To
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=didiglobal.com;
	s=2026; t=1797603204;
	bh=fvOXFvSfyh3i8N1SaPeuUjzTJRKSKxOmw6N+7yddcLA=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=UY4nE09Elt6Jdt/JE2Y/HTjwAcomV7Tv2aUDB3BasDOYmomHeO9b5DCieZu8JBguw
	 blRQv9HAQG17CfHCweu90ANxNNHm2drK1j7dP76eGkDj6T/bx4cGCQTYfv/KA9BLH6
	 At/ZY5e58deWCQmrbGAnEBg4P5MXGf4W9DsUGUeg=

On a forced read-only remount, reconfigure_super() sets SB_RDONLY
even if XFS returns an error.  If sync_filesystem() fails while XFS
is still running, the background workers can keep running and XFS
still considers the filesystem writable.  A failure of the subsequent
blockgc scan shuts down XFS but skips the rest of the transition.

Pass SB_FORCE down to xfs_remount_ro().  On a forced remount, shut
down a live filesystem if either sync or cleanup fails.  Skip the
scan on a sync error.  In both cases, finish stopping the workers
and switch XFS to read-only mode.

An ordinary remount can still be aborted.  Return sync errors before
stopping blockgc.  If cleanup fails on a live filesystem, restart
blockgc and return the error so that the VFS cancels the remount.
This also allows a subsequent change to make the scan killable.

Link: https://lore.kernel.org/linux-xfs/ayKSCOBRR5wUOyOc@bfoster/
Signed-off-by: Kunhai Dai <daikunhai@didiglobal.com>
---
In UML on v7.4-rc6 with the prerequisite from the cover letter,
injecting EIO during a forced remount reproduced the VFS warning.
Before this patch the VFS switched to read-only while the XFS
read-only flag stayed clear.  A sync error left both workers enabled.
A scan error shut down XFS but left inodegc enabled.

With this patch both cases completed the transition.  After ordinary
remount failures, writes, fsync and subsequent remounts succeeded.

I used SHUTDOWN_FORCE_UMOUNT here because a failed cleanup does not
imply corruption.  This also logs "User initiated shutdown received."
and "Metadata I/O Error" even when neither describes the cause.
Is there a better way to report this shutdown?

 fs/xfs/xfs_super.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index ff249da7c149..27afbd6061be 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -2124,7 +2124,8 @@ xfs_remount_rw(
 
 static int
 xfs_remount_ro(
-	struct xfs_mount	*mp)
+	struct xfs_mount	*mp,
+	bool			force)
 {
 	struct xfs_icwalk	icw = {
 		.icw_flags	= XFS_ICWALK_FLAG_SYNC,
@@ -2136,7 +2137,7 @@ xfs_remount_ro(
 	 * one the flush itself caused, but going read-only still has to work.
 	 */
 	error = sync_filesystem(mp->m_super);
-	if (error && !xfs_is_shutdown(mp))
+	if (error && !force && !xfs_is_shutdown(mp))
 		return error;
 
 	/*
@@ -2151,15 +2152,25 @@ xfs_remount_ro(
 	 * cleanups during reclaim on a read-only mount.  We must process every
 	 * cached inode, so this requires a synchronous cache scan.
 	 */
-	error = xfs_blockgc_free_space(mp, &icw);
+	if (!error) {
+		error = xfs_blockgc_free_space(mp, &icw);
+		if (error && !force && !xfs_is_shutdown(mp)) {
+			xfs_blockgc_start(mp);
+			return error;
+		}
+	}
+
+	/*
+	 * The VFS sets SB_RDONLY even if a forced remount fails.  Shut down
+	 * the filesystem if we couldn't sync it or finish the cleanup.
+	 */
 	if (error && !xfs_is_shutdown(mp)) {
-		xfs_force_shutdown(mp, SHUTDOWN_CORRUPT_INCORE);
-		return error;
+		xfs_warn(mp, "Error %d during forced read-only remount", error);
+		xfs_force_shutdown(mp, SHUTDOWN_FORCE_UMOUNT);
 	}
 
 	/*
-	 * Stop the inodegc background worker.  xfs_fs_reconfigure already
-	 * flushed all pending inodegc work when it sync'd the filesystem.
+	 * Drain pending inactivations and stop the inodegc workers.
 	 * The VFS holds s_umount, so we know that inodes cannot enter
 	 * xfs_fs_destroy_inode during a remount operation.  In readonly mode
 	 * we send inodes straight to reclaim, so no inodes will be queued.
@@ -2260,7 +2271,7 @@ xfs_fs_reconfigure(
 
 	/* rw -> ro */
 	if (!xfs_is_readonly(mp) && (flags & SB_RDONLY)) {
-		error = xfs_remount_ro(mp);
+		error = xfs_remount_ro(mp, flags & SB_FORCE);
 		if (error)
 			return error;
 	}
