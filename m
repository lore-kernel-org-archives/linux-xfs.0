Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946899;
	b=TpuQRfv1QyzQ/R8g8Czz6J8yGZuqwgzr8VS3PoHON7FXs0Jp2CkYeOVjHFOflTlQmHT0
	 9lcbi601PkSjC9sNrHO/Td4pMwZqIIxYFfCFlFBPPX5/0iUf1hcXW6DvMzwGkRZp1h7O4
	 mykrBu8VnZqFLQMqer4WYX0AyfMR2D5jzb3PCDv0xMcDTs++wlX3NAwZbOw4UoKy6k7RZ
	 BwWk1m+K8EYzMtjfarjFfrZxOVUKifjjfS9pgyj+JAFaumzn1A8rjHdL6bMVCD+Tow/Vf
	 VwmJ8roWemXEamv+ThqDkJI10ezGn+8LGmugSUd7TI6UUELyn/9RMse+USeZJMcrwQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946899;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=7FRP3okd/SkGU1JlGQpZdyh/l7ybsmgiEnliBX9Ze+U=;
	b=gEl32AKdRh5iyQ74jMEolq7PN5AzcFIKmUyNRQ75HcNBS2RJJRmeWK1xM/jRIm65nvgA
	 IOEq4HgF7n38TlvUs5xialA4276zgOGl4XmKjcthEz4Ef3nQoIM8eAHXLxSI1n0wX4ByT
	 8+AZ3UH0I+yEj05Ej7l5QjtJcaJuUZQ6JisPMUFEbHJWqfxZYfHcQG1/g9qLYP/WaDO47
	 PY4u/f/jDJypJXMWgulqkbe/TRItn6Ms67f/1YUPrdxDBvEROtPL7MRDxXj4/GCqoh3Cy
	 9fGENBV+ML8Sn8dgteeOcmQR/gZ70iOpdNqG4KaA6xTujG+z4k+Rg7dgReaZmcqdW4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHNflIKE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79E6606A31A;
	Thu, 10 Dec 2026 23:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHNflIKE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39AF1F0092B;
	Thu, 10 Dec 2026 23:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946899;
	bh=7FRP3okd/SkGU1JlGQpZdyh/l7ybsmgiEnliBX9Ze+U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OHNflIKE/25Dr6jou54Z1AE2dopm2VycsBb0INkgQO/euTFrRZz+OzjFsLtfXKZzM
	 2JhrRcx5PA6z+VsttV1/1vcndUeUbXrnGFqKizWNMSJ2Vgke0erVmY0VrSLA2KIWlX
	 CH7hBvuC+yE4j1olMq7u9SWNdQjllUVCvY63BWrX/+6yNNdcxwVBYIYzY0oa6eFk0z
	 PxkyJw18IPFO5N8Hef33VJcYPEhTaFMmdNpEj2kr9elzL3U8XJ2CgtNJXQwrwq0mOZ
	 +XgCXqDXURPLnpEuQDZpTaSRPS73HGpoNadVbyJZLYkUefDQs9N5I4pDHAKUaXw8JO
	 SnVm9L/aUFW1Q==
From: Christian Brauner <brauner@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, "Darrick J . Wong" <djwong@kernel.org>, 
 Ming Lei <ming.lei@redhat.com>, Jens Axboe <axboe@kernel.dk>, 
 John Garry <john.garry@linux.dev>, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org
In-Reply-To: <20261202121922.1633960-1-changfengnan@bytedance.com>
References: <20261202121922.1633960-1-changfengnan@bytedance.com>
Subject: Re: [PATCH v2] iomap: only poll direct I/O that is a single bio
Message-Id: <20261211-erdulden-gesund-ausladend-cc8d67b8de16@brauner>
Date: Fri, 11 Dec 2026 00:54:56 +0100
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
X-Mailer: b4 0.17-dev-79e7b

On Wed, 02 Dec 2026 12:19:22 +0000, Fengnan Chang wrote:
> An io_uring IOPOLL ring sets IOCB_HIPRI, and iomap marks a bio
> REQ_POLLED and stores it in iocb->private. A polled bio raises no
> interrupt, and the caller can only poll it after __iomap_dio_rw()
> returns. If __iomap_dio_rw() instead waits for the dio itself, nothing
> polls the bio and the I/O stalls until the request times out. NVMe then
> reaps the completion from its timeout handler, after 30 seconds by
> default.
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

[1/1] iomap: only poll direct I/O that is a single bio
      https://git.kernel.org/vfs/vfs/c/e745d5946c64

