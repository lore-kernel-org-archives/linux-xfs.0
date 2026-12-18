Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603211;
	b=hOHNjaCWi3PqVnv/DbGh8kF+HiamjxIcJnTZemklMWQN7rsO+wSyJp0FHzl/pTvZfcfp
	 YGdbGkQl1+srtv8ZJV7W+58UlpW1IeyMWY8Or0DE/qZchbg0iNtNjtMncsaBFQzFz96oO
	 LB+tCDwdsCsO4uHbv4OSx18bfiLWMUcVEg3O3I9ifJmkaCUFI9M1dUQOM3Z0GcNGqD9vk
	 SQu8oilgy9zOMFlMnLlmewbnv/sy4T94rXht/hNr3b575rjR6LyW2EM25zupJPoFPr1e/
	 aYNn/GFTqGgRH9gd41KfROhAAWGOf7TRPgM1XNYuUJPJ448VtW/sYCeaeFVnBKwRM/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603211;
	h=DMARC-Filter:Received:Received:Received:X-MD-Sfrom:X-MD-SrcIP:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=lx008gpaI0pLjdH9QVdfKnYHjle2IwOp9VLtCw3V5Ck=;
	b=Cb6WeIOslO4fcb/HaOkfNLO9Fl8mn+QEXSjak9CaOlU+uWodSm5BGHiC9jckTQPTfxR5
	 HKYA6gJldULBreyWNMaqnrYj7jRjWaRnIBynAVpdbr3e+iSqmJ/7y3WGbUJpmNgIho37m
	 kCCaYT6u7fE3lGso72CJW/tk/zeLcY3MffdaCF0hqwpn/2ERKyr3BPtNChvPu1ODKrJms
	 gInaXCwbZl35iJcZ4JXVqRDugI3JUq0vkAxn8wTYhmU7tHNMQkg55dq/ag3vgOTdvuCVl
	 /ziRuYWyC9x57nco/K16gWrhgKJfLySyp2A/B1xahE5EtA/u6prEJfzqOV3FBUc0m3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=HIoVeydX;
	arc=none smtp.remote-ip=111.202.70.125
Received: from mx10.didiglobal.com (mx10.didiglobal.com [111.202.70.125])
	by smtp.subspace.kernel.org (Postfix) with SMTP id CB993606A337
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 14:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB993606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=HIoVeydX
Received: from mail.didiglobal.com (unknown [10.79.65.19])
	by mx10.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id A131718804EA78;
	Fri, 18 Dec 2026 22:13:26 +0800 (CST)
Received: from BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) by
 BJ02-ACTMBX-01.didichuxing.com (10.79.65.19) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 18 Dec 2026 22:13:26 +0800
Received: from localhost.localdomain (10.79.65.101) by
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Fri, 18 Dec 2026 22:13:25 +0800
X-MD-Sfrom: daikunhai@didiglobal.com
X-MD-SrcIP: 10.79.65.19
From: Kunhai Dai <daikunhai@didiglobal.com>
To: Carlos Maiolino <cem@kernel.org>
CC: <linux-xfs@vger.kernel.org>, Brian Foster <bfoster@redhat.com>, "Dave
 Chinner" <dchinner@redhat.com>
Subject: [PATCH v2 2/2] xfs: make synchronous blockgc walks killable
Date: Fri, 18 Dec 2026 22:12:48 +0800
Message-ID: <20261218141248.69851-3-daikunhai@didiglobal.com>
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
	s=2026; t=1797603208;
	bh=lx008gpaI0pLjdH9QVdfKnYHjle2IwOp9VLtCw3V5Ck=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=HIoVeydXCLjEFgSDR+j2hSp6MB1qbocqIB1f8kGPIaefI7GRMpRYYZYu4h+SJG7C5
	 O+HnIHYQ5mhNfcyAP1UPTlo0e8GOPVEK9Yvny/kbpJnV5DQN+2IEvlRjZJNe7H7ngj
	 EfdJgyPgwImZk4S2yFRi/krIXsWvnDwTzUfzYbFI=

A synchronous blockgc walk retries an entire allocation group if it
cannot acquire the IOLOCK or MMAPLOCK of even one eligible inode.
Under sustained contention, every pass can skip an inode.  The caller
then keeps retrying without checking for fatal signals.

On container hosts running overlayfs over XFS with project quotas,
hundreds of buffered writers remained in this loop for days despite
SIGKILL.  Freeing quota did not help because the writers could not
return from the scan to retry the write.  They held overlayfs inode
locks and blocked PID namespace teardown.

Check for fatal signals before taking references to each batch and
use a killable delay before retrying a synchronous blockgc scan.
Preserve an earlier corruption error if a signal is pending.  On
-EINTR, drop the per-AG reference, stop the walk and skip the
buffered write retry.

This also lets a caller interrupt a synchronous XFS_IOC_FREE_EOFBLOCKS
request or a read-only remount.  Leave background blockgc and inode
reclaim alone.

Fixes: dc06f398f000 ("xfs: run an eofblocks scan on ENOSPC/EDQUOT")
Signed-off-by: Kunhai Dai <daikunhai@didiglobal.com>
---
In UML on v7.4-rc6 with the prerequisite and patch 1, both the ioctl
and remount walks kept retrying for about nine seconds after SIGKILL.
With this patch both walks returned -EINTR before the injected retries
expired.  The interrupted remount left blockgc and inodegc enabled.

Separate tests simulated EDQUOT and ENOSPC on the first buffered
write attempt and injected -EINTR from the respective blockgc calls.
Both writes returned EINTR instead of retrying.

 fs/xfs/xfs_file.c   |  8 ++++++--
 fs/xfs/xfs_icache.c | 16 ++++++++++++++--
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index 5060e94cf9b0..b8e4e64fe08d 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1117,7 +1117,9 @@ xfs_file_buffered_write(
 	 */
 	if (ret == -EDQUOT && !cleared_space) {
 		xfs_iunlock(ip, iolock);
-		xfs_blockgc_free_quota(ip, XFS_ICWALK_FLAG_SYNC);
+		ret = xfs_blockgc_free_quota(ip, XFS_ICWALK_FLAG_SYNC);
+		if (ret == -EINTR)
+			return ret;
 		cleared_space = true;
 		goto write_retry;
 	} else if (ret == -ENOSPC && !cleared_space) {
@@ -1128,7 +1130,9 @@ xfs_file_buffered_write(
 
 		xfs_iunlock(ip, iolock);
 		icw.icw_flags = XFS_ICWALK_FLAG_SYNC;
-		xfs_blockgc_free_space(ip->i_mount, &icw);
+		ret = xfs_blockgc_free_space(ip->i_mount, &icw);
+		if (ret == -EINTR)
+			return ret;
 		goto write_retry;
 	}
 
diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
index de8be344e987..93bc07f8ca17 100644
--- a/fs/xfs/xfs_icache.c
+++ b/fs/xfs/xfs_icache.c
@@ -1752,9 +1752,12 @@ xfs_icwalk_ag(
 	uint32_t		first_index;
 	int			last_error = 0;
 	int			skipped;
+	bool			killable;
 	bool			done;
 	int			nr_found;
 
+	killable = goal == XFS_ICWALK_BLOCKGC && icw &&
+			(icw->icw_flags & XFS_ICWALK_FLAG_SYNC);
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
