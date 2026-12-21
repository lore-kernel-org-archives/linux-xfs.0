Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842239;
	b=FE65wVbKstXu0ii4+uBcqr9KaE7+6om7wV1Zi9kKFf5/QORmIHKWHADISVrSyAC8NZXr
	 txMczyBw2j88UmPC9Go7lQM42gTY3P7GI0mRlmVJpA6exY54VPwYB1cXShukYS+sgjkfM
	 FNRLg5T2o4Txmc0BgYt6xNneYpEPUxy1ZbB07F99JRP+n9rMrx2Gnq0M1Ir5fWM2fAhq+
	 BGiD/es8azyE+0VrtJRYtaoCwY8/GqubiR1QNjCF0f13IgQTHfKHqge6Ik3Zbdn7Dv46M
	 o6f21wkWa2IRgvpWARbRgX4QjienqAt9q7lLGIZjmCgZxOjOU3ETCt79WflftsbLEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842239;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=8Un0oFN/rVYscoaTciVMqGwsqjJNCIKoXtI2GKSnzk4=;
	b=CCcXAkqpNAE2WnuOE6X83CduLMryRfJyVlGLulo7TKTi5153EsAjL4vpAlKMA0Zx878s
	 XoQHjUWPwvPCZCfMA4JAfMMlcq500kVEHbQRrKenzCLsOCoWO0bPwheUVfoLr18kP1yBR
	 h1KsXKT+o00lVE67qKOG5Qonshf0A+W9vUDESQ0taLU/3XX5o4608dUK00S3VsGTx8zyP
	 eqLhzQb6P6iCpjA6Tj6sT8V4lOiIl9tHT18rS2gTSwhC9RMM8kB79O66322+an6gtMoid
	 Q8Ila7ti5tODDsTLagPo9S/ufW54r4ewKgy4/Y2TInGlV7bbTJd7DcKeJ/HvhhMVzEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K5de/kDQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F9E606A334
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 08:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5de/kDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328C11F000D9;
	Mon, 21 Dec 2026 08:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842239;
	bh=8Un0oFN/rVYscoaTciVMqGwsqjJNCIKoXtI2GKSnzk4=;
	h=Date:From:To:Cc:Subject;
	b=K5de/kDQ4H8DJGR3wnhTq/QqWjiWdt6/Z5pKVxDoho4kYqvBLvP/0rlgOn3uVE5fu
	 nuhaCxq9rVnf5cDZIb/ADu8Q8qDg7KicBJp0fIEhOLwbJ27wUvdg41foGKZpBUE31J
	 /hNcP2iYU9S4t0MGVY7G7P7iLPDD0On3SkPjCzdUun/QhFXZJDpEmLBdYdo1sHLp++
	 O/e6UOzMJs9QWwdkFlrwzT/m+lghU0tK4mnWP/m+Os2upoIOkW9xx+VdvLVORL3TKU
	 FOSRxsTFnEt4UK6hRmQl/RuiMBc85E6eZQw4o4r/yztS+kWXideGadS1UwIVuIRF2l
	 VHll2k/2JrtLg==
Date: Mon, 21 Dec 2026 09:37:14 +0100
From: Carlos Maiolino <cem@kernel.org>
To: torvalds@linux-foundation.org
Cc: linux-xfs@vger.kernel.org
Subject: [GIT PULL] XFS: New code for v7.5
Message-ID: <ayjlOjvAURKgTVQE@cronus.toxiclabs.cc>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hello Linus,

Could you please pull patches included in the tag below?

A merge attempt against your current TOT has been successful.

No new features are included in this pull request. It's mostly a
collection of code refactoring, bugfixes that came in late, a few new
tracepoints (and removal of old stale ones) and other patches that were
not -rc material.

Thanks,
Carlos

"The following changes since commit c4f79502c168f1694109ab91afa5e57a678787e1:

  xfs: force all shared extent swap to use rmap shared path (2026-12-01 11:53:52 +0100)

are available in the Git repository at:

  git://git.kernel.org:/pub/scm/fs/xfs/xfs-linux.git tags/xfs-merge-7.5

for you to fetch changes up to 22d6f14a698a1c2d5cc96be523c466e928016272:

  xfs: check the disk address for hardware atomic writes (2026-12-14 14:23:00 +0100)

----------------------------------------------------------------
xfs: new code for Linux v7.5

Signed-off-by: Carlos Maiolino <cem@kernel.org>

----------------------------------------------------------------
Adrián García Casado (1):
      xfs: add __printf attribute to xfs_buf_alert_ratelimited()

Alejandro Colomar (1):
      xfs: Remove incorrect use of '&'

Carlos Maiolino (4):
      xfs: remove redundant extra assert from xfs_zone_gc_query
      xfs: add a tracepoint to track records in a zoned GC victim
      xfs: constify xfs_refcount_extent_class record argument
      xfs: define a new xfs_zone_gc_chunk_class

Daejun Park (1):
      xfs: check the disk address for hardware atomic writes

Eric Sandeen (8):
      xfs: remove redundant stat checks after xfs_btree_insert()
      xfs: remove redundant stat checks after xfs_refcount_insert()
      xfs: remove redundant stat checks after xfs_inobt_insert_rec()
      xfs: remove redundant stat check after rcbagbt_insert()
      xfs: remove status parameter from several btree insert functions
      xfs: add stat check to xfs_btree_delete and remove caller checks
      xfs: remove redundant stat checks after xfs_refcount_delete()
      xfs: remove status parameter from two btree delete functions

Jianyun Gao (3):
      xfs: fix wrong lookup direction in xfs_refcount_lookup_eq tracepoint
      xfs: remove redundant ASSERT in __xfs_bunmapi
      xfs: fix typo and wrong terminator in xfs_attr_remote.c

Josef Bacik (2):
      xfs: take the MMAPLOCK in xfs_fs_commit_blocks()
      xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED

Kyuwon Cho (4):
      xfs: reject a hole in a remote xattr value
      xfs: validate intended file sizes in recovered exchange intents
      xfs: reject totally zeroed logs as corrupt
      xfs: reject same-inode exchanges to EOF

Shida Zhang (2):
      xfs: factor out a xfs_getfsmap_del_cursors helper
      xfs: optimize getfsmap by reusing and advancing the refcount cursor

Siddh Raman Pant (1):
      xfs: Fix duplicate assignment in xfs_alloc_read_agf.

Stian Halseth (1):
      xfs: mark union xfs_btree_key 4-byte aligned

Yifan Feng (2):
      xfs: don't drop inode32 on a remount without inode32 or inode64
      xfs: don't reset max_atomic_write on a remount without the option

Zheng Shuhao (1):
      xfs: fix slab-use-after-free in xrep_newbt_free()

Zizhi Wo (2):
      xfs: remove duplicated xfs_attrlist size check
      xfs: remove duplicated xfs_rtginode_irele declaration

 fs/xfs/libxfs/xfs_alloc.c       |  92 +++++++------------------
 fs/xfs/libxfs/xfs_attr_remote.c |  14 ++--
 fs/xfs/libxfs/xfs_bmap.c        | 140 ++++++++------------------------------
 fs/xfs/libxfs/xfs_btree.c       |  14 ++--
 fs/xfs/libxfs/xfs_btree.h       |  11 ++-
 fs/xfs/libxfs/xfs_ialloc.c      |  51 +++-----------
 fs/xfs/libxfs/xfs_ialloc.h      |   3 +-
 fs/xfs/libxfs/xfs_ondisk.h      |   1 -
 fs/xfs/libxfs/xfs_refcount.c    |  99 +++++----------------------
 fs/xfs/libxfs/xfs_refcount.h    |   2 +-
 fs/xfs/libxfs/xfs_rmap.c        |  96 ++++----------------------
 fs/xfs/libxfs/xfs_rtgroup.h     |   2 -
 fs/xfs/scrub/newbt.c            |   3 +-
 fs/xfs/scrub/rcbag.c            |  12 +---
 fs/xfs/scrub/rcbag_btree.c      |   5 +-
 fs/xfs/scrub/rcbag_btree.h      |   3 +-
 fs/xfs/xfs_exchmaps_item.c      |   4 ++
 fs/xfs/xfs_exchrange.c          |  10 +++
 fs/xfs/xfs_file.c               |  27 --------
 fs/xfs/xfs_fsmap.c              | 146 +++++++++++++++++++++++++++++++++-------
 fs/xfs/xfs_healthmon.c          |   2 +-
 fs/xfs/xfs_iomap.c              |   4 +-
 fs/xfs/xfs_log_recover.c        |   8 +--
 fs/xfs/xfs_message.h            |   1 +
 fs/xfs/xfs_pnfs.c               |   9 ++-
 fs/xfs/xfs_super.c              |   8 +++
 fs/xfs/xfs_trace.h              |  48 ++++++++++++-
 fs/xfs/xfs_zone_gc.c            |  19 +++++-
 28 files changed, 349 insertions(+), 485 deletions(-)"
