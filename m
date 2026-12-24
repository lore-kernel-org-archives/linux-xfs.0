Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155450;
	b=gzLf7N14C/q4gCLWWkJzYlSArTBapnI87j52/YleRAYUn8XhQVj0LVfv+W8XC0th6EUA
	 c8RqP+r+HZ/4+5DD1R/lTxzX+IabqPXcIkk1TOHRdlFsqf1zCwBLMSe9xJyIBgdG8/tKJ
	 0EvbIGLKSkWag4+ZS6viY69mk1G30x+95LKLD7jL3lq7kJTPKTVximO6VZe1UY6czmw6I
	 s+pcyMyYueg5hjBwji+64EW8bsBUJ4DkrM2NcS60C527JVftAGXPK9+bDkSiq7FYRz/gS
	 o9ct/0qwjS5JWf9XFSAHGikRY/AL8du3FDbGs7Pn4BVF0NwNqZwf0rOzJW/NFUG1OPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3W69gvQi6RxhAlH0H4MlHDtDJBdXQvgRp0SJOWeXsvQ=;
	b=1iDCf3MJE4f4dH+WE91b1wxILOBhSzAnTuHHmEOyiX8ihX9fLdHJLF4jLKmJMhuQGoy5
	 sLEBbIk7nZpdfU29r0OpCEDXppfHyek6+oKvzyN/6H7172q72PGb5nPYSNzKzchU385WX
	 DXPqAD8C9UaGVGO4/Q0QyMuC2GN3oUv4EmoPKjcjTuQWxfOEzyyMUSEqUn5IzyYMMLaHh
	 oJFYKe909v/tEiD2fpsLnpXF5+ngpdsrAZkl46VsmcQmzDqnNga3rEYKOD5VeY0AqUqXk
	 MXW61zitxF/0NJbcS3KtFbeM2E6a6fSFErIGgdIUJKIlYElAZv607z3KPJWJVw6x/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Uu/qAUz7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E284606A31F
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 23:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uu/qAUz7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850001F000D9;
	Thu, 24 Dec 2026 23:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155449;
	bh=3W69gvQi6RxhAlH0H4MlHDtDJBdXQvgRp0SJOWeXsvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uu/qAUz7DNfJqYug45oOzhBQl1GqWKl2L1x6nW++8lxCXV01n6a3RAkjfBXh1Fkac
	 9v/b1OyTahixpUoV7AAaEnDSTJqDyeG/7T6GL/wqElARTiEoh69qG+o4wCrwaKhA55
	 cgZGy6m4lMw0pALwfxEMgClMfswo5qV3AtU0Ln8E+US9Ef0OLbDTElFKMp35XIF9ZZ
	 3o3hNNyIz35G6vwFAodMYU2Z9wCYqben2+6A7CqSyUYOpZkztopsp2ljwjz+iAk1vQ
	 jWSFdhZ6YBnl/udLi2AwILbvKiyRDbHMJ+feZByTwSh5nJB/AWMhugnDpSzdPWtZW8
	 4px1uwikGVQdw==
Message-ID: <sashiko-outbox-287747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: fix extent size hint checks for freed realtime
 inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225-xfs-free-inode-hint-v1-1-c9c815d65256@samsung.com>
References: <20261225-xfs-free-inode-hint-v1-1-c9c815d65256@samsung.com>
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
Date: Thu, 24 Dec 2026 23:37:27 +0000

> From: Daejun Park <daejun7.park@samsung.com>
>=20
> Freeing a realtime inode clears the realtime flag but keeps the data and
> CoW extent size hints. If a hint is larger than half an AG, the inode
> verifier then rejects the free inode. Log recovery fails with "Bad
> dinode after recovery" and the filesystem can't be mounted. A V4
> filesystem shuts down when the inode is reused after a remount.
>=20
> Nothing uses the hints of a free inode, so stop checking them.
>=20
> Fixes: 7d71a671a2d9 ("xfs: verify extent size hint is valid in inode veri=
fier")
> Fixes: 4de1a7ba4171 ("xfs: apply rt extent alignment constraints to CoW e=
xtsize hint")
> Cc: stable@vger.kernel.org # v4.18
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-xfs-free-i=
node-hint-v1-1-c9c815d65256@samsung.com?part=3D1
