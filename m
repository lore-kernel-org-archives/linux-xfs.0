Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410629;
	b=0WSVxJgI/AdJAyl8qXsg5hll0Z0U+FuYV1Cm+UMJcbk0cdl3/GpP2OWfKOtw3BhPS+pK
	 BTJypF1BdkwSa34K7a1n9ubWO6FN5KBfCWvNyGuu2c2EFLhluHQVtIVDBO1pGz2ZlssPA
	 GfPQqy2elOdMpJa3KQJIXeWaMVp5LkL2AznAJZ5tkw9YpXqy3tvivHoQazZDqVrxciq5u
	 BTUAO8P68Wavv753N7ywUVpeWuBkfqmnbu+S2jZ1XOMVk6pZUszjzicVYU7Y9VqGs+uoy
	 qdkhgjrcZ4w0pvyyGXbkgpl9+xD2s2bYpz/G7ubXRqEVTQ7taiy03jqG8ft3GMQOZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410629;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=kcZ6LufAu7lLCLLN0fZjipbWhutUtIdgldPZHn7BBXI=;
	b=3JdfYJzFmElMm+e5o3BetNZXSeBgQ5Qe46Sm3d7lu3i91/cCc5yGRSoxmiEcDGdvLfD0
	 tdTra00E4qXNS89X4T3skzRGHHGkBjZnn4lh9PzxkzMF5S1DCCGBBUtWEypG8xk58N8Tp
	 VJ/CKnGpkwdj7JujE7Jfz6dvb7WZrIT4ZdrpZczs5FnWlJJXbo8e52W6/4cekB8wOHc+N
	 JFfFOO3CBkxmEQ6eFe8oLKpqI8mSFbVyB/37PCVY0ac6WU8T9YPUqaiWJDb4FaicYjH1d
	 TZOX65P+VHSX/IlVxO3z3P9i209g2ZGYsGgBwz0LCJXPaPLFHFXBFsqIGhGxjgmc5zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GYLD/5nN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B722606A334
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 18:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYLD/5nN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25EEE1F00A18;
	Fri,  4 Dec 2026 18:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796410629;
	bh=kcZ6LufAu7lLCLLN0fZjipbWhutUtIdgldPZHn7BBXI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GYLD/5nN1qVUVn8wrggbJcN1kxf+c1SyYifeQarYXp7seUpr3871LmK9fdfF/DDFJ
	 8f7C9WSLkhqi6o98nE5rhbjq+8rAoJYLe76yy4iAi2g/vryQAOV783UZv9GOQpKGlm
	 jDd4HcAdHInt5yom+vHwTRall/gRfR5foC77N7YIAnnthRr0sDrTvEN103rdyjUtek
	 Ie1djKM1DVUsPtwWZshvpaTH1P0x08jUdHtcizhizIw1iFcdYePzKICgcyHHiSmDoG
	 89VoKJq3gswtadrpjQVGzd6+D/3951/Adwwa38n4JPeW5Kld+Z2D4dHBbv8vBMgum/
	 hFphPODjgiBWQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9173808236;
	Fri,  4 Dec 2026 18:57:09 +0000 (UTC)
Subject: Re: [GIT PULL] XFS: Fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <axL1pbLFOslQ5Eij@cronus.toxiclabs.cc>
References: <axL1pbLFOslQ5Eij@cronus.toxiclabs.cc>
X-PR-Tracked-List-Id: <linux-xfs.vger.kernel.org>
X-PR-Tracked-Message-Id: <axL1pbLFOslQ5Eij@cronus.toxiclabs.cc>
X-PR-Tracked-Remote: git://git.kernel.org:/pub/scm/fs/xfs/xfs-linux.git tags/xfs-fixes-7.4-rc6
X-PR-Tracked-Commit-Id: c4f79502c168f1694109ab91afa5e57a678787e1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 294b459c630dc42a563775b968cd70daa23b093c
Message-Id: <179641062766.1825494.8088192593103946746.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 18:57:07 +0000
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

The pull request you sent on Fri, 4 Dec 2026 18:25:18 +0100:

> git://git.kernel.org:/pub/scm/fs/xfs/xfs-linux.git tags/xfs-fixes-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/294b459c630dc42a563775b968cd70daa23b093c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
