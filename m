Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798531351;
	b=DrSLquB08gANxiZxmg+8GY5t06fs2L4nmO78QKva0K6k2UGijufC/0+IgeZtsnnwHr4y
	 wzd+Vf8Z2mvGbuxXk5GzbgU6PlBdl/9WYr4K6JaIyeI/MHHOHu9EthXqTm7owppqmQeyT
	 E1yVbR2qtGELrOPE5Du+ZCvMBEMlvT0cpby6Q3eZ/4sYBFoSBqqOsGE8B83IXxHXFyxK7
	 m3kuYVvFFFeULEmtxiWD8axolHYpTtu/YypiOi4OMXq2XIqYYDzQNOVOC8uBBBExrzM4c
	 HrHOFrTOnJ6MrS2v3EBYHn3kJd87iHpDmlAmItbaC7f5M6s93v7NIUQ6WdTCoPa8Yuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=U4sM6Hb/hjpwYlr1dqZUPWhPQaxtVMJhZyNADYAkrb0=;
	b=CmQ0aNZ6g7pFet3f1tjzO28f6zHaE6+pCLLrX/Yxuu8Sl6uLls7j/NTlix8sggRurvgF
	 IG8rZnDxt+lca0ckjLWcdGMVftH1aj9wCjfdTxnhmgz0rXI3gmH2GcbnjIdcVam1J1lX4
	 iucglsofsu74V50n3AWYy0n+eo6Qdk8P6ERzORHL6lcEj1W0vY3Cc8kL+DbNq+w+x1ZyF
	 mojHcDGkw6MhraLXhjflxwdnueF86n7aR2nhvAJTU5fOmBO03QzgLOREAhUcTeln+lFGX
	 Ta9v1jsVLJebGxwudUE1ZkkCMn3hYVSHX/uUa22zncLgl9wP4o7CzY8RC3D1099hCNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDwjaVPi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85EA606A330
	for <linux-xfs@vger.kernel.org>; Tue, 29 Dec 2026 08:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85EA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDwjaVPi
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681fb6eadedso3751889d50.2
        for <linux-xfs@vger.kernel.org>; Tue, 29 Dec 2026 00:02:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798531350; cv=none;
        d=google.com; s=arc-20260327;
        b=ij1oDHqUd3+4v4gyq3SeVhxBU8lImeoR4mJCvGgy/JDNbD5qL2ka8Lm5iidHx3Sgks
         05gDm93+1p3/6HKLR2fgg342t3DZwWt3gF3fZZtF//Vqj+cZy3D34uElDobbHvcN7ipb
         9r3KkXerMjXwcWRDfd9l1o86xHggrbPz/Rxfy+4oRLR0qIHn1Pu9RearD/J29MfTAeno
         qe8V5hIFpg+aU7chdNPfLvXtb+x+AgLJjh0Kc3RjNKgu7mwVPsbHxDL1RLlhP925Sngm
         b86/zhb9IrO0audCmyoEcvtgmJ9gY6Xmi4J4rabgNqt51VzVyna3d+mGR0h+6e4TwPnR
         mIUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U4sM6Hb/hjpwYlr1dqZUPWhPQaxtVMJhZyNADYAkrb0=;
        fh=sN5tJ+tBXXV+hGepX8VNVP4gf8SfgUxphFS5uqSxvng=;
        b=DdIChUfMez9Ev4DMdYrksqzE3hyscfXafrYx1cI2hL0dWTC3AQqcZX+hhqMVbu3jNJ
         vs3Yows9GNrJOKyqjMiUGe48/HGX0PWE8g616a/bxRNgJFFWHsiAhCxCu1KJaVz3h472
         28tFgpc41rxBTtzg8Fnw3fruNcJEQXMRf1Wp6EP2JvYMJFtwAFSrZWX1YZjBXPqss1Eo
         ZuVGewbEI0v9wq8hRufy6UM9fQrWRCd7SoJ3SzQhhu0UIpzbBM8/BLOO/MOMQK9neaOz
         HnAk9YZbY9Tc9UCHmJi4KTeLnzT/nKrxbzvRIU1TY46uDSExrwg/lEs9WWVqiszWch3D
         1sKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531350; x=1799136150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U4sM6Hb/hjpwYlr1dqZUPWhPQaxtVMJhZyNADYAkrb0=;
        b=dDwjaVPi3objr8EO3ce9YLX2U7tQSsUNlIXLhFN4QPOQgPNd2s8CIsOJcBSnBQCZGm
         q3797Nwjf/Xx4bcClxicJ+wFPzo1MfpoSlxv2it8YpEzWBjYh7paru7gWZbaTTtOdWSS
         QfcFC53nkwdhChUBUWBtvsp8igLsOPvPvjTJH4Q8zx5cPHLQIOmZEDy8EAo0dwOg4tEp
         4rW/EZnHC0J+8gPbTs30/idr9HSh/eTjtHS9Qp8TEov2RcmMUoURXCf+Uw8iFWLMS6EF
         uKm5Q0BSomzcRca0SGIPPh+RKIUtwn/MabYZTslMEZJ0+YSBco2LmetH7DGpPIRRkaV1
         HnOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531350; x=1799136150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4sM6Hb/hjpwYlr1dqZUPWhPQaxtVMJhZyNADYAkrb0=;
        b=a4qaPp++jAl1+rtNppHzaJYM4XhLosEOl+cv3sm10jq7vyhZoXZIptgXL1zeH86sSj
         +Vmz6ZL+0yO+LtmsO+UlH2pT/R9PykcqOYb8/nlf82loaAtPQyBTzI5DuMLqDI4xZuo6
         rGgzQK6FPqAOT2pxGoVmRmim7403Wjur9MdPcXIIQC06ADEgLoF5/SFx8MbswYZgyLYC
         YSJrZ+JSqZKHqgEamuo7yEdKnJxZdEdD/n20wf+omusgAv1KyFmwtTQKoX9+Hm62Mb+w
         +qKx/jxZKqSs/bG3/sQSbW+puYQmXjlZC8Tl3Zw4x07boPy8MzIU7f3PC4knMkkvDPU1
         +wtQ==
X-Gm-Message-State: AB4q+uEAPBTbrOUlvxGvYebe9kXUef3VBhbV1fMvM4pycVF5U5JoO02Z
	loRDkb0a2tOto1nGQbysnhNcGtabGjS+oDJrtmkhivWVm/OGHZy5VgDchH7prjeYc1JRFEIUax4
	gUbdYLvdO/vdlm+G2DMZWJdslThH6esw=
X-Gm-Gg: AZFdTZdUt6KpAzIsMmHHWo8em3MmTafSyBD0tQDePKBmb5TFVJi+L5aSDBaID9e4rho
	XZ32+La2cc8eyUR9uH/QZVBO60G8xxOVbWd50yUqyVnDQnm4x4+H2oAI6z4ZdOZuVJr1sI9mIFo
	s8Yt9FmM0JRJSLyIaeyjrhwtaesd8LM3SvT+F9wewqjQQpDE+Cu08eyXTXjZpueRyr7dFuNvSR9
	3up1DcLF7++0utnVxcwznD/bbtmg8saTLdavURGQF0Co4xLB8rb0HXYQ+LYBZ8mbYT6SUbGN5kg
	W8G0vKtqJ9zizKpHevtyWHokn+/8h7ihKqac5Vnd1MMSLfsx6mJDBipHEC1rVnWHXm4EZbqprLh
	RsxzUiEuhMoet+u1CmiERX2Vu958SOtu2q+AHzmXim65Q7PeokBzVFKY1qRifbgD2mhFoMulrif
	sxgi/tIb8GiPOv
X-Received: by 2002:a05:690e:13c6:b0:680:bde5:cf7f with SMTP id
 956f58d0204a3-6820eb887c4mr7911235d50.78.1798531349894; Tue, 29 Dec 2026
 00:02:29 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229073027.5602-1-laoar.shao@gmail.com> <sashiko-outbox-291255@kernel.org>
In-Reply-To: <sashiko-outbox-291255@kernel.org>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Tue, 29 Dec 2026 16:01:53 +0800
X-Gm-Features: Aa3M54p-UpQx3kclvNZjn13H8rSm3iTxVUCKFS0I4-O5r8-E62YdOJYjE_2Np54
Message-ID: <CALOAHbB-+38iiF=4yY91KvkJJNS3ZxPwsnMr9Cn1+mPPXdTqHw@mail.gmail.com>
Subject: Re: [PATCH] xfs: use a NOFS scope when reading dquot buffers under q_qlock
To: sashiko-reviews@lists.linux.dev
Cc: linux-xfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 3:39=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] xfs: commit message and comment misstate xfs_dquot_read_buf()
>   callers/deadlock
> - [Low] xfs: missing Fixes trailer for commit ca378189fdfa
> --
>
> commit d35c4db2d770201a3e9b126e7404de301fa9bea5
> Author: Yafang Shao <laoar.shao@gmail.com>
>
> > xfs: use a NOFS scope when reading dquot buffers under q_qlock
> >
> > xfs_dquot_attach_buf() is always called with dqp->q_qlock held, and it =
can
> > be invoked with tp =3D=3D NULL from both xfs_qm_quotacheck_dqadjust() a=
nd
> > uncached dquot lookups. In these paths, no transaction (and thus no
> > PF_MEMALLOC_NOFS) context is established.
> >
> > The xfs_trans_read_buf() call inside xfs_dquot_read_buf() may then allo=
cate
> > an xfs_buf while q_qlock is held and trigger direct memory reclaim, all=
owing
> > filesystem/dquot shrinkers to recurse back into XFS and deadlock on the
> > same q_qlock against kswapd or other reclaimers.
> >
> > Wrap the xfs_trans_read_buf() call in a memalloc_nofs_save()/
> > memalloc_nofs_restore() scope so backing memory allocations for dquot
> > buffers always enforce GFP_NOFS semantics.  Transaction callers already
> > have PF_MEMALLOC_NOFS set, and nested NOFS scopes are harmless.
> >
> > Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
>
> [Severity: Low]
> This looks like a bug fix for the non-NOFS dquot buffer read path under
> q_qlock introduced when xfs_qm_quotacheck_dqadjust() started calling
> xfs_dquot_attach_buf(NULL, dqp).  Should this include:
>
>   Fixes: ca378189fdfa ("xfs: convert quotacheck to attach dquot buffers")

I failed to find it.
Thanks for pointing it out.

>
> > diff --git a/fs/xfs/xfs_dquot.c b/fs/xfs/xfs_dquot.c
> > index 6d22ead562da5..5d7c872546529 100644
> > --- a/fs/xfs/xfs_dquot.c
> > +++ b/fs/xfs/xfs_dquot.c
> > @@ -1271,11 +1271,22 @@ xfs_dquot_read_buf(
> >  {
> >       struct xfs_mount        *mp =3D dqp->q_mount;
> >       struct xfs_buf          *bp =3D NULL;
> > +     unsigned int            nofs_flags;
> >       int                     error;
> >
> > +     /*
> > +      * The caller holds dqp->q_qlock. Unlike transactional callers wh=
ere
> > +      * xfs_trans_alloc() has already entered PF_MEMALLOC_NOFS context=
,
> > +      * tp can be NULL here (e.g. during quotacheck or uncached dquot
> > +      * lookup), leaving allocations with __GFP_FS enabled. Use a NOFS
> > +      * scope to prevent xfs_buf allocation from recursing into filesy=
stem
> > +      * reclaim and deadlocking on q_qlock.
> > +      */
>
> [Severity: Low]
> Are the caller and deadlock descriptions in this comment and the commit
> message accurate?
>
> xfs_dquot_read_buf() is only called from xfs_dquot_attach_buf(), and its
> only tp =3D=3D NULL caller is xfs_qm_quotacheck_dqadjust().  Uncached dqu=
ot
> lookups go through xfs_qm_dqread() -> xfs_dquot_disk_read() without
> holding q_qlock and never call xfs_dquot_attach_buf().

right. I misread the following path and thought the q_qlock is held there.
  xfs_qm_dqget_uncached()
    xfs_qm_dqread()
      xfs_dquot_disk_read()

>
> The dquot shrinker also never takes q_qlock: xfs_qm_dquot_isolate() uses
> trylocks and xfs_qm_dqfree_one() locks qi->qi_tree_lock.  Allocating with
> __GFP_FS under q_qlock instead inverts the qi->qi_tree_lock -> q_qlock
> lock order rather than deadlocking directly on q_qlock.

Just for background: the stack below is from our 6.18 kernel, where
xfs_qm_dqrele() still calls xfs_dqlock(). It seems it has been
refactored to use q_lockref, so the shrinker no longer takes q_qlock
there.

[78994.707305] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs"
disables this message.
[78994.709742] task:thunder         state:D stack:0     pid:67458
tgid:66328 ppid:1      task_flags:0x400840 flags:0x00080000
[78994.714563] Call Trace:
[78994.716919]  <TASK>
[78994.719272]  __schedule+0x2a2/0x6c0
[78994.721650]  ? move_folios_to_lru+0x1cf/0x390
[78994.724043]  schedule+0x23/0xa0
[78994.726405]  schedule_preempt_disabled+0x11/0x20
[78994.728795]  __mutex_lock.constprop.0+0x3a3/0x9c0
[78994.731185]  xfs_qm_dqrele+0x1c/0x70 [xfs]
[78994.733782]  xfs_qm_dqdetach+0x5b/0xe0 [xfs]
[78994.736247]  xfs_inode_mark_reclaimable+0x86/0xc0 [xfs]
[78994.738741]  destroy_inode+0x3b/0x70
[78994.741150]  prune_icache_sb+0x7d/0xb0
[78994.743568]  super_cache_scan+0x149/0x1c0
[78994.745993]  do_shrink_slab+0x137/0x350
[78994.748415]  shrink_slab_memcg+0x18d/0x2b0
[78994.750842]  shrink_node_memcgs+0x1de/0x250
[78994.753242]  shrink_node+0xc1/0x4c0
[78994.755609]  ? __dev_xmit_skb+0x43d/0x5b0
[78994.757992]  ? __pfx_autoremove_wake_function+0x10/0x10
[78994.760419]  ? zone_reclaimable_pages+0x158/0x190
[78994.762855]  shrink_zones.constprop.0+0x87/0x270
[78994.765282]  do_try_to_free_pages+0x4a/0x2e0
[78994.767692]  try_to_free_pages+0xdb/0x1f0
[78994.770060]  __alloc_pages_slowpath.constprop.0+0x443/0xac0
[78994.772437]  __alloc_frozen_pages_noprof+0x350/0x370
[78994.774815]  alloc_pages_mpol+0x7b/0x160
[78994.777179]  folio_alloc_noprof+0x10/0x30
[78994.779510]  xfs_buf_alloc_backing_mem+0x178/0x2d0 [xfs]
[78994.782089]  xfs_buf_alloc+0x194/0x290 [xfs]
[78994.784452]  xfs_buf_find_insert.constprop.0+0x47/0x440 [xfs]
[78994.786785]  ? xa_load+0x6f/0xb0
[78994.788962]  xfs_buf_get_map+0x369/0x3b0 [xfs]
[78994.791188]  xfs_buf_read_map+0x4b/0x220 [xfs]
[78994.793348]  ? xfs_da_read_buf+0xe5/0x180 [xfs]
[78994.795481]  xfs_trans_read_buf_map+0x113/0x340 [xfs]
[78994.797551]  ? xfs_da_read_buf+0xe5/0x180 [xfs]
[78994.799563]  xfs_da_read_buf+0xe5/0x180 [xfs]
[78994.801574]  xfs_dir3_leaf_read+0x2c/0xe0 [xfs]
[78994.803615]  xfs_dir2_leaf_lookup_int+0x64/0x2d0 [xfs]
[78994.805669]  xfs_dir2_leaf_lookup+0x44/0x140 [xfs]
[78994.807696]  ? xfs_dir2_format+0x62/0x120 [xfs]
[78994.809727]  xfs_dir_lookup_args+0x71/0x90 [xfs]
[78994.811769]  xfs_dir_lookup+0x135/0x160 [xfs]
[78994.813787]  xfs_lookup+0x92/0x1b0 [xfs]
[78994.815810]  xfs_vn_lookup+0x72/0xb0 [xfs]
[78994.817834]  __lookup_slow+0x83/0x130
[78994.819760]  walk_component+0xe5/0x160
[78994.821664]  link_path_walk+0x139/0x2a0
[78994.823563]  path_openat+0x93/0x270
[78994.825453]  do_filp_open+0xbd/0x170
[78994.827335]  ? kmem_cache_alloc_noprof+0x32f/0x560
[78994.829250]  ? alloc_fd+0xae/0x110
[78994.831163]  do_sys_openat2+0x71/0xd0
[78994.833090]  __x64_sys_open+0x54/0xa0
[78994.835006]  do_syscall_64+0x67/0x380
[78994.836903]  entry_SYSCALL_64_after_hwframe+0x76/0x7e


--=20
Regards
Yafang
