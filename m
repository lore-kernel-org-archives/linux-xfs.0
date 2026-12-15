Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376701;
	b=rHx3jfRh6mvZOVEGOqzVbbVAtitV6BGju3ui9V7f/Qh/5rgkTO0slS/yh7mVw9O2h48E
	 /ARUhq4yGsvzjGZUH8CqPmjoueRRjWcy+Ie2s8CP9dPYQl31dHuJE30zKTPqjx4tMHliW
	 CezeAtQcwJAHzv8i5LctBOYgF42Q1irtTP6yDRhKJKxEC8tHdXqEUJ/pof8WmFNj8lXEV
	 VKVSw11rEh1Yvfg0xN8yTKei2UamqpLjEV8KDYRLDv+lTwgUzt4A5QupXNbE9KZ8UVmjD
	 H1o7LO+IN2raNosLOfR05UTOJu8uUPi6MqCkAHezg7ZuEcfSXbs5sc2908Y68iapCkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376701;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-GND-Sasl:X-GND-State:X-GND-Score:
	 X-GND-Cause;
	bh=LqPBqNoT05ck895qRmXG9EYuJO4vS3AxHLw4OO/5GUY=;
	b=uhhwPuxbwcihK4bU7kJRV0pVdOjRJPwAfvI5QHNWS2rO/T9zdi4ZcefawEfTD0ueqNCG
	 UMXpLMt6q2JHlJDXZBT7LqO4t8SrYlB6NV+KmYEM+Kf9cRivXOEHV/P6z1cSVw+gU5N8D
	 Oh9H/bA3jvg0Q3ofVMR3LY02nJ5t/8+e+yVUp9D2nfV97u2cOQU1iLzOgr2MH6S2dUiy8
	 TO1hQeExUn67YbdfbmN86366xfESP4rrhlcXv2tZ5p37DBG+7OWy/VCD1tQPDhTzs0ltF
	 Q+7rycIf5JtqaNeto2oHdQHbrKn/+J/51v+M0A6v+ffMf8cBBtNKLiZvd8/o9U1Ui8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yai.se;
	spf=none smtp.mailfrom=yai.se;
	dkim=pass header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b="B/kQCHB6";
	arc=none smtp.remote-ip=217.70.183.194
Received: from relay2-d.mail.gandi.net (relay2-d.mail.gandi.net [217.70.183.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8459606A31D
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 23:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8459606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yai.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yai.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=B/kQCHB6
Received: by mail.gandi.net (Postfix) with ESMTPSA id BA04A3EBA8;
	Tue, 15 Dec 2026 23:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yai.se; s=gm1;
	t=1797376692;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LqPBqNoT05ck895qRmXG9EYuJO4vS3AxHLw4OO/5GUY=;
	b=B/kQCHB6v/73PgqBbLr4zAXZ+YbfBAyV426Nginaj0rtyBT7JyMhrHaUAUaEN2H0bioGWG
	XOsf0uHA19qQcSFJsVJBuL29ZiClQk8xRSudRJWR4AA7KANTyWLGUO7JLqOFWTMJbNu2d1
	qPq4zVIVlDeMaETJ9AnDfnJNxl7fYW8jSgHqgDk0/lZO8fXjNfWvUXE1qrvAGMFG/a3G1k
	+IQWoGSL1XBDn8fYMHWT0TTFzx+nntgp8FPeUYu3cmvzTHq+b+fsOZ2Idk1MATgYovegUY
	ZexVdv5ePMyzJXakxXGS9z5MHO+r8gaOMaIEVyTFGi3JnalLa7UH5SDVq7L5xw==
From: Patrick Boettcher <p@yai.se>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	=?UTF-8?q?J=C3=A9r=C3=B4me=20Bertorelle?= <jerome.bertorelle@vsora.com>
Subject: [PATCH] xfs: attach dquots before joining the inode in xfs_trans_alloc_inode
Date: Wed, 16 Dec 2026 00:17:34 +0100
Message-ID: <20261215231734.1290225-1-p@yai.se>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-GND-Sasl: p@yai.se
X-GND-State: clean
X-GND-Score: -100
X-GND-Cause: dmFkZTE3OKwrR5RU0JglzxURHnO9nfqiYX7VAUBFG2CaX9HqigOwra+Y5vw0u6OiC727lMVymgadzlNa61ufmrwSj+4S20gXUXP+pe7aXWH9RLCkxCL/OC4i4BLK/BRV85vEegXa7vjl1UD43Rx1VHoFEbHbW7UsiS/mtj4bJv+7ywcXmTJzJoVSOPhhAmuR51/ViQ084pGdWr5L7yJ58uTttdPRWWpIxiyReinoeRfVl4dZp1yH9EyL49qOEOTiYhG9yXecv8pYQPTByET92gUb/K25Jn7b65e6H5B2MBmZu7u0tIvdFr/3tNPuMMW+Ei4Zk7xG0kiSQbyNGf0EDk8/WGZ9p77265CMkkfGtJihwcvbcWMm4KNnAgN82iLCjmytp6JPd+1/U9LFEc6NX37FdBTQc3IklIsopZaxukg9/eB+KvRTpMeOZyR9dhV79NHhh+wXYUox3laW4GAfKnnNLR4znKEekv1DI6dWtZJwBtai60l6h1FHvam2n02csCsridbSC8Z1Xqo5frx9v7FVIT4GAzJ7kNhQ58H93c04jneQsCYkPvJyrDX+r4ov0orTiqpO7LlsF3+ezpVEP4SA4vnjggFGmoGLU6LzovaWjBZZMQWuZ2pWoKcLnxmAHvf0vh+whKX4rmHBk2DTI5vRMsTO1o2epSsZGzOtc/z70detvw

xfs_trans_alloc_inode() takes the ILOCK, joins the inode to the new
transaction and only then calls xfs_qm_dqattach_locked().  On a dquot
cache miss, xfs_qm_dqget_inode() drops the ILOCK around
xfs_qm_dqread().  In that window another thread can take the ILOCK and
join the same inode to its own transaction.  xfs_trans_add_item() then
links the inode log item into the second transaction's t_items list
while it is still on the first one; the list_empty() assert that would
catch this only exists with CONFIG_XFS_DEBUG, and CONFIG_DEBUG_LIST
does not check the entry being added.

The first transaction's t_items list no longer leads back to its head,
and the next walk of it never ends.  We hit this with concurrent
O_DIRECT writes to a file with shared (reflinked) extents on a
filesystem with quotas enabled, after a mount: the direct write CoW
path, xfs_reflink_allocate_cow() -> xfs_reflink_fill_cow_hole(), calls
xfs_trans_alloc_inode() without attaching the dquots first.  One writer
spins forever in xfs_trans_buf_item_match() with the ILOCK held:

  xfs_trans_buf_item_match+0x84/0xd0
  xfs_trans_read_buf_map+0x72/0x270
  xfs_read_agf+0xb6/0x160
  xfs_alloc_read_agf+0x54/0x200
  xfs_alloc_fix_freelist+0x3df/0x520
  xfs_alloc_vextent_prepare_ag+0x2f/0x120
  xfs_alloc_vextent_iterate_ags.constprop.0+0xa2/0x220
  xfs_alloc_vextent_start_ag+0xcc/0x1f0
  xfs_bmap_btalloc+0x313/0x6d0
  xfs_bmapi_allocate+0xdf/0x2d0
  xfs_bmapi_write+0x2d8/0x640
  xfs_reflink_allocate_cow+0x3a6/0x450
  xfs_direct_write_iomap_begin+0x258/0x780
  iomap_iter+0x44/0x2e0
  __iomap_dio_rw+0x210/0x870
  xfs_file_dio_write_aligned+0xe2/0x170
  xfs_file_write_iter+0x1ff/0x290

The second writer sleeps in xfs_qm_dqget_inode() waiting for the
ILOCK, its transaction holding only the inode item.  Every other access
to the inode blocks behind the ILOCK, the filesystem cannot be
unmounted, and only a reboot clears it.  Reading the lists with drgn
during the hang showed the first transaction's t_items head pointing at
the inode log item, and that item and the second transaction's t_items
head pointing only at each other.

Before the commit below, xfs_reflink_allocate_cow() attached the dquots
before joining the inode.

Attach the dquots before joining the inode, so that the ILOCK is only
dropped while no transaction references the inode.

The problem was found, the fix written and the testing done with the
help of an AI coding assistant (Claude Code, model Claude Opus 5.5);
the change and this description were reviewed by the submitter.

Fixes: f273387b0485 ("xfs: refactor reflink functions to use xfs_trans_alloc_inode")
Cc: stable@vger.kernel.org
Signed-off-by: Jérôme Bertorelle <jerome.bertorelle@vsora.com>
Signed-off-by: Patrick Boettcher <p@yai.se>
---
Notes (not part of the commit message):

Tested on x86_64 (128 CPUs, 2 NVMe), Debian kernel 7.3.4, with an
xfs.ko built from the 7.3.4 sources plus this change:
- stock module: hangs 13 times out of 13 (a benchmark workload 10/10,
  one of them on 7.4-rc6; a short reproducer 2/2; the same with user
  quota and plain pwrite O_DIRECT writers 1/1)
- with this patch: 7 runs out of 7 complete (workload 4/4,
  reproducer 3/3)
- reproducer without quota, stock module: 3 runs out of 3 complete
- fstests -g quick -g quota (xfstests-dev 7164121), all mounts with
  usrquota,grpquota,prjquota, stock vs patched: 1041 tests ran on
  each, the same 15 fail on both (generic/081 108 118 119 122 123 139
  453 454 516 517 794, xfs/179 272 514); no new failure.
  generic/615 failed once in the patched pass (one extra line, "stat:
  write error: Broken pipe", at teardown), then passed 10 times out of
  10 on each module.
A reproducer is available; it is sent to the maintainer separately.

The patch applies to xfs for-next and to current mainline; it was
built and run on 7.3.4 only.

 fs/xfs/xfs_trans.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_trans.c b/fs/xfs/xfs_trans.c
index 973e82e1e..57b900601 100644
--- a/fs/xfs/xfs_trans.c
+++ b/fs/xfs/xfs_trans.c
@@ -1092,8 +1092,13 @@ retry:
 		return error;
 
 	xfs_ilock(ip, XFS_ILOCK_EXCL);
-	xfs_trans_ijoin(tp, ip, 0);
 
+	/*
+	 * Attach the dquots before joining the inode to the transaction: on a
+	 * dquot cache miss xfs_qm_dqget_inode() drops the ILOCK while it reads
+	 * the dquot, and another thread can then join the inode to its own
+	 * transaction, which moves the inode log item off our t_items list.
+	 */
 	error = xfs_qm_dqattach_locked(ip, false);
 	if (error) {
 		/* Caller should have allocated the dquots! */
@@ -1101,6 +1106,8 @@ retry:
 		goto out_cancel;
 	}
 
+	xfs_trans_ijoin(tp, ip, 0);
+
 	error = xfs_trans_reserve_quota_nblks(tp, ip, dblocks, rblocks, force);
 	if ((error == -EDQUOT || error == -ENOSPC) && !retried) {
 		xfs_trans_cancel(tp);

base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
-- 
2.55.0

