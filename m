Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379400;
	b=QrSKrYoAKCCS777Rjcdm2p2Tee8qAWAfrYGjVWzmw94iDpEqZ32MESr3LqjCEBNVtMBI
	 DN9gENmWlpfQS34xsqQFo4T0xwItUFI6keWXVLjbrv1AheJgYBoya0XyKnGSLcnOZmShs
	 zI4IhrcmEMZ26zZrrgYggyH/rBXgl5kNULSt6L03q9y1zW0zFJbrPY4B7OrORFrZ50Ulo
	 tpuv88wgE4FzuAyOYrseWCiVkTNRREn+cayKiUjhonDGC4PP5IezAvgkQvh5luVrWnk2A
	 fxVlQ7qa5tXKETQtqTZoaX6FNY6gfNdbO+MgeMMfeKuMBNw7y5EVlJnTziO3ETbtPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379400;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=hjNuhMk3NRnrLXaQhtUZvSGcRo/fR0sBjjYvJ5SwxLo=;
	b=gUisdiuifKxaPOdHAWiew/Nhh/ThDtFKtiRHzMbex852PcgJiCVyCX4Jkb2az3u6IEYD
	 C6+591mRvweMtVWYsPCseTmReJJoje5i37pjaWIxJ9TaC3KwBgAI/xd9IYxWhgOd5d6mO
	 q57EPYuXjxeV/Iyf7zPRlw0ML49y2CNFq+sNIPyHxhhFE4f8zeygqUVMJY2Z4ubch67vk
	 TuF9my0eVpvftzir4wJdMRu8h5N5jfWEt0T8QfX5+1nW0O6+R72qNowOji797GCj2Y+v2
	 oJPCY6pUNP8S18qJLkdxm7dUfR+h4enUkMGRehVaRrOiQfTsjLa371iRKxmJRy6+K7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADp26H91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2319606A32F
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 10:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADp26H91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91DE51F000C2
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 10:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796379400;
	bh=hjNuhMk3NRnrLXaQhtUZvSGcRo/fR0sBjjYvJ5SwxLo=;
	h=Date:From:To:Subject;
	b=ADp26H91vOwFInpIU1xjyES0qI8Y5HFxVQ1w+osyk0UjcAl6tKo0ptwUiYpbDO+k3
	 2aFpTErQWJu0Wzik8ximbUAtdiOWmtDc/y70fQeTTKsXzT8g/2kLW4aUCi3LImRB5B
	 wR3xXhR7at+/FfdejqrhQfoDBsQ9BQKlfjplLmjXuWaVKSbsxl23cmIBa0+ueO1GLJ
	 Fasf2nlJkhqGfhYPgQCr0KGo+8TTHDTu//vFPTZYXmgu91iVmTKq9OT/H7TzWeOO6R
	 5z/UvUJtrRifo7qwpzv6U0975x9iQ7JQ08WBPCnb+2WFquWFWDsdNgRLLnh9tmAEzS
	 KBNY0Ids49kMQ==
Date: Fri, 4 Dec 2026 11:16:36 +0100
From: Carlos Maiolino <cem@kernel.org>
To: linux-xfs@vger.kernel.org
Subject: [ANNOUNCE] xfs-linux: for-next is now ab1a77ab136c
Message-ID: <axKSlWHtxz_yTvrj@cronus.toxiclabs.cc>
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
      [df97161c296c] xfs: add __printf attribute to xfs_buf_alert_ratelimited()

Alejandro Colomar (1):
      [4a49de8bcbca] xfs: Remove incorrect use of '&'

Carlos Maiolino (1):
      [b8eae8dcf664] xfs: remove redundant extra assert from xfs_zone_gc_query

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

Kyuwon Cho (1):
      [5c95cd8530e4] xfs: reject a hole in a remote xattr value

Shida Zhang (2):
      [ba384c4130f6] xfs: factor out a xfs_getfsmap_del_cursors helper
      [ab1a77ab136c] xfs: optimize getfsmap by reusing and advancing the refcount cursor

Siddh Raman Pant (1):
      [171517815b9e] xfs: Fix duplicate assignment in xfs_alloc_read_agf.

Stian Halseth (1):
      [e51ca8b8ad51] xfs: mark union xfs_btree_key 4-byte aligned

Yifan Feng (1):
      [20aad2c2cca7] xfs: don't drop inode32 on a remount without inode32 or inode64

Zizhi Wo (2):
      [1b725788288a] xfs: remove duplicated xfs_attrlist size check
      [6d2077c162ef] xfs: remove duplicated xfs_rtginode_irele declaration
