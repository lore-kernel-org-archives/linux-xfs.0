Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375676;
	b=3xvj9bycGhJEOD3OX6vLrk/mwvMWfSaVDHzQEA+jtKZYwAsB8VrgS2/d5r2aH4JOTAqF
	 JbWVhgyTG1QC4e0icBjI8lkCJPvcp6x1p+fcbhdgVrgx/hVjYgmMcVdMHqv5KiuArqwvj
	 O4DyC8vgilBAkNKDyA9T1tDwz4RnRgml+USJkVz99kNAe4bKo4AtirVOxx9QaUlCkOSUY
	 pJO6zNMKs5XY9vkybB2b6CF5KXhckC8gXZnQ2NssaPQa8iJyHRXFyK9O71cMR3xi/u/Iu
	 DSUmGWEp25tcMfhbbHP/EpN2gjf0cdsABf6T18SJpFdA95sOKfulFcIix3l/sFRLAfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375676;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=cBb8oJEX4KFul0cUmxOUxQr8zBv6qnKbq3kUsSUKKD0=;
	b=z/xcXDdaocOeUUgo0i0yQ074gFKTWXGYTq70yEG5zBsHYifSIqZf2YIdrXRMeKBynqVk
	 9u3teyWRORkmFLs4ruQovK9uKfnK+yoJt5fw6F4KvG2TsJuAHSWoNaKhjTtoMqgLyZG0S
	 N9Ng9OVjb2kSeWDgjnhHvBD5qs2UhUxIHEFNCSmpYS5pJVsiE4bQsDpSx5BZZRhFCZh/g
	 Lxwe/kF1idOn5I1IBlHJjjKqr98YTp+0y97OSNqM/Bu+ot32xse/0OKIGFykgkGwwfQ8T
	 A3c5/4NM0iBVOqInrl0CDhM6ZruEsy07cXPTMgy+zL6+l58hxwGMlhy+J8qnTsb0lvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cq3sLZmL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDC8606A31D;
	Tue, 15 Dec 2026 23:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cq3sLZmL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125461F00936;
	Tue, 15 Dec 2026 23:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375675;
	bh=cBb8oJEX4KFul0cUmxOUxQr8zBv6qnKbq3kUsSUKKD0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Cq3sLZmLZOeycio+WNZayUDd5vzke3hnLi10F7PnoeN1i/9P/oqINq9PAXRGsUghC
	 k+AJQ+NlzzeXWY6oP4HoSqsD+1vQQPRe4qut1q+TDaeJFWsnuuMvRwIQdAKZFvpPJj
	 kyfFs1bvc4750DSHqEsVK7Djuv9e4xKUrZOz01S1c3+znFzegoNMRiz0J4TpTmvgsL
	 Qsmhv8mbXDapie9O/KR/DjzgAT1sngfqD/xMg4e1ajEglErWo7UR5NiTBSOsJrUiM3
	 KlO1ybvOFw8bcFItYY3oCKn+rjDBnH5RLFsoeJjY7IG2SdnqQhHueK+ceqcDWv2Oks
	 YwRI9n4GTMP/Q==
From: Christian Brauner <brauner@kernel.org>
To: Zizhen Liu <pointerliu@126.com>
Cc: Christoph Hellwig <hch@lst.de>, "Darrick J . Wong" <djwong@kernel.org>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261212125131.1483327-1-pointerliu@126.com>
References: <20261212125131.1483327-1-pointerliu@126.com>
Subject: Re: [PATCH] iomap: don't read iocb->ki_pos after queueing a simple
 direct read
Message-Id: <20261216-selten-ewigkeit-filmt-5d79644bdf2d@brauner>
Date: Wed, 16 Dec 2026 00:01:11 +0100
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

On Sat, 12 Dec 2026 20:51:31 +0800, Zizhen Liu wrote:
> __iomap_dio_read_simple() should not access iocb after calling submit_bio()
> on an asynchronous direct read because the simple direct I/O path holds no
> submitter reference on the kiocb.
> 
> Currently, __iomap_dio_read_simple() calls submit_bio(bio) and then reads
> iocb->ki_pos for trace_iomap_dio_rw_queued(), introduced by
> commit 335d4b6201ac ("iomap: decouple simple direct I/O reads from
> iomap_dio_rw") replacing iomi->pos with iocb->ki_pos. Once submit_bio()
> is called, iomap_dio_simple_end_io() owns the kiocb and invokes
> iocb->ki_complete(), where asynchronous in-kernel callers such as the LIO
> fileio backend free the object embedding iocb, resulting in a slab
> use-after-free read when the tracepoint is enabled. This is the same
> bug class fixed in commit a63f17c4caca ("ext4: don't use the kiocb
> after a direct read was queued").
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] iomap: don't read iocb->ki_pos after queueing a simple direct read
      https://git.kernel.org/vfs/vfs/c/b503d87d9804

