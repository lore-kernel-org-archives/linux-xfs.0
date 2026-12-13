Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170305;
	b=4sd5ONqZtx/2eXpTXyRBSh2tgrCWdZOgmctFTe+AW5OkejLIdVUD/kTGTsHtKXGP8N7x
	 NQ5fDl+CeXw8VQhc3XPrigAtmGJyBWrCA7v3CsbLVHXithn692dFLLLgaIKQpTHSMSwLy
	 l0854ghXIq3Wck3KYoPw5hAhqbVVYzsWnNR0TDuotyEfZ44Zo4fKlDTo7YX6S9vqAUJ7i
	 QbLEfiS3koc6kcylfDM9iC9sGtc38Zg/vcYvMj6+vtcrL4i6Q8PkY0gffNPoObq67CLCZ
	 So4vlYVzaZL2tc/eQzjuX2s6RLzledpvP846GxDdhIqcLR9VFqwvTtkBMLBkcb2I0HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R+Mhss49pz+/RkvXf+8V4s8eKglUhhzkOMzEUdburrY=;
	b=UlNij9kWzPp4zP4pktuLX+SRn833LQZ0HpIK5gMZyHR8Wf4Mv4+JmSAPhWkNhVxklo2j
	 I3+x7ot/OCvIPLXtLjnTWRnPInqRFYnX1DAW/TIr48cfmuUnu1Tfu0x0e4qJARidVnL21
	 Yzw7Mj5+mgSwJsrf24PcgU2xg24G4yqrwoWv7HdhE7gFtYB87+dultnPYDwdTp4SkcEeZ
	 U+eNwwZpPgRd/vefwEgKcRhnfdDhhaf8P/qku2BO915dwoGRgt4ms6EUQQDezRRpsdJxN
	 fn13THNv8N1bNM1XAIUuSX3BrhlreccRTFaChUyaRKakhpQremF210b3GNjVuKmxfpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NW0/Wvds";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6BE606A31D;
	Sun, 13 Dec 2026 13:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NW0/Wvds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C341F00936;
	Sun, 13 Dec 2026 13:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170305;
	bh=R+Mhss49pz+/RkvXf+8V4s8eKglUhhzkOMzEUdburrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NW0/WvdshxhQCxC4a06Zd2N/Mnf4VR6X3y3fKX9KgFZaJfxbr6y+McKpnnm2BE7ao
	 7XFRopwZUHzwVut8hT8oU/FpITiDev4bvMiuzjHJTGLg/s3V99qPTAsQIm3FUYuSKg
	 50isyjDBjsCdtiAtvOcORFdpBFjISFHeEb+qDF/8cU9AmtDNrL2TaET3KngJaduQ+p
	 6s8Mw9DFgP3bW+LaRwACThB4Q6/0AOq6fQv7GYJuUO3O6ya633nvFZ1xfVY5syYsBa
	 oKMzfaqrKQ/eVAsafi8BARQ8VsyWm62O+GXHmwKy9nlA4W11nHemBJbX26niSORO5u
	 eciQPMPVWLvAg==
Message-ID: <sashiko-outbox-266836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 2/3] ntfs3, ntfs: extend the initialized size
 with iomap_zero_range_killable()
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
In-Reply-To: <20261212-b4-ext4-eintr-v4-2-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-2-08bf52277046@northecho.dev>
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
Date: Sun, 13 Dec 2026 13:58:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs3: ntfs_fallocate() punch-hole head zeroing not converted
  to killable
--

commit 3255ccb34f33f73537fb2394b60bb4e19a51203a
Author: Christopher Lusk <clusk@northecho.dev>

ntfs3, ntfs: extend the initialized size with iomap_zero_range_killable()

This commit converts ntfs_extend_initialized_size() in ntfs3 and
__ntfs_extend_initialized_size() in ntfs from iomap_zero_range() to
iomap_zero_range_killable() so zeroing past the initialized size remains
interruptible by fatal signals.

> diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
> index 6c84a3e1c7fea..9866c2e1b055b 100644
> --- a/fs/ntfs3/file.c
> +++ b/fs/ntfs3/file.c
> @@ -318,8 +318,9 @@ static int ntfs_extend_initialized_size(struct file *=
file,
>  		return 0;
>  	}
> =20
> -	err =3D iomap_zero_range(inode, valid, new_valid - valid, NULL,
> -			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL);
> +	err =3D iomap_zero_range_killable(inode, valid, new_valid - valid, NULL,
> +					ntfs_iomap_next, &ntfs_iomap_folio_ops,
> +					NULL);
>  	if (err) {
>  		ni->i_valid =3D valid;
>  		ntfs_inode_warn(inode,

[Severity: Medium]
Should the head-zeroing call in ntfs_fallocate() also be converted to
iomap_zero_range_killable()?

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

On a sparse file, fallocate(fd, 0, 0, N) allocates clusters while leaving
ni->i_valid at 0.  A subsequent unaligned FALLOC_FL_PUNCH_HOLE near the end
of the file zeroes from ni->i_valid up to min(vbo_a, end), advancing
ni->i_valid across the entire range via ntfs_iomap_end().

After commit "iomap: don't stop zeroing for a fatal signal", this path will
no longer stop for a fatal signal while zeroing an arbitrarily large range
under inode_lock() and filemap_invalidate_lock(), blocking process
termination and stalling other waiters on the inode until zeroing finishes.

Because no clusters have been punched yet at this point, returning -EINTR
via goto out backs out cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-ext4-ei=
ntr-v4-0-08bf52277046@northecho.dev?part=3D2
