Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201200;
	b=Ui6HpIrQ9zFi8yhAIMOuqQAZWx9TC0Y4c696FgKSuJIGVo5H2sdH+xYyD+/kq38yc0Pk
	 LrclzhoCIEU/ufEfPpReZsK95MKIwjb3e9fBcLrgqMO6HwUHhcj+7iXjAM1C81HzBgG96
	 j2pSadI0Vfnz0Ya2TNdU45bgG/BbMNYo33B7O3pxCrtyLb6Vn+5jZwWzmLZu9x7gePdKQ
	 KqKbJBTA4bI0v2rfcll+9EbaZ3F91+NzvWusl5msY41xOZFPPCyQL69+U8Wpsbtou3aZF
	 TGQH/1RlH3YY4yU5hclReU8CF4cFRzo8d7nh7lwXxZV0N8wLY1VzVJQs3pkCis16eCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201200;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Jm/nR6fX6k62H5wMs229dUStsBgM7iv9so0dADM4niA=;
	b=0Y0feV5n/O7Zpz3sy6b337V64Jo/S8OkBzuE9Or7GhpoQi62gR5OPyz4P1JDQ0DiIhud
	 s4zF1zC+41uor52tivX1Sn3z1ooncsc0CmSXpadPcFCOQqxrbNkNqhro06d+RJ2Vly9Vr
	 GSryZ++MzswuqSNBxzw8+Q6GdsHjPw2ij6a6e3KBpjlL6PrquclXQL0Xf0Q3rEf1MLflO
	 CdbwB3AjY6ZJxtGPT+l/cUNZ9I1jSaQsau9/83HX3wfJ1lpZnO3N+haatSB7jHj3nU3ZV
	 39vy66gluQIRdxEVLVJi1yi31wTsqfwtOrQvPGhI/+3UrgPSUGhXu2AMOs9S5hv4gmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+SkZw0V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890DF606A686;
	Wed,  2 Dec 2026 08:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+SkZw0V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9C41F00896;
	Wed,  2 Dec 2026 08:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201200;
	bh=Jm/nR6fX6k62H5wMs229dUStsBgM7iv9so0dADM4niA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=h+SkZw0Vz571UhCYw2/R4pmjZLNwf/an59sHlnSR6bFWZqeRdze86cI7knTMiodiG
	 xn7gCYXb0pRu5YJrwyQ3NgF6d2xzr4bVWGUDF6++FuL34VhJzbXCHPdzTf6A9VZj+a
	 3GXiqltKZ5YAwEv4NRB+PZRfS2+SbX7+jOaewwKUKSoHhfByyYQDFVUPBJ3ljhSS66
	 gDpfxcmFbBIa3ScGchWH2kHiYqsOK5HsEe2ZhBPtkMXprzEMPvMhrBALdCxyobq0jz
	 ddizLTyR447JRf78gAj3X+6iut4nLDh/rn5ZMI4esokTTIoQmDHMCZoOOkoLju65dd
	 gJITsH3S+G6Gg==
From: Christian Brauner <brauner@kernel.org>
To: linux-fsdevel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Cc: linux-xfs@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
 "Darrick J . Wong" <djwong@kernel.org>
In-Reply-To: <20261123091523.3976398-1-takano32@gmail.com>
References: <20261123091523.3976398-1-takano32@gmail.com>
Subject: Re: [PATCH] iomap: fix kernel-doc warnings in iomap.h
Message-Id: <20261202-tonlage-unkosten-gechartert-d5f9565bdd03@brauner>
Date: Wed, 02 Dec 2026 09:46:36 +0100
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
X-Mailer: b4 0.17-dev-04696

On Mon, 23 Nov 2026 09:15:23 +0000, TAKANO Mitsuhiro wrote:
> kernel-doc -Wall reports eight distinct warnings for include/linux/iomap.h,
> each printed twice:
> 
>   struct member 'fbatch' not described in 'iomap_iter'
>   struct member 'private' not described in 'iomap_iter'
>   No description found for return value of 'iomap_length_trim'
>   No description found for return value of 'iomap_length'
>   function parameter 'iter' not described in 'iomap_iter_advance_full'
>   No description found for return value of 'iomap_iter_advance_full'
>   No description found for return value of 'iomap_iter_srcmap'
>   No description found for return value of 'iomap_iter_next'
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

[1/1] iomap: fix kernel-doc warnings in iomap.h
      https://git.kernel.org/vfs/vfs/c/5604e5ff3e6c

