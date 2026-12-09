Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785793;
	b=YRBi6WGDSdidah/T7TPg5Qf1RqpxZzz9jeb+4LajSlDEh8NRY81i/K7LBgjXvmHVOYnM
	 lhKxY16I56XNlddyfyld2vu6SCgR/qYlvZaDWsVCFujqTgtZnTllG0PFldsl8q16Brd9n
	 Zxa/K/4LeOjCO5L/r8zzOLsmnHzsMVUF57FWWJeaP2DSDEyMKILxNIMcWvfCjE9S059sR
	 PNUg3tKbFfZ3IWq5/xgg+Y/O4gSv+8E+VCYC0kK6e9Z7kbzbuzDl/whHOhqPurL6Iztlv
	 QqxiIs1vXYi6PzhiB69g30F7QxqrRsgAxYPq3FY2VXOWcAidymBCWRHnxXee3IW4g2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785793;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YWnyY1gSdH7Zps5Hhfwe24Nnz80pTO/HUxnaTleFTHQ=;
	b=dZRbpCop5SPM7xDR8gobGINvNkn93lWTJntzNn2Bb5Fp5bemA7y53YBF+w8J8TB+GoU2
	 mn+1N64sNeGpneT9emY4ynewu41IAOK8UzRlzM+NBjB2evNJ5/4j1F3Ed4R4c7GZxkwO1
	 wWTVQplslR+5li1oOgdnzTpflneqp9gnF+2EZFRyZCCf/QX7cEQvJwsqpmA+q+yz/05fh
	 ip3RTPW7+iEodqhpCAe4HGBwXIoV+XhgIOOapJ/WpuZa8Qce2/yJmho1yA2f05zUdTml8
	 +AxsfjZrD1PDnvox9iiNk5nBhALOPBF0105NJFG4TwQ4rE4FrAvZ2VuHOZcgqfN8n3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="sJUs/32t";
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF0B606A31D
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 03:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=sJUs/32t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796785793; x=1828321793;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=YWnyY1gSdH7Zps5Hhfwe24Nnz80pTO/HUxnaTleFTHQ=;
  b=sJUs/32t9iaukFXwrH+YTZ6fjoFRO5j+8BdsYK9zEz/HqYbpUjQ+/vFf
   iSE0HK3769hUwKUouR6ot28DPzN6zrNnGDBNeABT1sQAARfcNDURSn6Dt
   nfa49m35KEYwhDSWf1pX4hg5m7vgMWJt7Nx7q/pYXt6MXnd8guC+80zGH
   /MU59cCyRtWS/Fx7wdwAh0pNQ+zJ6KHJz4kAlVhQRrtb0eKY1c8XFzILc
   OXxE3e2AQi8pueLQpbXOdDkoOnm6s+QJhUjGK0HNJFlfyudrWoRfUzgiD
   1mi8GmFQ4DKrkRrz5dgHo+i0QXUGngVfZJOM+z2XELD50uCViV/Avo6WG
   g==;
X-CSE-ConnectionGUID: kKjmdKUrSGuIkDpkd17MPg==
X-CSE-MsgGUID: xaXvTBD6T9yLXbVboweeDQ==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36340664"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:09:53 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:2392]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id ea571e29-5a92-46ae-9223-70a4d37b0714; Wed, 9 Dec 2026 03:09:52 +0000 (UTC)
X-Farcaster-Flow-ID: ea571e29-5a92-46ae-9223-70a4d37b0714
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 03:09:52 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 9 Dec 2026
 03:09:52 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
CC: <aalbersh@kernel.org>, <sandeen@redhat.com>, <bodonnel@redhat.com>,
	<djwong@kernel.org>
Subject: [PATCH] xfs_repair: count "." once after rebuilding a directory into shortform
Date: Wed, 9 Dec 2026 03:09:42 +0000
Message-ID: <20261209030942.3668388-1-trawets@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

When phase 6 rebuilds a longform directory and the surviving entries fit
in the data fork, the rebuilt directory is in shortform.
longform_dir2_rebuild() then adds a reference for the implicit "." entry,
but longform_dir2_entry_check_data() has already counted one if it found
the "." entry in the old directory.  Repair then sets the link count of a
directory with no subdirectories to 3, and the next xfs_repair -n reports:

  would have reset inode 130 nlinks from 3 to 2

commit 454fab69c484 ("xfs_repair: Bump link count if
longform_dir2_rebuild yields shortform dir") added that reference for a
rebuild that started before the entries were scanned, so "." had not
been counted.  commit 140fd5b16357 ("xfs_repair: phase6: scan longform
entries before header check") moved the scan first.  Both went into
v6.15.0, so the reference is now added twice whenever the scan found
".".

To reproduce: make a block directory of 20 files with 33-byte names,
point 18 of the entries at a free inode with xfs_db, run xfs_repair
(which junks them and rebuilds the directory into shortform), then run
xfs_repair -n.

A reinitialised directory always has a ".": implicit in shortform,
created when the directory converts to block form.  So add the reference
after the rebuild if and only if the scan did not find ".", whatever
format the rebuild produced.  That also counts "." when a directory
without one is rebuilt into block form, which nothing did before.

Two cases must not get the reference.  The pass that rebuilds directories
whose ".." changed counts no links, but the old check added one whenever
that rebuild produced a shortform directory.  And if the rebuild fails
before the directory is reinitialised, there may be no "." at all, so
have longform_dir2_rebuild() say whether it got that far.

Fixes: 454fab69c484 ("xfs_repair: Bump link count if longform_dir2_rebuild yields shortform dir")
Signed-off-by: Stewart Smith <trawets@amazon.com>
---
This was very much found and fixed with claude-opus-5.5 assistance.
This is on top of for-next e02d0a8e.

Reproducer, on an image file (no mount needed):

  truncate -s 512m fs.img
  { echo '""'; echo '1 1'; echo 'd--755 0 0'; echo 'dir d--755 0 0'
    for i in $(seq -f %04g 20); do
      echo "file_with_a_fairly_long_name_$i ---644 0 0 /dev/null"
    done; echo '$'; echo '$'; } > proto
  mkfs.xfs -q -f -p proto fs.img
  cmds=(-c 'path /dir' -c 'dblock 0')
  for i in $(seq 2 19); do cmds+=(-c "write bu[$i].inumber 160"); done
  xfs_db -x "${cmds[@]}" fs.img > /dev/null
  xfs_repair fs.img | grep nlinks
  xfs_repair -n fs.img | grep nlinks

Before: "resetting inode 130 nlinks from 2 to 3", then "would have
reset inode 130 nlinks from 3 to 2" (exit 1).  After: neither line,
and xfs_repair -n exits 0.

Found with xfs/117 at isize=1024 with a kernel series I am about
to post that lets shortform directories use unused attr fork space.

 repair/phase6.c | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/repair/phase6.c b/repair/phase6.c
index f6f985a9..a2b2d3a4 100644
--- a/repair/phase6.c
+++ b/repair/phase6.c
@@ -1269,10 +1269,11 @@ dir_binval(
 
 /*
  * Unexpected failure during the rebuild will leave the entries in
- * lost+found on the next run
+ * lost+found on the next run.  Returns true if the directory was
+ * reinitialised, so that it has a "." (implicit in shortform) even if
+ * re-adding the entries failed.
  */
-
-static void
+static bool
 longform_dir2_rebuild(
 	struct xfs_mount	*mp,
 	xfs_ino_t		ino,
@@ -1288,6 +1289,7 @@ longform_dir2_rebuild(
 	struct xfs_inode	pip;
 	struct dir_hash_ent	*p;
 	int			done = 0;
+	bool			initialised = false;
 
 	/*
 	 * trash directory completely and rebuild from scratch using the
@@ -1353,6 +1355,7 @@ longform_dir2_rebuild(
 	if (error)
 		do_error(
 	_("dir init failed (%d)\n"), error);
+	initialised = true;
 
 	if (ino == mp->m_sb.sb_rootino)
 		need_root_dotdot = 0;
@@ -1391,18 +1394,11 @@ _("name create failed in ino %" PRIu64 " (%d)\n"), ino, error);
 _("name create failed (%d) during rebuild\n"), error);
 	}
 
-	/*
-	 * If we added too few entries to retain longform, add the extra
-	 * ref for . as this is now a shortform directory.
-	 */
-	if (ip->i_df.if_format == XFS_DINODE_FMT_LOCAL)
-		add_inode_ref(irec, ino_offset);
-
-	return;
+	return true;
 
 out_bmap_cancel:
 	libxfs_trans_cancel(tp);
-	return;
+	return initialised;
 }
 
 
@@ -2485,7 +2481,16 @@ out_fix:
 		libxfs_buf_relse(bp);
 
 	if (!no_modify && (fixit || dotdot_update)) {
-		longform_dir2_rebuild(mp, ino, ip, irec, ino_offset, hashtab);
+		/*
+		 * A reinitialised directory has a '.', implicit in shortform
+		 * and an entry otherwise.  The first pass counted its
+		 * reference above only if it found the entry; the ".." update
+		 * pass counts no links at all.
+		 */
+		if (longform_dir2_rebuild(mp, ino, ip, irec, ino_offset,
+					hashtab) &&
+		    *need_dot && !dotdot_update)
+			add_inode_ref(irec, ino_offset);
 		*num_illegal = 0;
 		*need_dot = 0;
 	} else {

base-commit: e02d0a8efd81d454481641c9bd5680b5febb1261
-- 
2.50.1

