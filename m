Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889645;
	b=h23W+6nyIMTAwU0uApUmTXdkkCIzlZhSqDhkCd5fixP02sg0SQ3SA1bbsJY0iuQgGBgo
	 NveG+Nzj/7qvyblz1akLbLyQaYuMby8gz9/8oy+4ODD3U+ixuU5IkCdny1+YcMoVCnAve
	 mTs3dXRbK2+giACz3s2Ogdqhgzzzd31caAw1rc393r2vnESnopjX03G0MWdnOagXPtPnK
	 JeFD1IeJC7fJC0Em6xHgHPevHqlc8wM15MbWZ35xw/bhWl8l+z94KOZIo70/Vj0ShWwa9
	 e/vCL6usrnANxeRsFfiqI+caM6U0Fd9gpUAmnDbACgOqXUssDL1EAtJWGmLDUtrwHHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DzQjgI5azMgs9Qyb8/5l9emwNdriZi0sBS4clcu7HlA=;
	b=KQArZxSMSPTOhUhFwdtVVztHwLNHDgFxv63fSc2rCIyy6QNdWGkUu3kwuzTN7i5z1EOS
	 86b8ZKWKe5dlIpnRrLKzAqSPWDSa6Pn+yvVsWX9qjDzoge6it/iH5kF+X7SC1SMUUz78k
	 7zjJW2ttv+vmdvmoX3wsXw4WpDC7j0Ky6fGU6mVwft1aafHsgf4FM/pL9yuuivmordj5I
	 T+UUmL30PgTM9gs0YUKRxfXu3VUjqCVJjbvlAcjKcHQy90CfUAQK/ovn4APrLROX8MOX5
	 q+z8mejEYNj74KyVAQtmsSnyfa4vQ2/wxc42kHYqmUh7Npdh4jlsosu1athnirfIIkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlFxGf1Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E05606A31A;
	Mon, 21 Dec 2026 21:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlFxGf1Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE5051F000D9;
	Mon, 21 Dec 2026 21:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889645;
	bh=DzQjgI5azMgs9Qyb8/5l9emwNdriZi0sBS4clcu7HlA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RlFxGf1Zi1o2+vyXBD0qwcGrjulCt8rFz0H2/+OBE9VfvnjatjI9M8nl/LFWn+Qtg
	 FlsSQ3ZJIdUA2/jlW8r2WuDdw2ZBpMRVQEY5BgM274vOjAijvw0D30hpOQysAuVTtW
	 wVY6P+P1+qfABnzmSYd2cNvMEV3M88njQHkm97bVclevqp2c8G0HDmTKONYvaVtRp7
	 gp3IAYCfXIWh1VGWXhEYU85V8o3JJWa0xiIM9XoR9mzD5VW7Ipo5N1jIrPbE1fff7/
	 JCG4VyrUg0OuppphTE1d+eYYCTau2Hjs/xhWUCXHvowLLkdIqf/+R4MblJifez86Ld
	 I2Ee0mYOAGLdA==
Message-ID: <sashiko-outbox-283362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v23 16/27] xfs: handle fsverity I/O in
 write/read path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-17-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-17-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 21:47:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xfs: lockless fsverity flag check ordering race in
  xfs_report_dioalign()
--

commit 1e0906512466f18f2d7dcecd35b878cabc235afb
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: handle fsverity I/O in write/read path

This commit adds helpers to identify fs-verity metadata offsets and sets
IOMAP_F_FSVERITY in xfs_bmbt_to_iomap() so iomap handles fs-verity metadata
reads and skips size updates on metadata writes.  It also updates
xfs_ioend_is_append() to return false for fs-verity metadata I/O.

> diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
> new file mode 100644
> index 0000000000000..c7e30e4ce0ac1
> --- /dev/null
> +++ b/fs/xfs/xfs_fsverity.c

[ ... ]

> +bool
> +xfs_fsverity_is_metadata(
> +	struct xfs_inode	*ip,
> +	loff_t			offset)
> +{
> +	struct inode		*inode =3D VFS_I(ip);
> +
> +	if (!(fsverity_active(inode) || fsverity_is_building(inode)))
> +		return false;

[Severity: Low]
Can the lockless fsverity_active() || fsverity_is_building() check in
xfs_report_dioalign() race with FS_IOC_ENABLE_VERITY completion and report
non-zero DIO alignment on an fs-verity file?

In commit "xfs: don't report dio_mem_align and dio_offset_align for fsverity
files", xfs_report_dioalign() checks S_VERITY before I_VERITY_BUILDING
without holding inode->i_rwsem, XFS_MMAPLOCK, or inode->i_lock:

fs/xfs/xfs_iops.c:xfs_report_dioalign() {
    ...
	if (fsverity_active(VFS_I(ip)) || fsverity_is_building(VFS_I(ip)))
		return;
    ...
}

enable_verity() transitions those flags in the opposite order, setting
S_VERITY inside end_enable_verity() before clearing I_VERITY_BUILDING under
inode->i_lock:

CPU0                              CPU1
xfs_vn_getattr()
  xfs_report_dioalign()
    fsverity_active() -> false
                                  enable_verity()
                                    end_enable_verity()
                                      inode_set_flags(..., S_VERITY)
                                    spin_lock(&inode->i_lock)
                                    inode_state_clear(I_VERITY_BUILDING)
                                    spin_unlock(&inode->i_lock)
    fsverity_is_building() -> false
    stat->dio_mem_align =3D ...     <-- non-zero DIO alignment reported

A concurrent statx(2) requesting STATX_DIOALIGN or STATX_DIO_READ_ALIGN
during this handoff can transiently return non-zero dio_mem_align and
dio_offset_align even though direct I/O is not supported on fs-verity files.
Checking fsverity_is_building() first followed by smp_rmb() and
fsverity_active() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D16
