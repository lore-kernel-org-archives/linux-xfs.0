Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087608;
	b=Kpo0CpN2DaU3vjEtQtkZoNcsvX3QkfcgcJmEw73P5ddYVVyXDeFKwKNa0XwonJbrQJKx
	 JyOa4OkE02q2E/9aSLKbJMqywjSbznutb5cjPdcdTZ6l8a3OhGyaFUL/Bmm4XM1ckeoWF
	 S0/eRwP356FJYb48my6iggeYeky5C+p3uFVHwbK5opQEJXPq3/LCO4DUg0vnGWuoH5lsS
	 HYPzh9FqziNW2M2jMNx+/4IbMOn7Dfxy+S5C5f2DmX8+lsDDo11jFTenzoWxhoCwfQFyy
	 By5oJ1WmET5/AAPAb4gNrIrsIwalwuwIFjLCEe3daVkS8VqjaugU478+6nxw/Vt8pUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087608;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4lKpTSbz87kCLeGc1J6YTJQBA2z0O3qv3MEvrFnr5lo=;
	b=NhAJ8yDpsTl8m5XE6oydIwj1R8SQIKiWqtdiTo9a6SYw/uhDa8MoS/6t7AYwYUzPn1ZI
	 0RfP3SDhRdw0u24oK+PpcCIQi7eJ/WmJ58J1C/33aorYtcmyB+YZLT9okAz0b/ZXEkHEv
	 TjgCJCn3/4SDN3Sr6zulR52UvYW20AWqzrptV/aLmcVVFexCFxUcPIP28PYI5mx9R/QEA
	 dJFh/vtKz98s3zAtm4pRqIyxCqqCbnIjJdPzvgBU8avhxaYCetyw28Wtxttls5iJ+8vM6
	 7upCGrMltdoIHQ9/QdU2NvBX2wH87r+pJD5opqw+bxqCtQf3CGio30quq+O/vDikUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wsAHDBqJ;
	arc=none smtp.remote-ip=203.205.221.231
Received: from out203-205-221-231.mail.qq.com (out203-205-221-231.mail.qq.com [203.205.221.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C949606A31A;
	Thu, 24 Dec 2026 04:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C949606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wsAHDBqJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798087603; bh=4lKpTSbz87kCLeGc1J6YTJQBA2z0O3qv3MEvrFnr5lo=;
	h=From:To:Cc:Subject:Date;
	b=wsAHDBqJ13UGId/sCVXi4B7+Q/TQl0jI6WM07l2wqcjzpvA1wesdDCzWxxsFa4ybm
	 mchNdCAFY7epIDo/abS7J4iVbH06DpMsZbku++909qXzhqsNlD4ySvD+BflXjQ9sgg
	 4McO4acFJO8oGNr7RKQQ1yqEudVsmKoi9J6zc7dY=
Received: from localhost.localdomain ([14.116.239.37])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BA925EF3; Thu, 24 Dec 2026 12:46:41 +0800
X-QQ-mid: xmsmtpt1798087601tz81az3qd
Message-ID: <tencent_22A34DB957BD16B884900ED9ED0369D33207@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uRaHsZvmz/tR2cYyWSZjdPXiWOpz3DiNQ/xItgMbGn/Rim1CteI
	 Eo3HHYugI/Jgl+bRn+GAgwXKaEYuIDPua1EeFg3aYFsWBFKSCBkbU4ONNt1jQEtOn8VZeE0955UI
	 MFCQDJWbMKcCkT9BBpbX/nAjD8OV95xeu4rnY8iTe9ezCO+XorMdCZvuFxfGP83UWtby1+iQ+uV0
	 uhoiDKeg3HGjCIIwpJNVnrRC/zFUt2AO0i+Blv6AfKqiqHora9W3HrW2LYe3yJkuPlcwU5x+3Gca
	 OBpb9MWNW/kgIN80bG7ceVJiKxeXu9TL4P3lrddjTLAQFeitOTBgM4T9WjIayPKcUeQiMCdeomDN
	 cCMdHXYKi3Ig2TMiDrue5IKSaHrhuSBEr1kJ1U4DMfjP5iWMQpVT9l37smyMOeT4GjwCDA1JlNNa
	 7vhu0ia+YN1pa4LKbD0JzuDswjENqP4EqvjlZT91sE9a1/W0SdE5IF7gVCvkZUdagAXrEXvYpnL1
	 bcrm3Smh2PzQokANDN+sp2Z+txStmHT3Hcoe7K7UTxMc+R6zz80IH9iVQwRZ5N+61QXEl3g0CwF/
	 Pdv9tXmWhZrvbcXdp0zCuNvg98T0l3sFI+j9aJy03YAUqBFMBGJe3Nb060fBxLSyC9sIgTZo7cpk
	 Jc/wkh8ZFidenCPPN/AnfVtlaOUqukjbI/0xcbAqit2eKEft6GCcXSJcOlfXxcVRP7FBCYKv/311
	 PMUkPhvbwLO73kEYtpCZ+6INkkQhLYZ29kT+GhcEcNu6raKFcs8s70r6cqAGHjM3YEujYkWN6Cjg
	 F2DFz1/JTxYuI87UapplcVwBWAazxr/yurxtjm5T40VM3RPEI5kedaxbvWDiSiGhExyZizdliaXs
	 yS02jwtJvdD5MQSV2LPy+pE+XzHIC9zL97PST8JKTTdGROLCIDKOLvgquY5pSkC6rT0xqeYLT+AA
	 7iwTM5awJAYt7seoZEctdwP6wKkdBKuwgyIJuq+wEedlz23dblTbb/e7teKqalVANTAFxWLHifil
	 k6ezoUROfbBYnyWFbz3ASFgYKRTymJmuuvZ3LzXw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: MingTao Huang <1037827920@qq.com>
To: Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Dave Chinner <dchinner@redhat.com>
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	MingTao Huang <mintaohuang@tencent.com>
Subject: [PATCH] xfs: bound the blockgc scan on buffered write ENOSPC/EDQUOT
Date: Thu, 24 Dec 2026 12:46:34 +0800
X-OQ-MSGID: <20261224044634.2753812-1-1037827920@qq.com>
X-Mailer: git-send-email 2.43.7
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

From: MingTao Huang <mintaohuang@tencent.com>

When a buffered write fails with ENOSPC or EDQUOT,
xfs_file_buffered_write() runs a synchronous blockgc scan before retrying
the write once. The scan runs inside ksys_write(), which holds the file's
f_pos_lock for the whole call.

xfs_icwalk_ag() restarts the AG walk whenever an inode could not be
processed:

	if (skipped) {
		delay(1);
		goto restart;
	}

In sync mode, xfs_inode_free_eofblocks() returns -EAGAIN and keeps the
BLOCKGC tag whenever xfs_ilock_nowait(XFS_IOLOCK_EXCL) fails. If another
task keeps the inode's IOLOCK_SHARED held, e.g. a FIEMAP loop, every pass
skips the same inode and the scan never returns. The writer spins in D
state forever, and every other writer of the same struct file blocks on
f_pos_lock in fdget_pos() until khungtaskd fires.

This was hit in a stress run with stress-ng --fiemap on a full root
filesystem. It reproduces on a 1 GiB loop-mounted XFS:

  1. Create a file with 8192 extents and post-EOF speculative
     preallocation, so that it carries the BLOCKGC tag, and keep it open.
  2. Run 4 threads that loop FS_IOC_FIEMAP on that file, which keeps its
     IOLOCK_SHARED held.
  3. Run 2 threads that share one fd on another file and write until the
     filesystem is full.

Once the filesystem is full, one writer loops in xfs_icwalk_ag() and the
other blocks on f_pos_lock in fdget_pos(). khungtaskd reports the blocked
writer once hung_task_timeout_secs expires. The looping writer is not
reported, because delay(1) keeps it context switching. Stopping the
FIEMAP threads lets both writes fail with ENOSPC immediately.

Add a private icwalk flag, XFS_ICWALK_FLAG_WRITE_BOUNDED, and pass it
only from the buffered write ENOSPC and EDQUOT branches. When it is set
and a whole pass processed no inode, xfs_icwalk_ag() returns -EAGAIN
instead of restarting. The tags stay set for the background blockgc
worker, and the retried write fails with ENOSPC or EDQUOT instead of
blocking.

remount-ro and XFS_IOC_FREE_EOFBLOCKS still need to revisit every
skipped inode (see commit 089558bc7ba7 ("xfs: remove all COW fork
extents when remounting readonly")), so they do not pass the flag and
keep the unlimited restart. Non-sync scans never return -EAGAIN and are
unaffected.

Signed-off-by: MingTao Huang <mintaohuang@tencent.com>
---
 fs/xfs/xfs_file.c   |  6 ++++--
 fs/xfs/xfs_icache.c | 17 ++++++++++++++++-
 fs/xfs/xfs_icache.h |  9 +++++++++
 3 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index ae97e261b6295..7c96e40f6f2ea 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1072,7 +1072,8 @@ xfs_file_buffered_write(
 	 */
 	if (ret == -EDQUOT && !cleared_space) {
 		xfs_iunlock(ip, iolock);
-		xfs_blockgc_free_quota(ip, XFS_ICWALK_FLAG_SYNC);
+		xfs_blockgc_free_quota(ip, XFS_ICWALK_FLAG_SYNC |
+				XFS_ICWALK_FLAG_WRITE_BOUNDED);
 		cleared_space = true;
 		goto write_retry;
 	} else if (ret == -ENOSPC && !cleared_space) {
@@ -1082,7 +1083,8 @@ xfs_file_buffered_write(
 		xfs_flush_inodes(ip->i_mount);
 
 		xfs_iunlock(ip, iolock);
-		icw.icw_flags = XFS_ICWALK_FLAG_SYNC;
+		icw.icw_flags = XFS_ICWALK_FLAG_SYNC |
+				XFS_ICWALK_FLAG_WRITE_BOUNDED;
 		xfs_blockgc_free_space(ip->i_mount, &icw);
 		goto write_retry;
 	}
diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
index de8be344e987d..516dfe9d282c0 100644
--- a/fs/xfs/xfs_icache.c
+++ b/fs/xfs/xfs_icache.c
@@ -66,7 +66,8 @@ static int xfs_icwalk_ag(struct xfs_perag *pag,
 
 #define XFS_ICWALK_PRIVATE_FLAGS	(XFS_ICWALK_FLAG_SCAN_LIMIT | \
 					 XFS_ICWALK_FLAG_RECLAIM_SICK | \
-					 XFS_ICWALK_FLAG_UNION)
+					 XFS_ICWALK_FLAG_UNION | \
+					 XFS_ICWALK_FLAG_WRITE_BOUNDED)
 
 /* Marks for the perag xarray */
 #define XFS_PERAG_RECLAIM_MARK	XA_MARK_0
@@ -1752,12 +1753,14 @@ xfs_icwalk_ag(
 	uint32_t		first_index;
 	int			last_error = 0;
 	int			skipped;
+	int			processed;
 	bool			done;
 	int			nr_found;
 
 restart:
 	done = false;
 	skipped = 0;
+	processed = 0;
 	if (goal == XFS_ICWALK_RECLAIM)
 		first_index = READ_ONCE(pag->pag_ici_reclaim_cursor);
 	else
@@ -1820,6 +1823,7 @@ xfs_icwalk_ag(
 				skipped++;
 				continue;
 			}
+			processed++;
 			if (error && last_error != -EFSCORRUPTED)
 				last_error = error;
 		}
@@ -1844,6 +1848,17 @@ xfs_icwalk_ag(
 	}
 
 	if (skipped) {
+		/*
+		 * Bounded callers must never spin here: an inode whose iolock
+		 * is held by a long-lived reader would otherwise keep us in
+		 * this loop forever.  If a whole pass made no progress at all,
+		 * give up and leave the tags in place so that the background
+		 * blockgc worker retries later.  The write(2) then fails with
+		 * ENOSPC or EDQUOT instead of blocking.
+		 */
+		if (icw && (icw->icw_flags & XFS_ICWALK_FLAG_WRITE_BOUNDED) &&
+		    !processed)
+			return -EAGAIN;
 		delay(1);
 		goto restart;
 	}
diff --git a/fs/xfs/xfs_icache.h b/fs/xfs/xfs_icache.h
index 905944dafbe53..2e0807871a586 100644
--- a/fs/xfs/xfs_icache.h
+++ b/fs/xfs/xfs_icache.h
@@ -31,6 +31,15 @@ struct xfs_icwalk {
 					 XFS_ICWALK_FLAG_PRID | \
 					 XFS_ICWALK_FLAG_MINFILESIZE)
 
+/*
+ * Internal flag for callers that already hold a lock which must not be held
+ * across an unbounded wait (e.g. the file's f_pos_lock in the buffered write
+ * ENOSPC/EDQUOT paths).  When set, xfs_icwalk_ag() stops restarting the scan
+ * as soon as a whole pass failed to process any inode, leaving the tags set
+ * for the background blockgc worker.  Never set from userspace.
+ */
+#define XFS_ICWALK_FLAG_WRITE_BOUNDED	(1U << 25)
+
 /*
  * Flags for xfs_iget()
  */

-- 
2.43.7

