Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612456;
	b=iX33WnmiuEP7eWd9qUnp8HztYyJ86NWfTRg/88ElknCLYEg7juPuWdA8e5hs3b/E0It4
	 kUJ0K6NKfgoqd1OHMj9YwQiv9ve80II2JyMFlZDCHr1hUnUfX1i5jxj9UXOqLR9tp/VET
	 yjRphgV+B9Yhsvy83wiAOIDOIKqKy+iSVIj4t/jvvbI9ZiQ+IseeP5Tbf0hDT5uzdWepl
	 5EOBGbHrarUMs05P6jhtGah0McW6HSyj181jIQu8llbfPaNPfm/xQo+z2uMVAtqacJBps
	 5Yr3CKJd3jdsA7Aq8lI7kQGIGLU+Sz6olrT8ADtiDJ5QVld5avxqyHMIAkgFmskjL+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7MsmTTwv02Jr3AcDObwHbXFC/nu3s447MHo1EBICszg=;
	b=f3SPkz2TjyAoRv2mYbARTlYy/Cb3t0dk3J23xe6PTLTGyK4DIkAt9sYnygTwIte53vui
	 jj1M6EPhXCAY5R23rEVsVULWm223EVYVul6oxSuh2sZwIHxbrwuw98gbYTmAXA5cmCMJH
	 otcgSGWAlkY3mSXst35MbdxXN6YB8YUmKPYIYWAR/+dMO2OlSKieTgfrTwtv2FdyzIOO1
	 f3nRhfLHQdD7QMuqqNYNsAfSWDgjFVnbl/E+7EgAhnTgaZAbuj2k6wLUDBqsPoqF1Eq9r
	 f56lZ0lFISVl7jwXU3Bi5HW0+hyJx577DcgqhwtKUaUeqizNN/9PNpmF2IlVyzPCGyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYWetse+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D402D606A6BD
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 16:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYWetse+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 354C21F00AF0;
	Fri, 18 Dec 2026 16:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612456;
	bh=7MsmTTwv02Jr3AcDObwHbXFC/nu3s447MHo1EBICszg=;
	h=From:To:Cc:Subject:Date;
	b=lYWetse+lUB9lDtUSAW4E9kpNUp0pAsM1MyCll6KQpxfehS5pBJeXkPCXTkzblCbx
	 kjnxa3ozci5dRRDVP3PK4jODJmdb76emj5jvX37kS1JVq2dD7NvJ77jkyJYLC6NM5z
	 GIViK7f9PYpkebJHicNFosPENlbNGUE5OuIsN5ilqV1gp9zKrD+Fp51cuuHdH8y6Vr
	 I/64S7AZM0dm1k+mXR/zBL4QugZlMPImc4pDWUNr+JtDginnvpvwJwjvZE/Bm2tKxL
	 179gWoEXkB3pNUTyMJLsCLdWDQVDlGujhptHnl2VhK9IkF8K3QF0ZF6Ot8dtwD2UWm
	 ruMubNpXJjLvg==
From: Sasha Levin <sashal@kernel.org>
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-xfs@vger.kernel.org
Subject: [PATCH] xfs: don't mark the AG sick under i_flags_lock in xfs_iget_cache_hit
Date: Fri, 18 Dec 2026 11:47:35 -0500
Message-ID: <20261218164735.3543909-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

xfs_iget_cache_hit() calls xfs_iget_check_free_state() with i_flags_lock
held inside an RCU read-side section. When a corrupted inobt makes a
create pick a cached inode that is not actually free, the helper calls
xfs_agno_mark_sick(), which does a GFP_NOFS mempool allocation in
fserror_report() and can take the health monitor mutex, so it can sleep
in atomic context:

  BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
  Call Trace:
   mempool_alloc_noprof+0x8b/0x1d0
   fserror_report+0x139/0x500
   xfs_group_mark_sick+0xe6/0x220
   xfs_agno_mark_sick+0x22/0x40
   xfs_iget_check_free_state+0x1f0/0x250
   xfs_iget+0x81e/0x2310

Only warn in xfs_iget_check_free_state() and mark the AG sick in its
callers, after dropping the locks in the cache hit case.

Found with slockdep.

Fixes: efd87a100729 ("xfs: report fs metadata errors via fsnotify")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/xfs/xfs_icache.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
index de8be344e987d..96815018c0f43 100644
--- a/fs/xfs/xfs_icache.c
+++ b/fs/xfs/xfs_icache.c
@@ -424,8 +424,6 @@ xfs_iget_check_free_state(
 			xfs_warn(ip->i_mount,
 "Corruption detected! Free inode 0x%llx not marked free! (mode 0x%x)",
 				I_INO(ip), VFS_I(ip)->i_mode);
-			xfs_agno_mark_sick(ip->i_mount, XFS_INODE_TO_AGNO(ip),
-					XFS_SICK_AG_INOBT);
 			return -EFSCORRUPTED;
 		}
 
@@ -433,8 +431,6 @@ xfs_iget_check_free_state(
 			xfs_warn(ip->i_mount,
 "Corruption detected! Free inode 0x%llx has blocks allocated!",
 				I_INO(ip));
-			xfs_agno_mark_sick(ip->i_mount, XFS_INODE_TO_AGNO(ip),
-					XFS_SICK_AG_INOBT);
 			return -EFSCORRUPTED;
 		}
 		return 0;
@@ -602,6 +598,8 @@ xfs_iget_cache_hit(
 out_error:
 	spin_unlock(&ip->i_flags_lock);
 	rcu_read_unlock();
+	if (error == -EFSCORRUPTED)
+		xfs_ag_mark_sick(pag, XFS_SICK_AG_INOBT);
 	return error;
 
 out_inodegc_flush:
@@ -683,8 +681,11 @@ xfs_iget_cache_miss(
 	 * racing with unlinks.
 	 */
 	error = xfs_iget_check_free_state(ip, flags);
-	if (error)
+	if (error) {
+		if (error == -EFSCORRUPTED)
+			xfs_ag_mark_sick(pag, XFS_SICK_AG_INOBT);
 		goto out_destroy;
+	}
 
 	/*
 	 * Preload the radix tree so we can insert safely under the
-- 
2.53.0

