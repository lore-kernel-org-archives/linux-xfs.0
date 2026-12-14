Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229465;
	b=Mj8KWOoiMZgaqPTxxf4N2ujxmt9gd6qjWiVENxiJIA5wnZu+M67uyLzYpDAUgW5tmhUN
	 82dAPayJMGZn/cIHKmNFMKxlJwd1BQeCJaEpRLl/bpJpk+oIqsIFyX4qFIrCCnkA4Wvve
	 nFZdLfKw76u0lwuq/ieaSjIraWbxoVnVjBS6eXXFYvCHCBLFRBzmd9zS812HNQ1CsytmZ
	 6nOlZ0zzDqeet10+gyAi7l1Y1u1bYj5pWW7gkU+0W7H9Cj0QPDixkxpjtnweBCPEh8kek
	 C2u1h23lmf3jFWgBV4yxvzO7g4xPI2kaO9AOhgbUSe+A/TM5gIp9ZE/wHKChCyPWkNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229465;
	h=DMARC-Filter:Received:Received:Received:X-MD-Sfrom:X-MD-SrcIP:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=L+Kp5GexmtYnM93KnsStAniBiA05ZqNomWt8uVN3Ff4=;
	b=ukoBwxMh/hWa3WYoBTdK9XFG7I0jjbv7yvQE7YUMyJIxAJy9XP6U//orfy576TmUr+AF
	 pCUUXNIrDVuKq4geYGeN5mEjF0GP+HT3Sl+0C5FSKGlQLQeKRLaJMnYoTRPqz/Ii8jFBS
	 kgcsmVeFRpkf5uc85P6xnOxd/eksa0Uet6bNeovNyCsyWkDQGuGgH0r/W/gVnGatVu1lw
	 +FQgiHMnC6yFGeIivJEso9RqmLwrniyQQjBAmsaxK3DJLmAm8nGIB3Xv9TJel71+rZd5u
	 95zJOlQbHFj+Jmf1Ox7GzfHuPPQ82wAGKjEfGeCaBd06n9+eyuL5JJh0ABgNi4/mvYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=qVQzyqfU;
	arc=none smtp.remote-ip=111.202.70.125
Received: from mx10.didiglobal.com (mx10.didiglobal.com [111.202.70.125])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 40F3F606A32C
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 06:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F3F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=qVQzyqfU
Received: from mail.didiglobal.com (unknown [10.79.64.21])
	by mx10.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id 10BC318A4EFAF3;
	Mon, 14 Dec 2026 14:24:04 +0800 (CST)
Received: from BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) by
 BJ01-ACTMBX-02.didichuxing.com (10.79.64.21) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Mon, 14 Dec 2026 14:24:03 +0800
Received: from localhost.localdomain (10.79.65.101) by
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Mon, 14 Dec 2026 14:24:02 +0800
X-MD-Sfrom: daikunhai@didiglobal.com
X-MD-SrcIP: 10.79.64.21
From: Kunhai Dai <daikunhai@didiglobal.com>
To: Carlos Maiolino <cem@kernel.org>
CC: <linux-xfs@vger.kernel.org>, Brian Foster <bfoster@redhat.com>, "Dave
 Chinner" <dchinner@redhat.com>
Subject: [PATCH] xfs: make synchronous blockgc walks killable
Date: Mon, 14 Dec 2026 14:23:41 +0800
Message-ID: <20261214062341.30489-1-daikunhai@didiglobal.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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
	s=2026; t=1797229447;
	bh=L+Kp5GexmtYnM93KnsStAniBiA05ZqNomWt8uVN3Ff4=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=qVQzyqfUzlAQjAUE6efnLG3CC/DHujaC/IGDq8Wll6lZ6VTyNoVuElBmX+17BU/Hz
	 gueQc7R5dBPWlZ45SbJrZHvj7FygeFQr3qMDyIlBZxEtyZxswilvHr2TdAS02Hj+gL
	 GQYPlf/W3wKWK1i8GXGWs9Uq3xjq0c3RZ6acKYGw=

A synchronous blockgc walk retries an entire allocation group if it
cannot acquire the IOLOCK or MMAPLOCK of even one eligible inode.
Under sustained contention, every pass can skip an inode. The caller
then keeps retrying without checking for fatal signals.

On container hosts running overlayfs over XFS with project quotas,
hundreds of buffered writers remained in this loop for days despite
SIGKILL. Freeing quota did not help because the writers could not
return from the scan to retry the write. They held overlayfs inode
locks and blocked PID namespace teardown.

Let buffered write reclaim and synchronous XFS_IOC_FREE_EOFBLOCKS
requests opt into killable walks. Check for a fatal signal before
taking references to each batch, including after a killable retry
delay. Preserve an earlier corruption error if a signal is pending.
On EINTR, drop the per-AG reference and skip the buffered write retry.

Keep the synchronous walk for a read-only remount uninterruptible.
It must finish cleaning up preallocations before the remount can
proceed.

Fixes: dc06f398f000 ("xfs: run an eofblocks scan on ENOSPC/EDQUOT")
Signed-off-by: Kunhai Dai <daikunhai@didiglobal.com>
---
Tested on v7.4-rc6 under User-Mode Linux (ARCH=um), with and without
this patch. In both kernels, a test-only change made
xfs_inode_free_eofblocks() return -EAGAIN for the test task on every
pass after xfs_icwalk_match() succeeded.

The test created a file with speculative preallocation on XFS mounted
with allocsize=1m. A child issued XFS_IOC_FREE_EOFBLOCKS with
XFS_EOF_FLAGS_SYNC. The parent sent SIGKILL two seconds later.

Without the patch, the child was still retrying 11 seconds into the
test. With the patch, xfs_icwalk_ag() returned -EINTR and waitpid()
confirmed that SIGKILL terminated the child.

Both kernels passed generic/224, xfs/014, xfs/420, xfs/421 and xfs/440.
Remounting read-only and then read-write succeeded on both kernels.

Codex assisted with the signal and error paths and the commit message.

 fs/xfs/xfs_file.c   | 11 ++++++++---
 fs/xfs/xfs_icache.c | 18 +++++++++++++++---
 fs/xfs/xfs_icache.h |  3 +++
 fs/xfs/xfs_ioctl.c  |  3 ++-
 4 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f7e474161c22..ed3aac8b9a33 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1073,7 +1073,10 @@ xfs_file_buffered_write(
 	 */
 	if (ret == -EDQUOT && !cleared_space) {
 		xfs_iunlock(ip, iolock);
-		xfs_blockgc_free_quota(ip, XFS_ICWALK_FLAG_SYNC);
+		ret = xfs_blockgc_free_quota(ip, XFS_ICWALK_FLAG_SYNC |
+				XFS_ICWALK_FLAG_KILLABLE);
+		if (ret == -EINTR)
+			return ret;
 		cleared_space = true;
 		goto write_retry;
 	} else if (ret == -ENOSPC && !cleared_space) {
@@ -1083,8 +1086,10 @@ xfs_file_buffered_write(
 		xfs_flush_inodes(ip->i_mount);
 
 		xfs_iunlock(ip, iolock);
-		icw.icw_flags = XFS_ICWALK_FLAG_SYNC;
-		xfs_blockgc_free_space(ip->i_mount, &icw);
+		icw.icw_flags = XFS_ICWALK_FLAG_SYNC | XFS_ICWALK_FLAG_KILLABLE;
+		ret = xfs_blockgc_free_space(ip->i_mount, &icw);
+		if (ret == -EINTR)
+			return ret;
 		goto write_retry;
 	}
 
diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
index de8be344e987..531b8b0ffde0 100644
--- a/fs/xfs/xfs_icache.c
+++ b/fs/xfs/xfs_icache.c
@@ -66,7 +66,8 @@ static int xfs_icwalk_ag(struct xfs_perag *pag,
 
 #define XFS_ICWALK_PRIVATE_FLAGS	(XFS_ICWALK_FLAG_SCAN_LIMIT | \
 					 XFS_ICWALK_FLAG_RECLAIM_SICK | \
-					 XFS_ICWALK_FLAG_UNION)
+					 XFS_ICWALK_FLAG_UNION | \
+					 XFS_ICWALK_FLAG_KILLABLE)
 
 /* Marks for the perag xarray */
 #define XFS_PERAG_RECLAIM_MARK	XA_MARK_0
@@ -1752,9 +1753,11 @@ xfs_icwalk_ag(
 	uint32_t		first_index;
 	int			last_error = 0;
 	int			skipped;
+	bool			killable;
 	bool			done;
 	int			nr_found;
 
+	killable = icw && (icw->icw_flags & XFS_ICWALK_FLAG_KILLABLE);
 restart:
 	done = false;
 	skipped = 0;
@@ -1768,6 +1771,12 @@ xfs_icwalk_ag(
 		int		error = 0;
 		int		i;
 
+		if (killable && fatal_signal_pending(current)) {
+			if (last_error == -EFSCORRUPTED)
+				return last_error;
+			return -EINTR;
+		}
+
 		rcu_read_lock();
 
 		nr_found = radix_tree_gang_lookup_tag(&pag->pag_ici_root,
@@ -1844,7 +1853,10 @@ xfs_icwalk_ag(
 	}
 
 	if (skipped) {
-		delay(1);
+		if (killable)
+			schedule_timeout_killable(1);
+		else
+			delay(1);
 		goto restart;
 	}
 	return last_error;
@@ -1865,7 +1877,7 @@ xfs_icwalk(
 		error = xfs_icwalk_ag(pag, goal, icw);
 		if (error) {
 			last_error = error;
-			if (error == -EFSCORRUPTED) {
+			if (error == -EFSCORRUPTED || error == -EINTR) {
 				xfs_perag_rele(pag);
 				break;
 			}
diff --git a/fs/xfs/xfs_icache.h b/fs/xfs/xfs_icache.h
index 905944dafbe5..20b7b6836602 100644
--- a/fs/xfs/xfs_icache.h
+++ b/fs/xfs/xfs_icache.h
@@ -31,6 +31,9 @@ struct xfs_icwalk {
 					 XFS_ICWALK_FLAG_PRID | \
 					 XFS_ICWALK_FLAG_MINFILESIZE)
 
+/* Internal flag for walks that can stop on a fatal signal. */
+#define XFS_ICWALK_FLAG_KILLABLE		BIT(25)
+
 /*
  * Flags for xfs_iget()
  */
diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36dadf95..b360b4ac8e45 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -1169,7 +1169,8 @@ xfs_fs_eofblocks_from_user(
 
 	dst->icw_flags = 0;
 	if (src->eof_flags & XFS_EOF_FLAGS_SYNC)
-		dst->icw_flags |= XFS_ICWALK_FLAG_SYNC;
+		dst->icw_flags |= XFS_ICWALK_FLAG_SYNC |
+				  XFS_ICWALK_FLAG_KILLABLE;
 	if (src->eof_flags & XFS_EOF_FLAGS_UID)
 		dst->icw_flags |= XFS_ICWALK_FLAG_UID;
 	if (src->eof_flags & XFS_EOF_FLAGS_GID)

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
