Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462913;
	b=GBu9ZzLE1/sIlAX4HCWsL2qkJsGv3eUUdqR3rCaR/TPZjpAubIfyT6nMfjXF/iyVyiZn
	 /Xpvo9O06XElbtYO9eLHr2DjGmWAdpsRezrtNxBIBuWxyn4MdjA7VESaFqQz1thyZ2y/Z
	 pG+TEeDlK32QNYf2u0xBW9RFDR6q/BlQZRtiA0vIxppI9HbxTacGMhWfwMXEAEmgd0LvE
	 ysxS7/VxkogMRLsgsEJbfbJnJSGMeYxWRpEfUPEo8uk4N4Z8qLU0L3QJtOBxzktjBJuH7
	 4A/Cno8/bjXzZQzd0lpWYVrWZyJtjoIoGpYrcLs5CcDISaotGwsCPIT29QLklxE9gLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W94GAnsu+YnsCAmWI+XsfPX6bb8WwC0RdjCri4jqjok=;
	b=GwxhLQU0i5mHlriCzcfAl32dtXaKq7cfA6Qr3hFGiNjU3lNprjCo2fQeOVsXvrV+fNTa
	 mq8/dqrhg6iIN0VFzaT1KrrXp+MwkiNpkz2C0ilmP5u+d6Fz3x3XKDAEXkRhQ4+nkDpnP
	 wlvV5y+EhsEwgKbQhox5y7yI13sPQ2m7/m6CPKDgqzsM3w7wNdHxvmpc6pQ1gQk5m3NSr
	 Lu5WviYrAgRKpbppD1R/LzXZhGZ8E/F0bUBiTkNsPoFYe8jh0bz08Tv05oXtUZOAPKsSK
	 LHKCJqn4CIeqw5JwBGiMqna/5jZ+8ClFOzeDRDO961MdFo3ebKuoZG4xKyZqgdVvimA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkFbrwcL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B42606A682
	for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 13:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkFbrwcL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399921F000E4;
	Mon, 28 Dec 2026 13:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462913;
	bh=W94GAnsu+YnsCAmWI+XsfPX6bb8WwC0RdjCri4jqjok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CkFbrwcLbaD3VgAU6FN9onhpWhmSr+W5ULKqT1XeVEIEnUoWkejf7ZBBvesuTTiec
	 fhryEjnVShmlozh9ws/QWoM7KUQnDQaAH/XsEkM/cfZtMgt/vOgfZiMa0iHdf9Ktud
	 4CHNhwgFKqTHcQGdRBn3Vi2HVSOOJpjQNQQ8sw0ky/+qMAiATqVMwVXGuakQ6OAEpN
	 ZrKCMX8R9tHeL7HvyWyHh9fLi51vuPH/zzAQtnkls6zW0sY4p8R+nK5M5/J+l+JV17
	 uLEx3oHmr76Ga+UbIb3SURjUQxNM4Lsh5hM83VLQbtAbhFjcqxL+jHPmLWSrPTPWrm
	 S+MmELuXGtqDA==
Message-ID: <sashiko-outbox-290410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: preserve XBF_READ_AHEAD for buffer backing memory
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yafang Shao" <laoar.shao@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261228125321.24568-1-laoar.shao@gmail.com>
References: <20261228125321.24568-1-laoar.shao@gmail.com>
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
Date: Mon, 28 Dec 2026 13:01:52 +0000

> Commit 1ec1207722c8 ("xfs: call xfs_buf_alloc_backing_mem from _xfs_buf_a=
lloc")
> moved xfs_buf_alloc_backing_mem() after stripping transient lookup flags
> (including XBF_READ_AHEAD) from flags.
>=20
> As a result, when allocating backing memory for a newly allocated readahe=
ad
> buffer, xfs_buf_alloc_backing_mem() never sees XBF_READ_AHEAD and fails to
> set __GFP_NORETRY. Under memory pressure, readahead allocations therefore
> cannot fail fast: small allocations are forced into __GFP_NOFAIL, and
> larger allocations fall back to an unbounded vmalloc retry loop.
>=20
> Fix this by only masking out transient flags when assigning bp->b_flags,
> keeping flags intact for xfs_buf_alloc_backing_mem(). It only inspects
> XBF_READ and XBF_READ_AHEAD, so leaving the other transient flags in flags
> is harmless.
>=20
> Fixes: 1ec1207722c8 ("xfs: call xfs_buf_alloc_backing_mem from _xfs_buf_a=
lloc")
> Signed-off-by: Yafang Shao <laoar.shao@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125321.2456=
8-1-laoar.shao@gmail.com?part=3D1
