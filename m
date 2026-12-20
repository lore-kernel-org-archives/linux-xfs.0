Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753954;
	b=MyforcVg4Yv26svINoWBM/NCKyY6RXyz/y5g+XEFHmYPRf7pGTfxo1jt9KgA471haZET
	 hj+qxjCP+nu1LIdhAKgZNKaf3KubDmmgmxxTE4c+imhU+US9UfTC46jBAmheXcSIeKMFL
	 aLRtKPSGo8naiysu+TZ1AFRcf6U5oEZYKsEfDvnDesPG9u27vSCs1ExUersBh83CuDPZn
	 vcCMF1gpikkN+QWrlpbbP/OezAZeREvHlHzulGQ5xq6GP2iIGQS7nAetY28FsLXuvefix
	 g4j75towu/KAWLd09g9PGIiIBnr3ESH7+WQON20gNVqSorPN8CZ3M9PG9+WOIK/oYlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zc+vwgUzwFhDfTR58dwXsMAmdAe3txBkaH9b1OI3jkc=;
	b=ZuIQq2krdQj6BorEpxFZE/LAkEZ9qHIgW0Hd/BT7hN+gOeZvdRzdvi2Nqos6UgQ07opn
	 dcyb6EpYWR5Ax3yuNIUpIk7+R55ZEK/02P5qy63FYUgjk2pSDUBYp0WClF+imYU0Ryf+1
	 zP6vinlm9tskZEEmSgCbcAAlUDSt5GU+5Zw1EDvr6XNNkSswmCsTcKOA+B8uRJ1yFyJPS
	 pq7MM0d9A6tmHNp1KgD/F6892UBt9nYfFG/G08nF4aCNlig/6QhAH/fb3iDoo4a5osD+s
	 pVdJHirm/puyHwOZHaZNx4LaORVsVaoQGcWAz87u280WYd5EY5jXc/sUvjejcJH375w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0bE4+dF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39250606A31A
	for <linux-xfs@vger.kernel.org>; Sun, 20 Dec 2026 08:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0bE4+dF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13B31F000D9;
	Sun, 20 Dec 2026 08:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753953;
	bh=zc+vwgUzwFhDfTR58dwXsMAmdAe3txBkaH9b1OI3jkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i0bE4+dFI2QRylGXoXRldqeuXTVjjp3vk4hjJttu+KaGTfzOqhrrBO4pyXrWM0zNQ
	 VaCgrQF7vU+STSVpNiZE3QUe9qT88dw6uUQGC3iYO0O099a6G058wEU342IAmKAK6o
	 FR33BNU95vz9iBBAzGxdR6kF5jt8o6nOfwDu92S8bNSarWq8Edn7Ltzl3GkWSRRhun
	 +INGwW21WOhOAxd60bd6/Q+CDHXe7fThk/0Zw2TdgGGO6RhF1+VQG6CfwlCkRFJDx3
	 l85eenxf/g3sYWdqVhtx+uomDYxukzvZBSHewB/5zpi6nPBZIuAZyUSGlGs5+5JZkl
	 0NmD+I/JPemqQ==
Message-ID: <sashiko-outbox-280153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] xfs: skip inode flush on project quota ENOSPC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunhai Dai" <daikunhai@didiglobal.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261220075227.89696-1-daikunhai@didiglobal.com>
References: <20261220075227.89696-1-daikunhai@didiglobal.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 08:05:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfs: premature ENOSPC when xfs_dquot_lowsp() skips project
  quota reclaim
- [Medium] xfs: project quota ENOSPC runs UNION blockgc scan across
  unrelated projects
--

commit de5bbf9311d539a362f5c5d769260dd41ffa8962
Author: Kunhai Dai <daikunhai@didiglobal.com>

xfs: skip inode flush on project quota ENOSPC

This commit tracks project quota reservation failures through the iomap
iterator private data so xfs_file_buffered_write() can route project quota
ENOSPC into xfs_blockgc_free_quota() instead of flushing all dirty inodes
and running an unfiltered blockgc scan.

Link: https://lore.kernel.org/linux-xfs/20240104062248.3245102-1-wenjian1@x=
iaomi.com/
Link: https://lore.kernel.org/linux-xfs/20240109061442.GD722975@frogsfrogsf=
rogs/

[Severity: Medium]
In fs/xfs/xfs_file.c, xfs_file_buffered_write() (line 1072) now routes
project quota ENOSPC into xfs_blockgc_free_quota() instead of calling
xfs_blockgc_free_space() unconditionally.  Can this cause premature ENOSPC
when xfs_dquot_lowsp() returns false for the project dquot?

xfs_blockgc_free_dquots() (fs/xfs/xfs_icache.c, line 1662) only enables the
PRID scan and calls xfs_blockgc_free_space() if xfs_dquot_lowsp(pdqp) is
true.  However, xfs_dquot_lowsp() (fs/xfs/xfs_dquot.h, line 184) only checks
whether remaining space below hardlimit is less than 1% of hardlimit.  When
a project softlimit grace timer expires well below the hard limit (checked
in xfs_dqresv_check() at fs/xfs/xfs_trans_dquot.c, line 780), or when a
buffered write chunk exceeds remaining quota while at least 1% of hardlimit
remains free, xfs_blockgc_free_dquots() returns 0 without reclaiming
speculative preallocations or calling xfs_inodegc_flush()
(fs/xfs/xfs_icache.c, line 1588).

This is a regression from the previous behavior where project quota ENOSPC
always ran blockgc and flushed inodegc before retrying, so valid writes can
now fail with ENOSPC while reclaimable space exists in the project.  Since
ctx.pquota_enospc already confirms a project quota failure, running a
PRID-filtered xfs_blockgc_free_space() directly for ip->i_projid would avoid
gating reclaim on xfs_dquot_lowsp().

[Severity: Medium]
In fs/xfs/xfs_file.c, xfs_file_buffered_write() (line 1072) passes a known
project quota ENOSPC to xfs_blockgc_free_quota().  Does this defeat
cross-project isolation on mounts that also enforce user or group quotas?

Because user and group quota failures return EDQUOT, ret =3D=3D -ENOSPC with
ctx.pquota_enospc set means only the project quota failed.  Passing this to
xfs_blockgc_free_dquots() (fs/xfs/xfs_icache.c, line 1648) runs a scan with
XFS_ICWALK_FLAG_UNION and adds UID or GID filters whenever xfs_dquot_lowsp()
is true for those dquots.  For any enforced user or group dquot with an
unlimited quota (hardlimit =3D=3D 0) and reserved > 0, xfs_dquot_lowsp()
(fs/xfs/xfs_dquot.h, line 188) computes a negative freesp against a zero
1% threshold and unconditionally returns true.

As a result, every failed buffered write in a full project synchronously
scans inodes in unrelated projects owned by the same user or group,
contending on XFS_IOLOCK_EXCL in xfs_icwalk_ag() (fs/xfs/xfs_icache.c,
line 1846) and stripping their speculative preallocations even though
reclaiming space outside the failing project cannot satisfy its quota.
Filtering strictly on XFS_ICWALK_FLAG_PRID | XFS_ICWALK_FLAG_SYNC for
ip->i_projid when ctx.pquota_enospc is set would avoid touching unrelated
projects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220075227.8969=
6-1-daikunhai@didiglobal.com?part=3D1
