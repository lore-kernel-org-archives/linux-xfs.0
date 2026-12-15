Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373305;
	b=B2xlOcBEQIYaWfWef0EswDj6Z75dY+li4iqvsGPHNidvaVaXyZ22A3YcrRWhqorPqbKc
	 pdG/KT4ySYY1Xw1BfAd8xYcwOyCZFtq5H1ve5Mb3Nhzvs50+2JqH1om6j3ha2lygdy9Ci
	 3ITMtwWjujtmDHlDJxUJMBmus3oPA3RDaICdDCTt2NdRFzSuS8t2JZuq93qO7X2UUsOn7
	 lxZYaVtMmwzXltD2xNqa0QEyfFKRLgDzMeOxE4hBZyTaY8ST2X1We9HC1HS98E8+UF/pO
	 +tKGy8ExSHc+CxkM+i8L11ZqymfVqJpgTINbJ+TGN1XrQfq9KjGp6uxfh9YHWr1HrBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373305;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=hxtSAUHxey7fDN5AezIVT+6S/h20z1il7oBOpWrt4R0=;
	b=U1hxl4NQ7Is2rYhtpD3kCIjeat2dzmjaZla1hsZMUQLD8wcTWv00ww5+v7b6n3C/qFQP
	 6skUFrW+5iPjudVt1Eoa8vdfB4qeXxrblR4DOPLhs7LkkW/NVeyesDpowblPWKlZsDHkh
	 /qFHcpELkb1J3j13UFhCVbob+GZb6hvAzQBtcKxFt2rLZOxvILYj9wTCvkvC8khpGOmJj
	 Tb6vw3pe2cPZvjef1NRuw3SmkU8IjCkCboaSkxO5Q/Q1KfpWOqe7lf9pb1IVC9AQY/z53
	 SYDhvdKjoS8ASTouzoyg+HhMvmnzbAqgwc2FiwybNa0TMhjXfc8cxsqlvxHeGLhNl/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVZ4qkqS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03B4606A31D;
	Tue, 15 Dec 2026 22:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVZ4qkqS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993C51F00936;
	Tue, 15 Dec 2026 22:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373305;
	bh=hxtSAUHxey7fDN5AezIVT+6S/h20z1il7oBOpWrt4R0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bVZ4qkqSSBPcnA/2a12ukvUp5tMwMDkOb+08Ek6fDEIhwcIgFnM837v+4Mu5Ld9EE
	 vhg7BOz2G0xVVnf/p3EyfI3FJ32Of7JiNBgXcyhwKHf5qJPiOb791a5w9FPIfbNWZ3
	 xULkKNrwOe9djimMspICSHyWBDJ7gB4uPGVejRpu824pz+SA6+nPmmV+8+asQ15Abf
	 84PeZnvyoUlsonigON7VgwL1ZpCHMkJox9iTLM7k1JlHF7d+l5H1jsZH5Qqb2k4rQS
	 9h6F9zhTptJX8mZgRQ0+VKEXNwM3ZAxvyiyapuYv+egxLjjmCJL60caD3nHdS+7rl8
	 4P4WufVs58ZEw==
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Theodore Ts'o <tytso@mit.edu>, Carlos Maiolino <cem@kernel.org>, 
 Fengnan Chang <changfengnan@bytedance.com>, Jan Kara <jack@suse.cz>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org
In-Reply-To: <20261211075044.4000714-1-hch@lst.de>
References: <20261211075044.4000714-1-hch@lst.de>
Subject: Re: speed up 4k dio reads by up to 12% v4
Message-Id: <20261215-rennwagen-wehrhaft-keimen-0ad798a38c13@brauner>
Date: Tue, 15 Dec 2026 23:21:41 +0100
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-61706

On Fri, 11 Dec 2026 08:50:33 +0100, Christoph Hellwig wrote:
> this series remove a bit of dead code and then optimizes the iomap
> simple dio read path.
> 
> Changes since v3:
>  - use a sensational subject to get more reviewer interest
>  - rebased to vfs-7.5.iomap now that is has all the requirenents
>  - fix an overflow added to the ext4 simple map helper in the last
>    version
> 
> [...]

Applied to the vfs-7.5.iomap branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.iomap branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.iomap

[1/2] iomap: don't call sb_init_dio_done_wq from the simple dio read path
      https://git.kernel.org/vfs/vfs/c/fdf0246dc013
[2/2] iomap: don't use struct iomap_iter for simple dio reads
      https://git.kernel.org/vfs/vfs/c/676ccb3f23a9

