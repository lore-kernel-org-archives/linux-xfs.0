Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612748;
	b=sHNkkn9a8OZmiYcqRGrP0/KsSt1PjS+Hwbu7JKKsVOk65XgAqArUQFirWI2AV1IJtuYC
	 c8XYVHLMz3W+6fUgrgUaYASAYWCRQ9FO6wyut7l2teVDC8T5gPJgTihLkXPGnzAojgPrF
	 8P371Nr8m0hECQU8AWBigDVw1wGlkHsdfph30p0dKstZ4Kzhp4vt2QlazWB2VwSFeg8fa
	 J39/WU0Ly2JScJLyO04TSXbkFcGfiBfHzzyZX8uewse2RaauU0NBkVFoQCbTijDemEBOo
	 tydy0qUv5r1Pnq0DICWnJKHRg7QmOAyW285oB0N5PxUfUG1hZ/jJHq5X2wLBTWogogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LOkpYWUMu6BBtwRHSkxXGgsfujULAo2lqW0grN3RdVE=;
	b=Mlf7lpjISlMljGyKnRw2cg0NnVkKBQ2HV47B2O1upFBs/lbv9LzXHPYnfZe4zRENyqsa
	 7RGUnPifvXO55gRv622a3I3eiqqBonQOtCSprk6h7UQyZJNLCXa98fJD7yJ5jZ/M5+CSp
	 KMNBETVQ9fOmccn3DXxheJxAc5aAQcSwQAK38HOl3RhisMOcjwAMhXmzpwWKxSUIsrS51
	 l/8ASgrhSVdrbD5V3MKwRfhWfGJsjt+/XMirM+O3+3PsjMH5ylwEV4SoWO3YEEFx8Sj+M
	 Sqbzrhfy32kVmr7Gt9lPlyLk1Dc9D5gvd2fJNDBEy9J+HBs5nu96VsXNohuJF7BO3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPhyxiQj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBCE606A32D
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 16:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPhyxiQj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1871F000DB;
	Fri, 18 Dec 2026 16:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612748;
	bh=LOkpYWUMu6BBtwRHSkxXGgsfujULAo2lqW0grN3RdVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dPhyxiQjXAPsF8DXUKV4yRVP4ipmnM3EfVXdXtfzOT2xfAEyE02MiwbY+Lrt2bBqY
	 p7kj4tL1wKq+JnRJvuKrsUTYnDuFyozYwLWsFj5xGUBHh7SZzdQuOB62EPKyd+WPOL
	 Dm5XCDu/+S6rxOOWDUaoVFQw0LWMqg/r4oxVXyHGCKXAh8v/iqdLbph1Kk6Lb8M3an
	 DAJ+eAPnl4iKi6YiucKBDVaOIY32lurFdu6fJDuNVC4xkTwCjNlHUeDWdSSWok/myS
	 clarapl5wdaEC8b2wgB9VE2ewAl1ytTsv/Sd1TdN+QIUuhojk+1aaoJFflxJKoxJ8c
	 3TL+JVIz4tJlw==
Message-ID: <sashiko-outbox-278211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: don't mark the AG sick under i_flags_lock in
 xfs_iget_cache_hit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261218164735.3543909-1-sashal@kernel.org>
References: <20261218164735.3543909-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 16:52:27 +0000

> xfs_iget_cache_hit() calls xfs_iget_check_free_state() with i_flags_lock
> held inside an RCU read-side section. When a corrupted inobt makes a
> create pick a cached inode that is not actually free, the helper calls
> xfs_agno_mark_sick(), which does a GFP_NOFS mempool allocation in
> fserror_report() and can take the health monitor mutex, so it can sleep
> in atomic context:
>=20
>   BUG: sleeping function called from invalid context at include/linux/sch=
ed/mm.h:322
>   Call Trace:
>    mempool_alloc_noprof+0x8b/0x1d0
>    fserror_report+0x139/0x500
>    xfs_group_mark_sick+0xe6/0x220
>    xfs_agno_mark_sick+0x22/0x40
>    xfs_iget_check_free_state+0x1f0/0x250
>    xfs_iget+0x81e/0x2310
>=20
> Only warn in xfs_iget_check_free_state() and mark the AG sick in its
> callers, after dropping the locks in the cache hit case.
>=20
> Found with slockdep.
>=20
> Fixes: efd87a100729 ("xfs: report fs metadata errors via fsnotify")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164735.3543=
909-1-sashal@kernel.org?part=3D1
