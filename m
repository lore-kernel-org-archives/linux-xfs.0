Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704730;
	b=hmG3UBraR2F9cj1LfYXaIfVrPySHnFUJ0hBVRJPDxGCp+bCDe1BCpP79KyuHovQtt6lR
	 Cnf2TJd19iPEOBy+jrI5JHd5s4KdP5Psfukwxk17p05SWCYx4Tq38REkurcUL+gsUG53x
	 elXde/PTerufydckcNrhmyGGGbHhZmoSFrLGhZGzLBDLkpooupZlNbcNR2Moem1s1PPp8
	 9xD5iPZnEL7AXNQF4UinLPv1MD/GdmstKcrw/SbPDLGSInLwniXXKUiMqPeoYd8I/6Yrw
	 f1PoG0TKbob+fMrE5RV2+zOxAij6IZ0cr/wkv2i5EV+ayXBvtOnrNafxPdHkbOUhGNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lwmH9lEiD1tKEBALmWRDcGsvb9ezStZzkqcuBhKyUQ0=;
	b=M3PKy3zKmvUeBBeHJe3Ke1P7k3Gc++P+WPDpkxdJSY+pBxnWivaAnl2UoKMnF+KJw4Vv
	 A7v1yPh2w0ra+Fl7GVOn/h6quo/CKj2UXGr8h11qYU971COqKhGKdWQz18idvrS67clAl
	 ir9LG4Q4yM3Ozalzh45Vid+12T474fruEpoHjJcJRMGr8QdFEj0//ZAURO+K3ewGxTo4O
	 Ipmb66qyawRId5rLhL2/GV9ehcwgWK0o417Ei9aYb3SgDDRUBC8u+PXZNPGNYCXcIeqon
	 b0g0TGnnOR7pdcT8hE0mHAncYerE60eunW8UTmHOcPKcDnUMLcKb3lpLvUOTGlG4aNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy0QPrlC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E40606A686
	for <linux-xfs@vger.kernel.org>; Sat, 19 Dec 2026 18:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy0QPrlC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E0A1F000D9;
	Sat, 19 Dec 2026 18:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704730;
	bh=lwmH9lEiD1tKEBALmWRDcGsvb9ezStZzkqcuBhKyUQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zy0QPrlCSfoBzGFfuBP4Ws026dAYSE9gHlGpPq5G02lZ5w3K23ENZ9ldG8G2TEfOT
	 RT/e2GSIfbQnZlok5qz+7we/s9zgYDDtquqPkQNyZEnqI7cFByqHL3El/gf2mV/Ndb
	 DJJzSRkakY9oCTEJWmzNik1hwDjF4jJzNa7BLaeZ7ldPXUvWk7vb8yt7pshvnQ04IJ
	 4Sijeae7uTPuplg9CblbCU4HoksuztCR7wUP3OKVwI3CmKygBDZhgO0bouUR2I1chM
	 yLySKM2zxdoOyy+3eKCeM4qs7O+L7UxXMnI6Mx42LQRHqlpS192HDqxnyJEvVUdjL2
	 H3lo8fdOIz7wQ==
Message-ID: <sashiko-outbox-279766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] xfs: attach dquots before joining repair
 temporary files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrick Boettcher" <p@yai.se>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <30e0b6302a09338bf72f260f69e465a0bdb37955.1797702462.git.p@yai.se>
References: <20261215231734.1290225-1-p@yai.se>
 <cover.1797702462.git.p@yai.se>
 <30e0b6302a09338bf72f260f69e465a0bdb37955.1797702462.git.p@yai.se>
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
Date: Sat, 19 Dec 2026 18:25:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] xfs: dquot overwrite and refcount leak in
  xrep_tempfile_remove_metadir()
--

commit cd785887fef4950a50c7a89452e8a315a42820de
Author: Patrick Boettcher <p@yai.se>

xfs: attach dquots before joining repair temporary files

This commit attaches dquots before allocating the transaction in
xrep_tempfile_adjust_directory_tree() and looks up and attaches dquots
via xfs_qm_vop_create_dqattach() in xrep_tempfile_remove_metadir() to
avoid cycling the ILOCK on a joined inode.

> diff --git a/fs/xfs/scrub/tempfile.c b/fs/xfs/scrub/tempfile.c
> index 6340afcc22cf7..e606d7865c25b 100644
> --- a/fs/xfs/scrub/tempfile.c
> +++ b/fs/xfs/scrub/tempfile.c

[ ... ]

> @@ -263,30 +336,33 @@ xrep_tempfile_remove_metadir(
>  	xfs_ilock(sc->tempip, XFS_IOLOCK_EXCL);
>  	sc->temp_ilock_flags |=3D XFS_IOLOCK_EXCL;
> =20
> -	error =3D xchk_trans_alloc(sc, 0);
> +	error =3D xrep_tempfile_get_dquots(sc, &udqp, &gdqp, &pdqp);
>  	if (error)
>  		goto out_iolock;
> =20
> +	error =3D xchk_trans_alloc(sc, 0);
> +	if (error)
> +		goto out_dqrele;
> +
>  	xrep_tempfile_ilock(sc);
>  	xfs_trans_ijoin(sc->tp, sc->tempip, 0);
> =20
>  	xfs_metafile_clear_iflag(sc->tp, sc->tempip);
> =20
> -	/* Non-metadir files are accounted in quota, so bump bcount/icount */
> -	error =3D xfs_qm_dqattach_locked(sc->tempip, false);
> -	if (error)
> -		goto out_cancel;
> -
> -	xfs_trans_mod_dquot_byino(sc->tp, sc->tempip, XFS_TRANS_DQ_ICOUNT, 1L);
> +	/*
> +	 * Non-metadir files are accounted in quota: attach the dquots and bump
> +	 * icount, then bcount.
> +	 */
> +	xfs_qm_vop_create_dqattach(sc->tp, sc->tempip, udqp, gdqp, pdqp);

[Severity: High]
Can xfs_qm_vop_create_dqattach() overwrite already-attached dquots on
sc->tempip and leak their references?

In xrep_tempfile_adjust_directory_tree(), xfs_metafile_set_iflag() sets
XFS_DIFLAG2_METADATA before xfs_qm_dqdetach(sc->tempip).  Because
xfs_qm_dqdetach() returns early when xfs_is_metadir_inode() is true,
sc->tempip keeps its dquot pointers and references.

When repairing a metadata directory file with quotas enabled,
xfs_qm_vop_create_dqattach() here trips ASSERT(ip->i_*dquot =3D=3D NULL) on
CONFIG_XFS_DEBUG kernels.  On non-debug kernels it overwrites the
existing dquot pointers without releasing them.

The leaked reference keeps q_lockref.count > 0 and causes unmount to
livelock in xfs_qm_unmount() -> xfs_qm_dqpurge_all() ->
xfs_qm_dquot_walk().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797702462.gi=
t.p@yai.se?part=3D2
