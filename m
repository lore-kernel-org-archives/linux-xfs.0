Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405122;
	b=V+3faWdNEHSpouInZboGl49S+eNhLbltSBEFu5Fdk3r87n9thFl1uKbHz7wEtggBTgIS
	 emXVXC8+IHXMNULV2gpYZyvq+TN0pJnmWhJewFtibTY24CMEHI7h1Hj2zS/AhlHqz/nSV
	 A1aFJboP3VtakV5nCE0phPe5w0aHiA7CibukO36qgYDZkqsLqpSi+mG7+Q7ZcNbJtp4/7
	 N8g5yFdlrCzsQFRuPnWO9hoUhlcckFax/49ZupeGM0TTRhdzWC7btABS0WcQp6FA2u8lz
	 tn7509hvU7sOxeFr07VIFPs1cUC5ZTbANtA3aeT524GiDgU/cPXeA8UspSPkSFcJzxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=9HKWRifPKFtfzSKfFm6xXt+WG8PQ8HhCLCEFrxKUGBA=;
	b=2fnwNVcswrHKho+O+I292HFeXJK996N+IOFrlrzIejgrKckufj585Bhtaqxge6OXSBgV
	 IsystbQ3XPlVdZs00OxBp+2hOeCqzQZJ7jLCiLf5pSun/Ww65YVyEwdRu9494vHD4l2gr
	 zV2pGvGCdKRi1S/aavmWVFfRqTCj8WeaJFAV+Io+OT0DHnrZOXp4YX+Osmpq3gkQLudKp
	 WxDzkqqo/xkqnest4lYqExzookvwBc9kj2CXSVCpE5idL8PsYmN9FY7G03+ivp8KtOqW7
	 wLG0OzqdPnQ4yVPHm45gSyoEC3WYgxofmO9cvLA4qrq464bFO9UGxpTENBnsSzdZQEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coH46TBo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E667606A698
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 17:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coH46TBo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29FA21F00A06;
	Fri,  4 Dec 2026 17:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405121;
	bh=9HKWRifPKFtfzSKfFm6xXt+WG8PQ8HhCLCEFrxKUGBA=;
	h=Date:From:To:Cc:Subject;
	b=coH46TBop1sp1k6c8SSyqceXD6eZS3DPH+heK/jv8ArB+s9+kC70GL6k6EwaShbiS
	 F7pIU1iNHvxWLQS5x0xEddILTovjn4DpaOArUWXYgmM4yKReQFlpoKVgRancWhBXB8
	 GPmyUgYwc9+JqnAcY70aKEqkzx71U1t1nTABaq0TcTyY5VBOYyg8Vxr0eMpIjgKrXS
	 U4psmeJLeVgw4RFGscBJo6qPV7QqFdZ553xDtTGFmM+ponwkSx3UIV24r8eAFmu2wB
	 7vG8SylDYIn6j5kR+I6RToSQS9O55f8ZpH/xXwXW6FPaaT+uC8UkYgC83768JnD1rL
	 BDrd49SVCr2Rg==
Date: Fri, 4 Dec 2026 18:25:18 +0100
From: Carlos Maiolino <cem@kernel.org>
To: torvalds@linux-foundation.org
Cc: linux-xfs@vger.kernel.org
Subject: [GIT PULL] XFS: Fixes for v7.4-rc6
Message-ID: <axL1pbLFOslQ5Eij@cronus.toxiclabs.cc>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello Linus,

Could you please pull patches included in the tag below?

An attempt merge against your current TOT has been successful.

This pull request is relatively short and includes fixes for xfs's
reflink feature, RWF_ATOMIC support, an uninitialized variable and
another wrong function argument.

Thanks,
Carlos

"The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  git://git.kernel.org:/pub/scm/fs/xfs/xfs-linux.git tags/xfs-fixes-7.4-rc6

for you to fetch changes up to c4f79502c168f1694109ab91afa5e57a678787e1:

  xfs: force all shared extent swap to use rmap shared path (2026-12-01 11:53:52 +0100)

----------------------------------------------------------------
xfs: fixes for Linux v7.4-rc6

Signed-off-by: Carlos Maiolino <cem@kernel.org>

----------------------------------------------------------------
Carlos Maiolino (2):
      xfs: move _right_neighbor_result trace before erroring out
      xfs: force all shared extent swap to use rmap shared path

Chris Mason (2):
      fs: validate atomic writes after O_APPEND and limits
      xfs: recheck direct write alignment after write checks

Eric Sandeen (1):
      xfs: pass proper leaf argument from xfs_rtrefcountbt_broot_realloc()

Ian Rogers (1):
      xfs: initialize error in xfs_getfsmap_rtdev_rtbitmap()

 fs/ext4/file.c                       |  4 ---
 fs/read_write.c                      | 13 ++++++++
 fs/xfs/libxfs/xfs_rmap.c             | 14 +++++----
 fs/xfs/libxfs/xfs_rtrefcount_btree.c |  3 +-
 fs/xfs/xfs_bmap_util.c               | 60 +++++++++++++++++++++++-------------
 fs/xfs/xfs_file.c                    | 59 ++++++++++++++++++++++++++++-------
 fs/xfs/xfs_fsmap.c                   |  2 +-
 7 files changed, 111 insertions(+), 44 deletions(-)"
