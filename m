Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259152;
	b=uanwOyakZLkUT7ZNhHnpGC9ZcmzVhThuhovG5RFUovgTRxZMLUDo473UkAHattpZiqA3
	 crOb/mVlDED/oSby9WDg6eqz7DKdnrE0FKsC66rvibpFu2ypfeDtplhwnHrCOA59Apz49
	 +xyGFFNRr0uG602OWjvO6KSl2CM6XwEH2ec7GrxD6sVGArhOKhXsWTlc6B7460SI4atNR
	 O1kDoQMjZDIuUfiI7mXvggMHz6awH3M0kwkdIS2oxgM5DtrLrc4G/LPvcKqKi65Kjo/ev
	 9oepluiM/98Knf7b9SrlzPI8HMQ0ZTFn8zgVgpa1wXzaDP07d6diqQoej2IDysDx58A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259152;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=8F5yf2HUmejbeyxcqnMm3khci6Ij6Fn7q0r7WxziNOM=;
	b=BEYwtq9HOlnLEWhWatxfFILd2Y0mtJoiTmVrT9pMVOxBFw5xooP4gR72u1GlOYw2RIeN
	 0ApbW5dwiwLddm/WgsRltSoovgul/PrvUzeQPaUwwSmnBolg3wHJfLbvEZnDPHKu3KdR3
	 vsDaQdtHZ434FfBL59emHbXeBWGiUHbXjgtvG7kA8fzJS/ZM5ilEOzBDzeZAFmUdDgAk2
	 lho4QZ27Xfc45yjxGEwgrhPl//mKPyh4GGUASQUJo0eVBjoHjFLEAGsBhvJPsNEt2cwe2
	 /+hYAmTAr/tkpnqX2VanajFT3rxtYkUWYlH3CJDq/tb59YgZ2nz26EsSWpDv0cHMvhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjaYBBbR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D7E606A691
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 14:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjaYBBbR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635131F00936
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 14:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259152;
	bh=8F5yf2HUmejbeyxcqnMm3khci6Ij6Fn7q0r7WxziNOM=;
	h=Date:From:To:Subject;
	b=NjaYBBbRGqnJkyY+gmtdwBjV9u1bIAJQ1v8VDxvx04/IhosArgus5XO/Y6BlCJBK4
	 g5qsGBHYgcxQoGmGKFKrsLweCxhCjSA0XgY1/GWc0r/SJs1hY9FX6JzHAhhzYPd9Au
	 JFYqCjRc/sI2A21W97fTqHkpNW8iGIDoI/pkPe7GxCk7kVxNP8NfmB8CiUsU2d6nQG
	 OPyyRalCxxyI5JUyXxtAE4qHivVZjjhNy+D/qhfs8NSm6/pAQLvy+MADw+X7o2t2w4
	 raySN7i8PzHjZeWVXI22laJhqqKRP7MRXNbPLkUqrDEKBhJAr9rf2LVIT2zP2Ddi9g
	 AyZetjJeI3PTA==
Date: Mon, 14 Dec 2026 15:39:08 +0100
From: Carlos Maiolino <cem@kernel.org>
To: linux-xfs@vger.kernel.org
Subject: [ANNOUNCE] xfs-linux: for-next is now 22d6f14a698a
Message-ID: <ax__jHqdpYoFhF5J@cronus.toxiclabs.cc>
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

Hi folks,

The xfs-linux/for-next branch has just been updated.

Patches often get missed, if your outstanding patches have been
reviewed, are not already merged in the mainline and are not
listed below, please give me a heads-up.

Follows the list of staged patches.

----- Fixes for v7.4 -----



----- Next Merge-Window (v7.5) -----

Adrián García Casado (1):
      [df97161c296c] xfs: add __printf attribute to xfs_buf_alert_ratelimited()

Alejandro Colomar (1):
      [4a49de8bcbca] xfs: Remove incorrect use of '&'

Carlos Maiolino (4):
      [b8eae8dcf664] xfs: remove redundant extra assert from xfs_zone_gc_query
      [37f0d291dce5] xfs: add a tracepoint to track records in a zoned GC victim
      [6ae31f64989d] xfs: constify xfs_refcount_extent_class record argument
      [0c166619219b] xfs: define a new xfs_zone_gc_chunk_class

Daejun Park (1):
      [22d6f14a698a] xfs: check the disk address for hardware atomic writes

Eric Sandeen (8):
      [035cc699cb04] xfs: remove redundant stat checks after xfs_btree_insert()
      [834514bf435d] xfs: remove redundant stat checks after xfs_refcount_insert()
      [90fbea01a01b] xfs: remove redundant stat checks after xfs_inobt_insert_rec()
      [f1a8af86958d] xfs: remove redundant stat check after rcbagbt_insert()
      [b0cb220f4ee0] xfs: remove status parameter from several btree insert functions
      [8bfa09659874] xfs: add stat check to xfs_btree_delete and remove caller checks
      [9035baef19aa] xfs: remove redundant stat checks after xfs_refcount_delete()
      [133b2cfabeda] xfs: remove status parameter from two btree delete functions

Jianyun Gao (3):
      [7f058fed079f] xfs: fix wrong lookup direction in xfs_refcount_lookup_eq tracepoint
      [2ca8e28014fa] xfs: remove redundant ASSERT in __xfs_bunmapi
      [c62028a2d024] xfs: fix typo and wrong terminator in xfs_attr_remote.c

Josef Bacik (2):
      [e735d7fcc69b] xfs: take the MMAPLOCK in xfs_fs_commit_blocks()
      [4544bb18ff1c] xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED

Kyuwon Cho (4):
      [5c95cd8530e4] xfs: reject a hole in a remote xattr value
      [8cd2a31c7f12] xfs: validate intended file sizes in recovered exchange intents
      [ba19233e0a15] xfs: reject totally zeroed logs as corrupt
      [d8dceab708c6] xfs: reject same-inode exchanges to EOF

Shida Zhang (2):
      [ba384c4130f6] xfs: factor out a xfs_getfsmap_del_cursors helper
      [ab1a77ab136c] xfs: optimize getfsmap by reusing and advancing the refcount cursor

Siddh Raman Pant (1):
      [171517815b9e] xfs: Fix duplicate assignment in xfs_alloc_read_agf.

Stian Halseth (1):
      [e51ca8b8ad51] xfs: mark union xfs_btree_key 4-byte aligned

Yifan Feng (2):
      [20aad2c2cca7] xfs: don't drop inode32 on a remount without inode32 or inode64
      [e277f6d2de75] xfs: don't reset max_atomic_write on a remount without the option

Zheng Shuhao (1):
      [ec03b3c56885] xfs: fix slab-use-after-free in xrep_newbt_free()

Zizhi Wo (2):
      [1b725788288a] xfs: remove duplicated xfs_attrlist size check
      [6d2077c162ef] xfs: remove duplicated xfs_rtginode_irele declaration
