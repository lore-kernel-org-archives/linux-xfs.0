Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170307;
	b=wXpYdhUx5FGVDzrvbj0qRQE90hBE5uMVsiW9shN1vToJbl0dmD7u4BsGXi0DYtX7tCDO
	 jniPLm50K40a55yx8rfMFBHDNSEeYJ9D/7yWvgDTLFv3WoGz/254emBCTv7aZV9BN7NTr
	 SjPeD7wzfmD4Bvyf1kKLBanwfvMt3/CECdL2aX3H03wsn8GcKEAqRaTpm45sVrcK1zoox
	 TbJ8Rlsi+rh34aMMlajRbVnwIRanYCbtYNr5FSexPXVKwAjWBca1eRJuEV/xagnBq1xcx
	 9NBOsgYwryZ0MRVs8LhiRac6U8CUbZXNs3T/f5AUXFU/nO6PJDuSUh7FaYBhCjfON/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rAIQ0b0W7j9cFovCCypnNp4dfgwjTmbaW9aLr97mY0A=;
	b=sj69YyoB77O6CKc7E4SB7cEcdy3IXFd6Yv/q8E6bPOcosvAwzYG8Zpj93wp0c00Mne1Y
	 QbZbFchx55Xh9bOpocWWO+IX6gEi43sgeeK6A8CEMan3OblNUSQkLYduNjD2FXS3/t/ft
	 BEheT2fmyG1XJpvDgxelEkqveRfEEw86QuuQcsYrCQDPkgOKU9kXuwINfGHWEW89wgN7R
	 XgE8ChPqa/YzDdWzCj3gObOZk9DYEOwW603gKrnP6Tr01tKkQLTDKPMXrszMkspjwylml
	 xCyOyj5lZqIgoKuTZnRZzgUXq85Cqsm34785lcebJZtgeEu2vGi39Yu6/KyXkpYAXlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2We6YKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E74606A327;
	Sun, 13 Dec 2026 13:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2We6YKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C5D1F00936;
	Sun, 13 Dec 2026 13:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170306;
	bh=rAIQ0b0W7j9cFovCCypnNp4dfgwjTmbaW9aLr97mY0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G2We6YKOabJuYGwTVMtcaKzScqIO6xod+ahPN9W5gV0S14L3n+P65bIc/8FQyqasG
	 mhquOK3B9QRaS/1L7w2H+6JDApDXUieySaVJAswx6AltXDS+TzYNIgx/8xp+LaJMFx
	 LHcfUNYDsZ9qd+hBrHHHIlUAUDs4vqT1WzEChmKMcIb9sFjJNIYrcwM4JTjUxqdMUB
	 gMOeb3/oM1LwTSusJMFIIoF038GgRTtSeb0v+GB2FGSVGdWGPs5C5qt735zkmchw7+
	 PBrxUhxM/nUvJXtz/F+Bc9miBHOTslfMtH8lHUiAZOkycjfYOFRb0zCHkf/jQVlYMv
	 S0DYR8REBycBQ==
Message-ID: <sashiko-outbox-266837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>, "Christian Brauner" <brauner@kernel.org>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul
 Lee" <hyc.lee@gmail.com>, "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>
Cc: "Christoph Hellwig" <hch@infradead.org>, "Michal Hocko" <mhocko@suse.com>, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Baokun Li" <libaokun@linux.alibaba.com>, "Jan
 Kara" <jack@suse.cz>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Zhang Yi" <yi.zhang@huawei.com>, "Carlos
 Maiolino" <cem@kernel.org>, "Andreas Gruenbacher" <agruenba@redhat.com>, "Sungjong
 Seo" <sj1557.seo@samsung.com>, "Yuezhang Mo" <yuezhang.mo@sony.com>, "Zhan
 Xusheng" <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs@lists.linux.dev, exfat@lists.linux.dev
In-Reply-To: <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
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
Date: Sun, 13 Dec 2026 13:58:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ntfs3: unkillable arbitrary-range zeroing in ntfs_fallocate()
  punch hole
- [Medium] iomap: disabling fatal signal check makes XFS bigrtalloc
  zeroing unkillable
- [Low] iomap: Fixes trailer cites ext4 commit instead of d1908f52557b
--

commit a3e37f3f515a066e0e4b05d44e2d6a5dd4017de3
Author: Christopher Lusk <clusk@northecho.dev>

> iomap: don't stop zeroing for a fatal signal
>
> iomap_write_begin() returns -EINTR when a fatal signal is pending.
> Commit d1908f52557b ("fs: break out of iomap_file_buffered_write on
> fatal signals") added this for large buffered writes, but it also
> stops zeroing.
>
> Zeroing is usually one step of a truncate or hole punch that can't
> back out. With buffered_iomap, an ext4 truncate-down zeroes the EOF
> block after recording the new size, and the -EINTR is reported
> through ext4_std_error(), which can remount the filesystem read-only.
>
> Skip the check when zeroing, unless the caller used
> iomap_zero_range_killable(). Writes and unshares keep it.
>
> Found by LLM-driven ext4 concurrency testing.
>
> Suggested-by: Christoph Hellwig <hch@infradead.org>
> Fixes: 68738d77ce86 ("ext4: implement partial block zero range path using=
 iomap")
> Signed-off-by: Christopher Lusk <clusk@northecho.dev>

[Severity: Low]
Should the Fixes tag cite d1908f52557b ("fs: break out of
iomap_file_buffered_write on fatal signals") instead of 68738d77ce86
("ext4: implement partial block zero range path using iomap")?

Commit 68738d77ce86 only added an ext4 caller that exposed the problem,
while d1908f52557b introduced the unconditional fatal_signal_pending()
check in iomap_write_begin().  Citing d1908f52557b also helps stable
backports for older trees already using iomap_zero_range().

> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 9bf7eed9b2b8c..21432a7a2692d 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c
> @@ -1045,7 +1045,12 @@ static int iomap_write_begin(struct iomap_iter *it=
er,
>  	*foliop =3D NULL;
>  	*plen =3D 0;
> =20
> -	if (fatal_signal_pending(current))
> +	/*
> +	 * Zeroing is often one step of a truncate or hole punch that can't
> +	 * back out, so only stop it if the caller asked for that.
> +	 */
> +	if (fatal_signal_pending(current) &&
> +	    (!(iter->flags & IOMAP_ZERO) || (iter->flags & IOMAP_KILLABLE)))
>  		return -EINTR;
> =20
>  	folio =3D __iomap_get_folio(iter, write_ops, len);

[Severity: High]
Does skipping fatal_signal_pending() here regress unaligned hole punches
in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Commit "ntfs3, ntfs: extend the initialized size with
iomap_zero_range_killable()" converted ntfs_extend_initialized_size(),
but ntfs_fallocate() has another call site that zeros from ni->i_valid:

fs/ntfs3/file.c:ntfs_fallocate() {
	...
	tmp =3D min(vbo_a, end);
	from =3D min_t(loff_t, ni->i_valid, vbo);
	/* Zero head of punch. */
	if (tmp > from) {
		err =3D iomap_zero_range(inode, from, tmp - from, NULL,
				       ntfs_iomap_next,
				       &ntfs_iomap_folio_ops, NULL);
		if (err)
			goto out;
	}
	...
}

On a sparse ntfs3 file, an unprivileged user can allocate a large range
with fallocate(fd, 0, 0, N) while leaving ni->i_valid at 0, then punch an
unaligned hole near N.

Because ntfs_iomap_begin() maps those clusters as IOMAP_MAPPED for
IOMAP_ZERO, iomap_zero_range() loops page-by-page across [0, N) under
inode_lock(inode) and filemap_invalidate_lock(mapping), ignoring fatal
signals and risking OOM reserve depletion as an OOM victim.

Since attr_punch_hole() has not freed any clusters yet and
ntfs_iomap_end() advances ni->i_valid incrementally, this call site can
back out on -EINTR and should use iomap_zero_range_killable().

[Severity: Medium]
Can this also make XFS realtime hole-punch zeroing unkillable across
nearly 2 GiB of pagecache on bigrtalloc files?

In xfs_free_file_space(), xfs_flush_unmap_range() invalidates the range
and bigrtalloc rounding can leave nearly 2 * rtextsize (up to nearly
2 GiB with XFS_MAX_RTEXTSIZE) unpunched for xfs_zero_range() to zero
under XFS_IOLOCK_EXCL and XFS_MMAPLOCK_EXCL.

Because every folio must be freshly allocated and balance_dirty_pages()
stops throttling when fatal_signal_pending(current) is true, an OOM
victim in this loop can draw from OOM reserves while stalling exclusive
inode locks.

xfs_free_file_space() holds no open transaction and already propagates
errors from xfs_zero_range(), so that path could use
iomap_zero_range_killable().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-ext4-ei=
ntr-v4-0-08bf52277046@northecho.dev?part=3D3
