Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962533;
	b=fxN2dWXgr/9237AOUB+sqFkZPeiVOeFC7aZsXBGj+7SMxZosvOYUZGWqloLph01VG2XI
	 WwKxdNJ/RRNQggIsOoxMunF6iJuNtFvKsjy781znlKxkpV7YDb8HTvDh79T8UvqAXt+gI
	 YkN6RcSGxs6u6A2UaJvc3DYW7MoxRPrZGW6yy/+A23f/nYbthV8bRkCTIeUuo23ql67Qc
	 9zt8Qi3/ng04SoqC5w8TiyA5sKppJumO5v2nwZtFMWvXlA4KNH4JPEq7HhrwPsagGtvc7
	 hQK+GO4uEqf95cKMTOpwzLiD7e034PJcaTfs1rpcj5hP1vDjA0Orn7HkMZyTcGnyHww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962533;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=jnKOwQAbf8X4djvH9R5kxw62xhN9/hsNoQBpxLSMPa4=;
	b=4Utlu1XVxMoLmVzlWw1NxKghlq+Ph+ZP3asJFTpvWQz+BwNZMo2YCdkVYd4GNltCa4TI
	 MJGDpm3Bz/v8T03AXKAc5gFm/wsbm0mCRBBVAnQm+xrvlh5yZsKHED7fJNY8IoMrqBIRL
	 D6WoNBTfBFDGFALm74chaDU2TqsNBmW5WhmNM9stIkle6MT1pOUKPhAuSbyq5dTXH68ax
	 3kcbxpXLfwlhGfL2TdlBSFhaDFQzVzePId53Exymg70ZR9tAV4kwXPwTKFekM9dA6mdaU
	 91EEDQtLQA+8aNcIWm4GzMuV4noKopc5dQSXy00gzVTwtAAnAr//AAlNc3dxhq2j08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzmAX29e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D911B606A31A
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 18:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzmAX29e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5E2D1F000D9;
	Tue, 22 Dec 2026 18:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962533;
	bh=jnKOwQAbf8X4djvH9R5kxw62xhN9/hsNoQBpxLSMPa4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=XzmAX29eP6vi39+BSQLpwpF1P08Q2OXRZyWcCstJ1N46hjGEwfZJ4biPgHRfpomYa
	 IbGfDrXGMtnmJ+iMvT3dgntg9ZeQkU0SCiE7DW0iqQ15fYIMgqwl4wanugygpNn/GW
	 JVAOk4ytS8di7fjAMMU/x13hLFTaEhMyvI/T+PrlmdMoIsuHgq3S6cNvlk5mxNl/T9
	 u1FS5vkYSZqaXirU/69LdGugYtKbZsGpp1nMS2TsJ8lS0fE0PRcJ+Drevo5u0YGjNz
	 HINon6vgcLK1qxHR8IqRM3QVzQkTn0+rJJxOKQ6kQp6aPYR1aPeVsAqcxXv3PXnA9R
	 EFMI9JMbe6Jpg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACCAD3808236;
	Tue, 22 Dec 2026 18:02:13 +0000 (UTC)
Subject: Re: [GIT PULL] XFS: New code for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayjlOjvAURKgTVQE@cronus.toxiclabs.cc>
References: <ayjlOjvAURKgTVQE@cronus.toxiclabs.cc>
X-PR-Tracked-List-Id: <linux-xfs.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayjlOjvAURKgTVQE@cronus.toxiclabs.cc>
X-PR-Tracked-Remote: git://git.kernel.org:/pub/scm/fs/xfs/xfs-linux.git tags/xfs-merge-7.5
X-PR-Tracked-Commit-Id: 22d6f14a698a1c2d5cc96be523c466e928016272
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1285dc6adc4a92e97387dd44cea03dfe6bde3a83
Message-Id: <179796253243.1050280.12718881074826714094.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:02:12 +0000
To: Carlos Maiolino <cem@kernel.org>
Cc: torvalds@linux-foundation.org, linux-xfs@vger.kernel.org
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 09:37:14 +0100:

> git://git.kernel.org:/pub/scm/fs/xfs/xfs-linux.git tags/xfs-merge-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1285dc6adc4a92e97387dd44cea03dfe6bde3a83

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
