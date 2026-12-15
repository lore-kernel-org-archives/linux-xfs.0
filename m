Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373254;
	b=SaEXXxLpg73xTMds4IGEPMEN824xdwdhqX+oFtM4I9rydj60afOmCwgYfyNT4fXDVs0q
	 vKVI3DkJem/wK5js2pqu9hthzRJxOKTRazU4KXO0grwSW+qlPfthzxioJUvJKxeXvnkRe
	 HBWm8YJU3ATa403GxZpQGGqymzawDcQf9yLgx/nLFKBHRX27VcDvlUflm7bRpOmk1FFcq
	 dk/T46/Q0CSRljZhMIAnX9jD9i7mxxewgM9yPpDZOaZcgoil8FxeyjRxwHdmWNGFUId/W
	 LHrhHcWJ5Y2G2grBrkmgz600gwV4OCcLlemBeG5ZcBVRyC0kmLoLUgbLkkmOfIG/9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373254;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=T0dRMiM1WUQG8LuvxrhIp1iPo+/8Mi3PV5Jeaz1whYo=;
	b=TDn8SIXmMIryycJ86/fIRP8O+4XhRm7D7h5VNUdPjIIpljRkfLd9gKZ3ZkiwsoRke4ws
	 hVmwWdNefqh86kSxtkeWefMDBeT7vpAFtonc5qv4T/fpQUO4QQp6631AR1qFBG2UpROXc
	 /yp7IZPOub4aUTrGXrsY1itNmU6r8qrzJ4CAzfpqJTnBYoR3PbZX1+4671OsXUY1qDbNS
	 kO8E1jL6iEv0PuVWEJQ30jUZNIS2eU1QK7kc/REUpu5Eg5p5u7y8zWr7m6SpAEkrMHg18
	 rE0fKx/ps2Czj6NpN58n8GxCR6Xw/ZJRuvlkmSkwh9qpHNq1HInGaHx8v/cwhjW/HIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWh+y8aU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E0B606A31D;
	Tue, 15 Dec 2026 22:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWh+y8aU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9901F00936;
	Tue, 15 Dec 2026 22:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373253;
	bh=T0dRMiM1WUQG8LuvxrhIp1iPo+/8Mi3PV5Jeaz1whYo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NWh+y8aUD5xiLB+7O2llMv8eZLfGpbCGsBgypccpdduzrnzPDC7joh9oaldIAK7GN
	 2JahW5e+XNbiqYp0p5ifZ2mb+bXDvFTNbwntPCA49M4aFPaEGTG+R1lsiRBuDolRAk
	 mNzEn/1Y9qCDsKvw8eYVjkQEr+aVHgkm+u6WtcCRo8PSJ63roGLcGNv4n7L8/5ZE4e
	 P7/75iYRWeEx0cPvMDMEKXLDXIL1DJw8tSARN800xTia5KHHjoHfb0P0Q61yAfd+7a
	 hozZcDgllKDzWSIV372yNZUahOBXu4t7xoL8ijHvTuTFwj1jHiIb9YKuj6qRqXv/ux
	 I+6CqkR9VFF6Q==
From: Christian Brauner <brauner@kernel.org>
To: Kelvin Zhang <zhangkelvin@google.com>
Cc: linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org
In-Reply-To: <20261210213222.490217-1-zhangkelvin@google.com>
References: <20261210213222.490217-1-zhangkelvin@google.com>
Subject: Re: [PATCH] iomap: mark iomap_folio_state allocations as
 __GFP_RECLAIMABLE
Message-Id: <20261215-pilzbefall-leitsatz-bergregion-13dd47222b1d@brauner>
Date: Tue, 15 Dec 2026 23:20:51 +0100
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

On Thu, 10 Dec 2026 13:32:22 -0800, Kelvin Zhang wrote:
> ifs_alloc() allocates per-folio struct iomap_folio_state metadata when
> the filesystem block size is smaller than the folio size (such as 4KB
> blocks on 16KB-page kernels or large folios). Because its lifetime is
> tied to the reclaimable page cache folio and freed via ifs_free() on
> folio release, allocating it without __GFP_RECLAIMABLE mixes
> reclaimable metadata into unmovable slabs and pageblocks, inflates
> SUnreclaim, and undercounts MemAvailable.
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

[1/1] iomap: mark iomap_folio_state allocations as __GFP_RECLAIMABLE
      https://git.kernel.org/vfs/vfs/c/2b2e2103461c

