Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125188;
	b=qD5svnJqAKK0EHK7XYO+0xQTmg4OGKkOjbN3dyh0acj6ViIfBtETuC4PEzWqFhOnwT5Z
	 zg8mdPYnPMPLwXo8YSBJ44E3qt70iYHj5aOBLb5W/6dEjGGuw0JQpH+zkDawwQnHynjmM
	 vGQoPHJJUhEBbU08Xog654eRjHGFFekW+ck9Z49FYxDuVrUgK75cqkzgQU+ARY2ILbmIr
	 p/POjCJMoecklO1hbnp2+a4VLje2MJomRz+USv9npZPOwz2t1B4cEwJuSaUI2fpb3V/Z3
	 fQsKYhVad+G9FxhP/ZAVFMmTWqWpZh4/8LX+mk5L5lDmmBt5m6buIR/254JPSmV24Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125188;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=j2/LC4xv8OP1b1Fq4g9ojPiTpLFO5ea3VIUgRci6pOM=;
	b=TPhF7k7PhztniqKRoOfQGwCt45iBK4TJ6fWfR7SKZNJxsDLx09+1vy5+JOGUpLWPMx2d
	 UieK2SvxcVmSBgrzzTtaW7BZrILRC+2GQQEyFus3rf3XYM5S5sJJ8U9x5IiQP9eYlnGU8
	 fbdGrNO+I54JCAW7iaSoHRMJb3xbjdO89so1psGnB3LQnsOVhi5KqdceZ4eYnnmvddCAp
	 g9QeUp+6egcNDoCNOK/cb+m4mbhL6wlJXTOKfCvXEVj6mW2nK5j1jVeB2iGTrGuLafEJY
	 RiOZgi9vGpNYGaEX+bxo/AVecVVr4CxMBSv42sjazPhVDjkZYkFx2k91htrYFC+2XVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hD3dbRK9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7CA606A320
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 11:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hD3dbRK9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56691F00899
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 11:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125188;
	bh=j2/LC4xv8OP1b1Fq4g9ojPiTpLFO5ea3VIUgRci6pOM=;
	h=Date:From:To:Subject;
	b=hD3dbRK9BcMR3g+227oVsHYspKvOtk61g8nSeCEaw+tjg6//ub1P5VdmiyW5yw0xc
	 h+l3pzDcLEa9qJuWDUvk/ChvTDT8xTlEvsnFARLx2zmcO5mYm4AfUTaZLINrs8f7bL
	 Yq7r+dek3P2nRxs7vPVdgHSqwNPQJOCWVRF9PkMmu+SbPWy0QDP5d2aeVAvdyfBu0U
	 vf01lIormzountEXG+iBHYiWfK6cewsRbeXA5LOXs4O3Zue8qU6NdcXHV5EP9koD4x
	 WZfmfohaYTUE0b9JpPUui+bpTWSfoNSJTporw7SBaCVFKxFboRK6/CkRkf8ewoYxXb
	 v1fXcVmNqg3iA==
Date: Tue, 1 Dec 2026 12:39:45 +0100
From: Carlos Maiolino <cem@kernel.org>
To: linux-xfs@vger.kernel.org
Subject: [ANNOUNCE] xfs-linux: for-next is now a6d9628b631d
Message-ID: <aw6xcupmna_O-TP2@cronus.toxiclabs.cc>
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

Carlos Maiolino (2):
      [90c5a96aa301] xfs: move _right_neighbor_result trace before erroring out
      [c4f79502c168] xfs: force all shared extent swap to use rmap shared path

Chris Mason (2):
      [bca5d7312f37] fs: validate atomic writes after O_APPEND and limits
      [3779fe1637ab] xfs: recheck direct write alignment after write checks

Eric Sandeen (1):
      [ba7d05f40780] xfs: pass proper leaf argument from xfs_rtrefcountbt_broot_realloc()

Ian Rogers (1):
      [c43e28d4f2d2] xfs: initialize error in xfs_getfsmap_rtdev_rtbitmap()

----- Next Merge-Window (v7.5) -----

Adrián García Casado (1):
      [e5a14f423f68] xfs: add __printf attribute to xfs_buf_alert_ratelimited()

Alejandro Colomar (1):
      [58de42855708] xfs: Remove incorrect use of '&'

Carlos Maiolino (1):
      [dac545553c1f] xfs: remove redundant extra assert from xfs_zone_gc_query

Eric Sandeen (8):
      [224d2105cd64] xfs: remove redundant stat checks after xfs_btree_insert()
      [a5689f638271] xfs: remove redundant stat checks after xfs_refcount_insert()
      [d69dbc0ff32e] xfs: remove redundant stat checks after xfs_inobt_insert_rec()
      [4d9405e89692] xfs: remove redundant stat check after rcbagbt_insert()
      [f2c584cf4723] xfs: remove status parameter from several btree insert functions
      [931a3463e3ea] xfs: add stat check to xfs_btree_delete and remove caller checks
      [41ddfeafe6f8] xfs: remove redundant stat checks after xfs_refcount_delete()
      [31a05b07e825] xfs: remove status parameter from two btree delete functions

Jianyun Gao (3):
      [a2a0791c4ef5] xfs: fix wrong lookup direction in xfs_refcount_lookup_eq tracepoint
      [9abc9fcdaa81] xfs: remove redundant ASSERT in __xfs_bunmapi
      [0a6a1596709d] xfs: fix typo and wrong terminator in xfs_attr_remote.c

Kyuwon Cho (1):
      [a1c699766280] xfs: reject a hole in a remote xattr value

Siddh Raman Pant (1):
      [25d68686fb0f] xfs: Fix duplicate assignment in xfs_alloc_read_agf.

Zizhi Wo (2):
      [57ae4e27cede] xfs: remove duplicated xfs_attrlist size check
      [388fb0f82df8] xfs: remove duplicated xfs_rtginode_irele declaration
