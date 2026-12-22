Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900162;
	b=COa2AnIiSRkvmscnRLbuJ0UUbP8HFDlmO7VDLobPe29goGc7u569LNtSTETFNyw43OPD
	 uM6+P/gif05RnoEjD1qZpxNYDySPVGU7e2IqXZzoQxoCFRjRWfCtR4DPX8lM5HSnv42Pm
	 sFVl9HE7UWeqpoeSx+egoko9UpCJj/rwZx1OA1Pg4ndfpFH+R7cFZdhGX+of4eUdd51xu
	 9YaCnUgfsLQ0aVd4Z3uMRUf8flWLye7/U71kRDtARgEiz50q/HtVdWApfmvijnUaZLZcd
	 BzVPzyE9MJTfF8Q8rx5ad4RHfqiNqAJ6mELAE94E0e0zPsLo/kooGApKwRT/HB7Eq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=35SFa/VPfrfKzL0v5KsA6aW6nO+5d+WxT99hag7z2YU=;
	b=vBozjY6G+q0wG/7Ruj29lyfRS+p+eiwIXbhk6LUx9DHD0vfRA/z4yHS8UQgOCqFrYBht
	 009MKxCuXCZ1oPzXsF+jSYjuMcJWWQ9GfNqBRxZm6JkC53Czw9GT0tGJHwuse/lqK98xf
	 UXXXxx8sHR7O/PXJ6daK1DwmKcP/4Ntogw6nHqtMW5wED9wezbhIblHvvMat2CMx1YPZd
	 QYSPieSeFouf0+NuQsSvoQdOfVvpj7sdUJXIAydQhqxvTl6FvtxntKfv2U5v9BSrUarDy
	 CTt6xhAmHFFJHXBYUbKV96y+hcg7eIBjN4Mnyc2eqXlLq9aPnjbFSXYZ3RhXt8cbGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b04nfxSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A27D606A31A;
	Tue, 22 Dec 2026 00:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b04nfxSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01B731F000D9;
	Tue, 22 Dec 2026 00:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900162;
	bh=35SFa/VPfrfKzL0v5KsA6aW6nO+5d+WxT99hag7z2YU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b04nfxSmMNgzA7ESNa4+BzUdb7NXP29zKZZ7iVvVfixN35iaw2vstB6IGcnFNM7eJ
	 hng2CHh9CZvLtl3BhnAp/a60UW6R9j8lrPykDF/viR9fXY+jt6fC1XOvDNufLq/FL8
	 Nxaqjj7F38dIlG+DJUsdTH/55luCxHmF7ns3KHpOXir2zdxRlNKOovOMXxQNI7Sh5h
	 SIZ2JC1Qasb+ZrNrfLvw8JxjC48j/cPD7/drqq2lAwqNQMSLFUZ2rA55lHw/4lAorb
	 oR7oaa8TdubOeiqNWr17Gl/pB2X04mLOiotwX0EiP9gihvb+QqsXlXXVVybIv0uqvo
	 T7DzMe2YTmIxQ==
Message-ID: <sashiko-outbox-283561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 07/22] ntfs: do not shift the cluster number of a
 delalloc run on split
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-7-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-7-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:42:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: ntfs_rle_lcn_contiguous() fails to merge adjacent
  LCN_DELALLOC runs
--

commit d8a26f601e313687200e68a094a445b51f1e7ac0
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not shift the cluster number of a delalloc run on split

This commit updates ntfs_rl_punch_hole(), ntfs_rl_collapse_range(), and
ntfs_rle_lcn_contiguous() to check lcn >=3D 0 instead of lcn > LCN_HOLE so
that LCN_DELALLOC runs are not treated as real clusters.

> diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
> index 2399f4b085326..c94a3696e82a1 100644
> --- a/fs/ntfs/runlist.c
> +++ b/fs/ntfs/runlist.c
> @@ -1770,7 +1770,7 @@ s64 ntfs_rl_get_compressed_size(struct ntfs_volume =
*vol, struct runlist_element
>  static inline bool ntfs_rle_lcn_contiguous(struct runlist_element *left_=
rle,
>  					   struct runlist_element *right_rle)
>  {
> -	if (left_rle->lcn > LCN_HOLE &&
> +	if (left_rle->lcn >=3D 0 &&
>  	    left_rle->lcn + left_rle->length =3D=3D right_rle->lcn)
>  		return true;
>  	else if (left_rle->lcn =3D=3D LCN_HOLE && right_rle->lcn =3D=3D LCN_HOL=
E)

[Severity: Low]
Should ntfs_rle_lcn_contiguous() also return true when both runs have
LCN_DELALLOC, matching ntfs_are_rl_mergeable()?

When ntfs_rl_collapse_range() collapses a subrange out of the middle of an
LCN_DELALLOC run, the two remaining LCN_DELALLOC pieces are left unmerged
in the runlist.  They then get encoded as separate sparse runs on disk by
ntfs_mapping_pairs_build() and allocated separately during writeback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D7
