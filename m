Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488785;
	b=hGz/aX3uAMN1vu7rBrjwCG5v0UqFtNvvVlqVOg77brAymXiw4z6tkgjEA990wAXVwsYn
	 2HCA+cwBugTYUd3ispMUfvpXJsIUDGdIGOfQfoNB4h3VjB3iROWd7EINEGGpWAHSUl/ha
	 3eQUN5JcY3fV7Y8A8oAO+IGgrApPZfaI8gOs3IKh7BgsvUB2T0w1f+TychS1s9869yKap
	 33tQy3CCy0deTU5c9uS/mQDis5i38gdYfpcy6XapO69ecfbS6xlkpJYBUBVOo6Jcjudke
	 +L10YUejFnuhqxeGFOeYQIg09B99WpZa1g30D1FuqldHVFC6OlklknHee8JysgHpe1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RWoCJBvo31Atbq1oHmP0HFx28x96tzF9A7nF1eXMr6w=;
	b=xJI0+bMsKyHnLQzVluVdhKg6HSJ32T93K/yKASFJGvfSAYDmox9RgkSoviw7m/DQORQP
	 Tz8vI4RxWt9J8N4koKAXDObTFkarxnlD+RsaOMoZHJcSw36rjC5Td13009dvfC/EEPqdu
	 ukzoJuLcMODN/6MuEhhnK2+5WPPtp0t7ShrnPYs1uOwbPI0x6l0Zmq8yyQbZYKZSyn5jp
	 TDfU5zhuM5AlIraMkB0+hz6LjRyq/xOF6hKF9iSYxOHD4EPBrzQxbKV34edgGr2tt/KKB
	 Nu4veufD+I93L6b7nSSkcoOopXzonCvnxp6jhZC3qxJeMrJqwztxzZeTpJrc/1kBovQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDkuUbRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5374606A31F
	for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 20:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDkuUbRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E5621F000D9;
	Mon, 28 Dec 2026 20:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798488785;
	bh=RWoCJBvo31Atbq1oHmP0HFx28x96tzF9A7nF1eXMr6w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EDkuUbRnemjaLn7EiPG6UtkiMJLCZtobC6+lwHswalYnuXs2n0VVmVOsF+TgmAQlw
	 kjHKvLaVdHuOrRl8TKvpHF0vMdb7Ru3p6klHuQ+JXsmTYvmcGHs4q95GRC/4ANt+kE
	 f9yt+vgj9qNwj1cKPoJvhLUFUSzm5njPMaH45zL8tMQEkdQ0Pc31txxJJnkPmcwtj2
	 fJK44XMemJmYdX3w6b8nmon3MFsSvW6Otbye6U+yLHsoxMY6rkv4JyOwU8Bo/ckZYM
	 k8YaP+ebIxYBjUvdA4zMZujkZSa2LJRQ2qs3rwFDh7tJjtYndau2tIa9Mr9frFIZEa
	 lkziLFCHs+WqA==
Message-ID: <sashiko-outbox-290839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: initialize bb_crc in __xfs_btree_init_block()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ayaan Mirza Baig" <ayaanmirzabaig85@gmail.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261228200703.666939-1-ayaanmirzabaig85@gmail.com>
References: <20261228200703.666939-1-ayaanmirzabaig85@gmail.com>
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
Date: Mon, 28 Dec 2026 20:13:05 +0000

> __xfs_btree_init_block() initializes all fields of a CRC-enabled struct
> xfs_btree_block header except bb_crc, leaving 4 bytes uninitialized.
> For xfs_buf-backed on-disk btree blocks this is masked because buffers
> are zeroed or checksummed by write verifiers before I/O. However,
> in-core inode fork btree root buffers (ifp->if_broot) are allocated
> without __GFP_ZERO in xfs_broot_alloc() and xfs_broot_realloc() and
> never pass through a buffer write verifier.
>=20
> When an inode fork is logged via xfs_inode_item_format_attr_fork() or
> xfs_inode_item_format_data_fork(), xlog_format_copy() copies the entire
> if_broot buffer into the log, writing those 4 uninitialized heap bytes
> to the underlying block device and leaking them when userspace reads
> the device, triggering a KMSAN kernel-infoleak.
>=20
> Zero-initialize bb_crc in both the long-pointer and short-pointer CRC
> branches of __xfs_btree_init_block(), matching how bb_pad and bb_lsn
> are initialized. Neither struct xfs_btree_block_lhdr nor struct
> xfs_btree_block_shdr contains implicit padding holes.
>=20
> Fixes: ee1a47ab0e77 ("xfs: add support for large btree blocks")
> Reported-by: syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D2fdbe744a0798c3d3a14
> Signed-off-by: Ayaan Mirza Baig <ayaanmirzabaig85@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228200703.6669=
39-1-ayaanmirzabaig85@gmail.com?part=3D1
