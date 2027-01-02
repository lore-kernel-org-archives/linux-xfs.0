Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880358;
	b=pIW7/SaoVzcLkrFTZ5kARLnn2rOc1AWIRicCWh7S2oF+suWLCA6u414mLjeCwFC5Sils
	 rKN0eVx5o5s5DP5xQfBj49MgXi+1qQ2HnHpS3veVI02/NpaTpnqf+g5MTvVXI6d08n3MZ
	 l+5Zqf5tvjrFMRTnGNm2VEyMVgl/GJ/Cz9w3RDiKkgZqXuX8ehZa0AXMtY/ucEtSvs135
	 ryySfcFcYBQwcCfEcqyLGIimrFn0in58DEL8ciiMPc0jc7FrfIN6OJQpruZaQps67yOe9
	 3KfHCepEyBNy4QdbGRSL8dJ1ftqHBIxVui7sJV6uEziDlI9/wNBFfh6FjjBruLLiAeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ATimSX0MI06vK9M6u9LcXPbKa85HNSa5+ZahTAYSttA=;
	b=P3rZH7qMlpNbzYdMuvtx5Ys0pmgri5iNgdFmF5xdtd9cFimbs18r/kJ+ju2Y9B7rLb2d
	 bBJuCg1AVj0pj4Ju1xFWp/pvGgNlr1VfWs41Gph80HoBL7PvgabgoGwBihp//nWV9h785
	 OkdnoXgO+7AEAvnzBiIK0qlkx+6wSRSaMddSpS5x64/HYZe6V/5YQ5wB1n+WAxQMNHngZ
	 GfQgbfW/+XMfMkvRouy/m3uWZHzO5Fat7LgvGaX8aEKQkTltxXhkN8C8k3Aa3XB1CKR5f
	 iEiu+ENOr555mTXJCFf47U3YfXQHCn6kBU+2cMl0HNs9m9u2Sh8fb+xuikEQ8Z3NOrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J9E1FG+/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC033606A31F
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 08:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9E1FG+/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390421F000C4;
	Sat,  2 Jan 2027 08:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798880358;
	bh=ATimSX0MI06vK9M6u9LcXPbKa85HNSa5+ZahTAYSttA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J9E1FG+/kH3pjdVqnMZjTf8eogakNDxoK3uYRsPVK/71C3PBLdMO9lkhjTZgYX3Qg
	 mqlLjH0QoiaxMk4FAoCIGkhf69+rP84Vb14zwtLEBt+8XvZnsvfbBUqoxTq77FgPTq
	 76J4nP9sqmlG2K53QELm0+6A+DBVsdDhRzdEjRtCs9lF9fPk8UHY9/aOCHb6iPZa03
	 aQ4SjznvTUrvESuR1RT7hxNk4UsAkwvh1hi6M43Zl2POg06AbfA0Q3+kMYVmWO+j49
	 0TdfD/jnwPVUMd5O8o+qsP3umW9XylAeD6d7J4sbq2dwxQeiEvaCR9/hYEig2EYVt1
	 CHdaO9GUELEuA==
Message-ID: <sashiko-outbox-295269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: initialize bb_crc in __xfs_btree_init_block()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taiqi Ding" <yinshibai114@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <179888005643.26716.17721733321251015775@gmail.com>
References: <179888005643.26716.17721733321251015775@gmail.com>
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
Date: Sat, 02 Jan 2027 08:59:17 +0000

> When initializing a CRC-enabled btree block header,
> __xfs_btree_init_block() zeroes adjacent fields such as bb_pad and
> bb_lsn but leaves bb_u.l.bb_crc and bb_u.s.bb_crc uninitialized.
>=20
> For xfs_buf-backed blocks the write verifier fills bb_crc later, but
> in-core inode fork btree roots allocated by xfs_broot_alloc() and
> xfs_broot_realloc() are not zeroed and never pass through a buffer
> verifier.  During xfs_bmap_extents_to_btree(), the uninitialized
> 4-byte bb_crc field is logged via xfs_inode_item_format_attr_fork(),
> triggering KMSAN uninit-value reports in xlog_cksum() and a
> kernel-infoleak when reading back the log through filemap_read().
>=20
> Zero bb_u.l.bb_crc and bb_u.s.bb_crc in __xfs_btree_init_block() for
> CRC-enabled filesystems.
>=20
> Fixes: ee1a47ab0e77 ("xfs: add support for large btree blocks")
> Reported-by: syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/6b32904b.cb0b2b3a.6cf20.0076.GAE@goog=
le.com/T/
> Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179888005643.26716.=
17721733321251015775@gmail.com?part=3D1
