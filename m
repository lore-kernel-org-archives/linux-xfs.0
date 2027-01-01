Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780769;
	b=JV18U9GiZ+Yv9nB7fZFZ9jbcqQvMPl9NnO/OwXpVs4kN5XwHXN5t/Lpgywqu1OjkB/VO
	 PjYYAy/9Y2SKHzbuNX4T0WC9KHopovXOz9AKKw/IGHCv4LzHvo7vZMJ+1rKh1j7H3B69r
	 Tt1QUNM7ef7EdBGURoh1o1Yc9XUdNQZPJQ8n/pOjHFA7gaUFR+odrc99R5+fZmeI8gcxs
	 0dkh5OmEDXhmwqf0X1wmilZHigcYi5ZdNM+t1fIRshM9TZLq+EzK63wm1x6fRkiJj6fG7
	 zAYGVYIKjSO07NlRMC0bBMxIG2Z1VZ1gRqJWDjCCubgZCfwz4iMhIvKxyawgDa5AZkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780769;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TuQNaN1pT8yL+1PunH9viNt12qJ4PgwV0MjmjNqN9qE=;
	b=cfQgwbtv6G/sXwZOPuzd0ElRq92jt9HTI6CjcvAFdwKCSgDJmnQeS8lzzKeIdJDvvKaN
	 eiP8Jz77ehjYeB+nAW3ufBtytd6g2FGgY86Zi4KwoKxJy28OGf6ZtVWfYJRRon4aN8I/1
	 vGs7E620qmqqvG3Qu8CoHfKgLkYveX3f+xjrpGExM8ngfQ+8Wd1+7BGV2PICmeeaCndRN
	 QhTNwnVu8w1yLPm4uNJij7JR31af61uOby+xvOaMSHbvhRPPUJs1oxjQtRdhsSgzewqXX
	 TyWJO48QRVTantb6n49w9h9qRgRZDwUHNmA8PKBx+k9fInhBUMaCmzR8xADyXsq/xWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0VBt9wz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E3D606A31F
	for <linux-xfs@vger.kernel.org>; Fri,  1 Jan 2027 05:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0VBt9wz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC5701F000CA;
	Fri,  1 Jan 2027 05:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798780768;
	bh=TuQNaN1pT8yL+1PunH9viNt12qJ4PgwV0MjmjNqN9qE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q0VBt9wzAJFVYOodclfNJe3fF9MfHow0ke9zKPlt0u5S+fFAtx33zVfPIXqFp3CSt
	 aiAoEj1oPU7ViR2FTvTSulxKJGx4yUKPmhPszCrJgBeqcRdHfrgW46yhVulJ0p8X38
	 rHAQLO3MGn0rchiAasAq7V3t8XdXz0+P16302R3uURmQO1j1c03wXP2CQgItoU9GH1
	 F7TTRx5HD7CBpb6vJJDqpV+bz2Y0iiaFKAR1VLX9j9NnITayoV6lImQ+jvdhZIym2X
	 CIkuuIS4xhx+2g63XaNtYkgXO2HSxyaYSapWS4ol1cZfGyF22bVbqJFri6j3th7WIv
	 aWYS0U9TcnpsQ==
Message-ID: <sashiko-outbox-294511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: avoid forcing log under dquot buffer lock in
 xfs_qm_dqflush()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Deng" <cucdylandeng@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20270101045608.3857910-1-cucdylandeng@gmail.com>
References: <ayGosJK44xCPLMzX@dread>
 <20270101045608.3857910-1-cucdylandeng@gmail.com>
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
Date: Fri, 01 Jan 2027 05:19:28 +0000

> xfs_qm_dqflush() calls xfs_log_force(mp, 0) while holding bp->b_sema
> whenever the attached dquot buffer is pinned. Commit d62016b1a2df
> ("xfs: avoid dquot buffer pin deadlock") moved the initial
> xfs_qm_dqunpin_wait() out from under the buffer lock, but left this
> xfs_log_force() call in xfs_qm_dqflush().
>=20
> When xlog_write_iclog() hits a synchronous pre-submit error (for
> example, flushing an external rtdev returning -EIO in
> xlog_flush_data_caches()), it invokes xlog_force_shutdown() and runs
> shutdown callbacks synchronously in the same task:
>=20
>   xfs_qm_flush_one() / xfs_qm_dquot_logitem_push()
>     xfs_dquot_use_attached_buf()   [acquires bp->b_sema]
>     xfs_qm_dqflush()
>       xfs_log_force(mp, 0)
> [ ... ]
> Closes: https://lore.kernel.org/linux-xfs/20261215122947.1588943-1-cucdyl=
andeng@gmail.com/
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D222024
> Suggested-by: Dave Chinner <dgc@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Yifan Deng <cucdylandeng@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101045608.3857=
910-1-cucdylandeng@gmail.com?part=3D1
