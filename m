Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894864;
	b=MZfrxFxBGWePLMtB6qafMleE/QMHOBnZITF+3LuDR66/0S4+3XzpvOWOJGn4bXNemC5P
	 SJX4fc5mhi1ZTllbb+77TzNUe3Dj5yrfLzzoujtR3wUivOdqtS6A2VR1bcAHgjxcvPk5t
	 dm0zErYW/++eLekH/S2B7kwScFzrfmx8gS7VyEaSqFbhl0uYzF4g4Vu0ebh6LdIJEjY73
	 v7L5rCDmXT20vvsyf6Q7E09it+/b1PcBjgofy8lSccGtC28KZ+VCUsq7NZSvD0LwDEl/J
	 caeIOa323ybwbMqU5WFAFp7xgr6fG4lccclCc7ILDQr+FiwXCAH+cf0zrehdQZ6l55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OMT+SPpQ89wYh9O75YodW00HLgGnUJYdsXUNwG/o1r8=;
	b=QwqrSajTw7n8J3ix9RuXhLg57y180hyjA5RZxP7JeMI3DcfCMWVCxg0Q09STPrbnRptZ
	 vqOn+/W7vHxTKO5E3DorpOM+gEfs6TWfn5FZR8LoPi0jPbvNkGY7dlwnGrleJe5k3q4ef
	 4cN0m4TRTrhIxP4TVxdhmDOk+2IOAhD1ekBdwOaMSnx7FWEvO0kL7tVYh+L+UP0JPjB9M
	 sffd0RnNOf2RpJEQEoWUWOMhPgsL6XRt4L7Hbjyp1O9LWInNYVhmB3IE6ZdLiqJ2AGGVN
	 guySnJ4rL1/mHjT7aU6tjjSYHOaN/Z1j/qX0sXtLgriG5VojgTTCaX3STaKLPP5yZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+QdxE8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93622606A31A;
	Mon, 21 Dec 2026 23:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+QdxE8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37251F000D9;
	Mon, 21 Dec 2026 23:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797894864;
	bh=OMT+SPpQ89wYh9O75YodW00HLgGnUJYdsXUNwG/o1r8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j+QdxE8lhFydlgh7eJuOsVfeAonZuU7uOCgH95qKhcTgFkz7Wvaco4wW3IxVnGlVV
	 eacpEiInvy9m9h8Eu0uS3Vzrgw4Bb8rV0FpRN91/f9al2VqlVfvEsTUHu7nsidouSW
	 gQcRtUd5T6X5nXsiejbMPgZpcH+ET6XYfa6AB69lfIERkWcu54T0U/gQyJr2CgT9zQ
	 nPcwOWIk3Or8Z/ZIaWNXWW6wS7dudO1L623ceKAVNyKTh5RC+vp/C4MOHszB68ESkf
	 Qs36jki9imh2EdkwjgbTTfGJ+VIUYeETE2AUSTXl7maTqwxWV1QX8bB7rAiVGg58LU
	 Vvxr6s271yDCw==
Message-ID: <sashiko-outbox-283465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v23 24/27] xfs: scrub fsverity metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-25-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-25-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 23:14:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] xfs: xchk_fsverity_activate() skips checks when fsverity_info
  is cached
- [Low] xfs: xchk_fsverity() swallows non-corruption xfs_iread_extents()
  errors
- [Low] xfs: unlocked i_diflags2 reads in fsverity scrub race with ILOCK
  writers
- [Low] xfs: commit message contradicts fsverity scrub error and
  bad-fork handling
--

commit 1d450afbb1e5ded393c3a2ed133dd1df267f7ef3
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: scrub fsverity metadata

This commit adds the XFS_SCRUB_TYPE_FSVERITY online scrubber, inode health
flags, and scrub stats/trace entries to check fsverity metadata on regular
user inodes.

> We can not always check the descriptor, if data fork is damaged, we mark
> inode as fsverity-unchecked. The other case is if kernel don't have
> fsverity compiled. Also, runtime errors returned by core fsverity are
> also lead to unchecked state (signature policy, missing key etc.). The
> fsverity-unchecked scrubbing state just prints warning to the user.

[Severity: Low]
Does this paragraph accurately describe how xchk_fsverity_activate() and
xchk_fsverity() handle damaged data forks and runtime errors?

A damaged data fork sets XCHK_VERITY_BAD_FORK rather than
XCHK_VERITY_UNCHECKED, which reports XFS_SCRUB_OFLAG_XFAIL and
XFS_SCRUB_OFLAG_INCOMPLETE without a warning.  Neither state marks a
health flag on the inode because XFS_SCRUB_OFLAG_INCOMPLETE skips
xchk_update_health().  In addition, runtime errors such as -ENOMEM or
-EIO hit the default branch and abort the scrub directly rather than
entering XCHK_VERITY_UNCHECKED, which only covers enumerated capability,
signature policy, and keyring errors.

> diff --git a/fs/xfs/scrub/fsverity.c b/fs/xfs/scrub/fsverity.c
> new file mode 100644
> index 0000000000000..7000ea4619b6f
> --- /dev/null
> +++ b/fs/xfs/scrub/fsverity.c
> @@ -0,0 +1,232 @@

[ ... ]

> +static int
> +xchk_fsverity_activate(
> +	struct xfs_scrub	*sc)
> +{
> +	struct xchk_fsverity	*fsv =3D sc->buf;
> +	struct inode		*inode =3D VFS_I(sc->ip);
> +	int			error;
> +
> +	fsv->state =3D XCHK_VERITY_OK;
> +
> +	/*
> +	 * Use the ondisk flag instead of IS_VERITY() because repair clears the
> +	 * ondisk flag but leaves S_VERITY set until the inode is evicted.
> +	 */
> +	if (!(sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY))
> +		return 0;

[Severity: Low]
Can this unlocked read of sc->ip->i_diflags2 race with concurrent writers
holding only XFS_ILOCK_EXCL?

CPU0                                CPU1
xchk_setup_fsverity()               xfs_vn_update_time()
  xchk_ilock(..., XFS_IOLOCK_EXCL)    xfs_ilock(..., XFS_ILOCK_EXCL)
  xchk_fsverity_activate()            xfs_trans_log_inode()
    sc->ip->i_diflags2 & ...            ip->i_diflags2 |=3D XFS_DIFLAG2_BIG=
TIME
                                          <-- data race

xchk_fsverity_activate() holds XFS_IOLOCK_EXCL without XFS_ILOCK, while
xfs_trans_log_inode() and xfs_iext_count_extend() modify ip->i_diflags2
under XFS_ILOCK_EXCL without XFS_IOLOCK.  xchk_setup_fsverity() also
reads sc->ip->i_diflags2 without any inode lock when calling
xfs_is_internal_inode() on metadir filesystems, creating a KCSAN data
race on the 64-bit field.

[ ... ]

> +	error =3D fsverity_ensure_verity_info(inode);
> +	switch (error) {
> +	case 0:
> +		/* fsverity is active */
> +		return 0;

[Severity: Medium]
Can xchk_fsverity_activate() silently skip on-disk descriptor validation
and data-fork sickness checks when fsverity_info is already cached?

fs/verity/open.c:fsverity_ensure_verity_info() {
    ...
	if (vi)
		return 0;
    ...
}

Because fsverity_cleanup_inode() only runs during VFS inode eviction in
clear_inode(), any verity inode that was recently enabled, opened, or
previously scrubbed still has a cached fsverity_info.  For those inodes,
fsverity_ensure_verity_info() returns 0 without reading the on-disk
descriptor, and xchk_fsverity_activate() never checks XFS_SICK_INO_BMBTD
or XFS_SICK_INO_BMBTD_ZAPPED on the success path.

As a result, online scrub reports XCHK_VERITY_OK and marks
XFS_SICK_INO_FSVERITY healthy even if the on-disk descriptor is corrupt
or the data fork is sick.  Even without a cached fsverity_info, an inode
with XFS_SICK_INO_BMBTD set elsewhere in the data fork still returns
XCHK_VERITY_OK if the tail descriptor reads cleanly.  Checking data-fork
sickness up front and re-reading the on-disk descriptor regardless of
cached fsverity_info would avoid stale results.

[ ... ]

> +	if (!(sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)) {
> +		if (xchk_file_looks_zapped(sc, XFS_SICK_INO_FSVERITY_ZAPPED)) {
> +			if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
> +						   XFS_SICK_INO_BMBTD_ZAPPED) ||
> +			    xfs_iread_extents(sc->tp, sc->ip, XFS_DATA_FORK)) {
> +				/*
> +				 * We cannot find the orphaned metadata until
> +				 * the data fork is repaired.
> +				 */
> +				sc->sm->sm_flags |=3D XFS_SCRUB_OFLAG_XFAIL;
> +				xchk_set_incomplete(sc);
> +				return 0;
> +			}

[Severity: Low]
Should non-corruption errors from xfs_iread_extents() be returned to
userspace instead of being converted into XFS_SCRUB_OFLAG_XFAIL?

xfs_iread_extents() can fail with runtime errors such as -ENOMEM when
loading bmbt blocks, not just corruption errors.  Treating any non-zero
return as a boolean swallows those failures and reports a successful
ioctl returning 0 with XFS_SCRUB_OFLAG_XFAIL and
XFS_SCRUB_OFLAG_INCOMPLETE, unlike xchk_fsverity_activate() and
xchk_fblock_xref_process_error() which propagate runtime errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D24
