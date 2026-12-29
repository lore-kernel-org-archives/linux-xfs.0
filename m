Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529944;
	b=XXoZZRTBK42X/GWPd50/AC2tgfgknY8ttFh7gCJF8PAefyC/jzp2lLGqoyf8BfUKtM69
	 dSJ8G3x2Jz2nh2/3VfqZadr5pShyro5e8llF04K2OLuVC5WxmLG4wTq/KWevYqtqhFxEi
	 vXdFwpVzfd5GKHYPDsBJCnDgo1yfp54tLsk27ZVWIkKWF7yjegNXAZXG6AeMx8wq/HjCO
	 IexhFw19hI6KkHPg1Xs7fmODkwVZnTFE44EZsVZlAcvzfiYrlGgmX5qaConTDJJajkm+2
	 fEqQvPVs+WdbSPMLIGILUliAFQ93YkO43Tb90ocOk0s5Yv7iehX9ywUowDolZE5xLyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7qtJCvYgiE0fLa24FMexQZLwHC4hh18me2LW28g/AOI=;
	b=xNer0oBtJc5v0NfYP998RekiWwxc9Vf34B9kb5xLK2Me1lltBk3TLDIlo4AKlP9NxyoC
	 cz7n5bWiGPNgOsQtxGWj5HnN55oG1AfZmAU8mtl80DPDfuuSgvTzCqMujphA0lXqiuT0N
	 5z9v9tBdE3UIaQlhbDRHvRCaAxkHoFI8P1yEhiqz7b08F83o1K22OYIGDm4eLzy/EsN0j
	 c9VZ02dzq5NLFlSnCH9d3lgmPK2GMHXw48sqzqBTzraiyKqHHb/WDP5SvnWb6a3WHR+uM
	 V55dRkxBroZgF/T25gju9m7uSmdejuZA7hCCrNXiq+TLSSNqbtMfG0ZKhgbuxg61mnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jettkn+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78F9606A31F
	for <linux-xfs@vger.kernel.org>; Tue, 29 Dec 2026 07:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jettkn+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639531F000D9;
	Tue, 29 Dec 2026 07:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798529944;
	bh=7qtJCvYgiE0fLa24FMexQZLwHC4hh18me2LW28g/AOI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jettkn+lf0vKNEqyWuNBwRa1EfAdwPm8wxgKLCzSKxZZgEaiS6rmQG0xQGszN8Acq
	 LXEoWYXwk/FJA6r00IrwuYywTpXoGJuIoSsXVlM0/kV+KjrP9HkoBb/OTEqMrlxaFh
	 unwgyx3LaRIginaqHQ/MizksDPxOMRgv6P9qvWwb0DlY6x6bxzXZqCAEdgkpBXNeUF
	 NydEFk7DpdNVtOU4Q2qhUJB/Y3P+tr03Qxwp7wEz+gKNvVhWryabZ0iy0BwKK0I6pO
	 cTCSwIIocoQxmoRsC3h5u99WSeo9A9zSQe4Tcib2k6rOuR+Zm9AO/NCeE3y/VES79m
	 DkhYcAJJQ/Dcw==
Message-ID: <sashiko-outbox-291255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: use a NOFS scope when reading dquot buffers under
 q_qlock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yafang Shao" <laoar.shao@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261229073027.5602-1-laoar.shao@gmail.com>
References: <20261229073027.5602-1-laoar.shao@gmail.com>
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
Date: Tue, 29 Dec 2026 07:39:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] xfs: commit message and comment misstate xfs_dquot_read_buf()
  callers/deadlock
- [Low] xfs: missing Fixes trailer for commit ca378189fdfa
--

commit d35c4db2d770201a3e9b126e7404de301fa9bea5
Author: Yafang Shao <laoar.shao@gmail.com>

> xfs: use a NOFS scope when reading dquot buffers under q_qlock
>
> xfs_dquot_attach_buf() is always called with dqp->q_qlock held, and it can
> be invoked with tp =3D=3D NULL from both xfs_qm_quotacheck_dqadjust() and
> uncached dquot lookups. In these paths, no transaction (and thus no
> PF_MEMALLOC_NOFS) context is established.
>
> The xfs_trans_read_buf() call inside xfs_dquot_read_buf() may then alloca=
te
> an xfs_buf while q_qlock is held and trigger direct memory reclaim, allow=
ing
> filesystem/dquot shrinkers to recurse back into XFS and deadlock on the
> same q_qlock against kswapd or other reclaimers.
>
> Wrap the xfs_trans_read_buf() call in a memalloc_nofs_save()/
> memalloc_nofs_restore() scope so backing memory allocations for dquot
> buffers always enforce GFP_NOFS semantics.  Transaction callers already
> have PF_MEMALLOC_NOFS set, and nested NOFS scopes are harmless.
>
> Signed-off-by: Yafang Shao <laoar.shao@gmail.com>

[Severity: Low]
This looks like a bug fix for the non-NOFS dquot buffer read path under
q_qlock introduced when xfs_qm_quotacheck_dqadjust() started calling
xfs_dquot_attach_buf(NULL, dqp).  Should this include:

  Fixes: ca378189fdfa ("xfs: convert quotacheck to attach dquot buffers")

> diff --git a/fs/xfs/xfs_dquot.c b/fs/xfs/xfs_dquot.c
> index 6d22ead562da5..5d7c872546529 100644
> --- a/fs/xfs/xfs_dquot.c
> +++ b/fs/xfs/xfs_dquot.c
> @@ -1271,11 +1271,22 @@ xfs_dquot_read_buf(
>  {
>  	struct xfs_mount	*mp =3D dqp->q_mount;
>  	struct xfs_buf		*bp =3D NULL;
> +	unsigned int		nofs_flags;
>  	int			error;
> =20
> +	/*
> +	 * The caller holds dqp->q_qlock. Unlike transactional callers where
> +	 * xfs_trans_alloc() has already entered PF_MEMALLOC_NOFS context,
> +	 * tp can be NULL here (e.g. during quotacheck or uncached dquot
> +	 * lookup), leaving allocations with __GFP_FS enabled. Use a NOFS
> +	 * scope to prevent xfs_buf allocation from recursing into filesystem
> +	 * reclaim and deadlocking on q_qlock.
> +	 */

[Severity: Low]
Are the caller and deadlock descriptions in this comment and the commit
message accurate?

xfs_dquot_read_buf() is only called from xfs_dquot_attach_buf(), and its
only tp =3D=3D NULL caller is xfs_qm_quotacheck_dqadjust().  Uncached dquot
lookups go through xfs_qm_dqread() -> xfs_dquot_disk_read() without
holding q_qlock and never call xfs_dquot_attach_buf().

The dquot shrinker also never takes q_qlock: xfs_qm_dquot_isolate() uses
trylocks and xfs_qm_dqfree_one() locks qi->qi_tree_lock.  Allocating with
__GFP_FS under q_qlock instead inverts the qi->qi_tree_lock -> q_qlock
lock order rather than deadlocking directly on q_qlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229073027.5602=
-1-laoar.shao@gmail.com?part=3D1
