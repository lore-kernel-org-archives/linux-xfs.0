Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704130;
	b=XDuCy58SUfbxioxUvDn3D1aW1YOPjxMYjOneY9+oJ7EE5QxYR0BytEnWjtiO6/Qwo2Oj
	 nVU6tnnJ9TE80wd+g0ExZEJ6izhlP7sD1cWaYQkOZnZKVHqUPkXsV/dss5PDl9vRqKDZr
	 mn9u67NFgrg08st109Xzan4RdvgTWG5T5E0UWnHejcbIu1pmaAojyouDqM7z+TlRCjvEI
	 vuz5zIh0vkQSKsYs6knxNPHlZWLPlXRlkY3fN40FTKGepzSu3YtbW6taM58udjwtI8LSP
	 VVyuLzMp5n8ee4UY+SBzlSwWhYodtsQYn0/7URmgTAD2JEl2ycI+AnSBVVh7GAADW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704130;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-GND-Sasl:X-GND-Score:X-GND-Cause:
	 X-GND-State;
	bh=KVDQLBkTB1jIuQlc4l4AjPxhrYLXuc2JOdfzf2FvTy8=;
	b=Zxto+P30umojrqQKrrf1keEYh3RhNKPRf1d2CjhnFU5boIGYrSX9z356g50mtZOsS5RI
	 vNacMwb81eOW/U3QqHdM8NNLwwN7haCLN0wB+0XAvAhYrRMUt7DrodBu1XPDLeeF6QFI5
	 w10WC+VdmyAHyaoyqpMHm8EYwKuG+fLLeeOOpoVOqx3HpdHfFYuUGfaQyqzhopQfzBgjk
	 JwEX/J0422TdyoKkSgUinkhB86aFhqapY/TP80mQLC4xoqaBsobkAwosI0aoCNU0beAcT
	 iXiDuOqgXBHEVpnOIXgbBFWDM1/hyTZXNK6ItkLG7hsXMn4+JSBUvvLIvAVrsoO2QqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yai.se;
	spf=none smtp.mailfrom=yai.se;
	dkim=pass header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=hRGwEGoH;
	arc=none smtp.remote-ip=217.70.183.195
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B711606A338
	for <linux-xfs@vger.kernel.org>; Sat, 19 Dec 2026 18:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B711606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yai.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yai.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=hRGwEGoH
Received: by mail.gandi.net (Postfix) with ESMTPSA id D1C3F22005;
	Sat, 19 Dec 2026 18:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yai.se; s=gm1;
	t=1797704120;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KVDQLBkTB1jIuQlc4l4AjPxhrYLXuc2JOdfzf2FvTy8=;
	b=hRGwEGoHFwI3eapsds/YHIyDv3BcB/mIPrBkNg/0M/2Xvf10DRIuqIUCL60lCqBMWGslRj
	5juwJ97thOu71sEOQ7uDm1210nCLx47ZeRbwmZu3+xaMm4XOZMqNpGMv7Y70FN9Aj27Kpr
	wWnDHPl4JkfflLdmo0YTA8MZF9xo/b3f0Wl1qPzy5dK6MM2ux8OnjV8ZjeHbzkNo2yFlQY
	CYMmbtDhJIY/N1seJDyODLWHL86Nttfvp6Xz3QKIS90sOUevwA5HuzIbtMvVsEzAFzZwFo
	pPe5qtQjRGkiiZr89qR1S1OYMCWztVoc2PcHtjxCrBvL/B3rRLoHdAsjMJNCAg==
From: Patrick Boettcher <p@yai.se>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	Jerome Bertorelle <jerome.bertorelle@vsora.com>,
	Dave Chinner <dgc@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	"Darrick J . Wong" <djwong@kernel.org>
Subject: [PATCH v2 0/2] xfs: attach dquots before joining inodes to transactions
Date: Sat, 19 Dec 2026 19:15:03 +0100
Message-ID: <cover.1797702462.git.p@yai.se>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215231734.1290225-1-p@yai.se>
References: <20261215231734.1290225-1-p@yai.se>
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
X-GND-Score: -100
X-GND-Cause: dmFkZTFpjkRwlOg0f6HCsXCiftrucDacmq6VnE2EnPllttXSs/sYPEukk6ut4v+bvyBheqgLFGuJNbuS0VHfh3hsSZ/OjY3ZYS4gXTH57Hpn2kHDzIxdp5q9qV0rC9g/sYlC3NaR3eHzEMLx7IJfRL9M+shsUUil/t7QCbaYzglaNgwOvhpT2c4MPMN8tfK0GodeCxWLNmxR2rnIyPuxc2SahkKMNoIUdc5NALyL6UOMdy8r1t+F6VM9FiI63Fpuua1vp6ItT4FT62LxQ8wwNb6/BAh1RmL15sMyW6oV5Hul6EP7qJ9t4kJHoEFNkE97puAZmA2V4+JHh0rwds+sEtn+Au5eEZGLE5YhSXGSGlqSF79+2ox3fUNMnz1J/2bkbHYjt8rUbaqjBUgcr2FunWDD/FBBqFnf7Q1YYYGR/Nl0SRF+LEX1jsr5xO2TEVPidIYbLBp7Of7WWkuPR2AhY+ya/VTnFcIi104zEuvJJGhOW0q5XYxi+2pVJWFINdwL9xbsY+BCfsgVZlkdCb5pYQmDJK/pTgLejB7PEDfaa6BpA4XlNHV9vL6KmShqfUGoCTGc+dSmjJ12sb7ntxrUXopPUbHzxx5PDfjoyk6bcQ5jeUcwId+5p49jsRSS2zEo+7W+Qyr3L2NgO/ISY0mr3wByqwos+TFboHd8qSS8/Aiyq/XQig
X-GND-State: clean

Hi,

this is v2 of the fix for the transaction item list corruption reported
in [1].  Carlos has seen it off-list and suggested posting it here.

v1 fixed xfs_trans_alloc_inode() only.  As Dave Chinner pointed out, the
same ordering exists in more places: the inode is joined to a
transaction, and the dquots are attached afterwards, which can cycle the
ILOCK of the joined inode.  v2 covers every such place I could find:

 patch 1: xfs_trans_alloc_inode(), xfs_trans_alloc_ichange() and
          xfs_trans_alloc_dir()
 patch 2: online repair, xrep_tempfile_remove_metadir() and
          xrep_tempfile_adjust_directory_tree()

Changes since v1:
 - fix all instances of the pattern, not only the one we hit (Dave)
 - online repair in a patch of its own, so that patch 1 backports to
   kernels without that code (Carlos)
 - Fixes: 3a1af6c317d0 for xfs_trans_alloc_inode() as sashiko-bot
   proposed, and one tag per further helper
 - shorter commit messages (Carlos)

Testing, on xfs for-next (22d6f14a698a), x86_64, one machine:
 - our reproducers hang the unpatched xfs module and complete with
   patch 1 alone and with both patches.  They do not reach the code of
   patch 2.
 - fstests -g quick -g quota -g clone showed no new failure against the
   unpatched module (generic/615 is flaky here with and without the
   patches).  That run was done on both patches as one change, before
   the split and before the comments were shortened; it was not
   repeated for patch 1 alone.
 - fs/xfs also builds with CONFIG_XFS_QUOTA=n, and W=1 shows no warning
   in the changed files.

Not tested: I have no test that shows the changed functions of patch 2
being executed.  It went through the fstests online_repair group
without a new failure, but that proves little.  It changes how the
dquots of the temporary file are looked up, so it needs the eyes of
somebody who knows the repair code.  No lockdep or KASAN run, no other
architecture.

The reproducers are with Carlos.  An fstests case for this is ready; I
will post it once the fix is merged, and can send it privately before
that on request.

The debug check discussed in the v1 thread is not part of this series.

The analysis and the patches were made with the help of an AI coding
assistant.  We reviewed them and ran all tests on our own hardware.

[1] https://lore.kernel.org/linux-xfs/20261215231734.1290225-1-p@yai.se/

Patrick Boettcher (2):
  xfs: prevent adding the same inode to different transactions
  xfs: attach dquots before joining repair temporary files

 fs/xfs/scrub/tempfile.c | 98 ++++++++++++++++++++++++++++++++++++-----
 fs/xfs/xfs_trans.c      | 43 ++++++++++++++----
 2 files changed, 121 insertions(+), 20 deletions(-)


base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
-- 
2.55.0

