Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024309;
	b=t+ZlAlw1xKvQBLUQ70xrUNjJ4fEXsvSVFjnIMOvQaJQ2TxX+4boOlrH6Wd7P14ofC1SQ
	 tG40zTtpNhxFwFicQmm6Ee/M98bQMg7YsngRkXQkLLlGe/g+2GaQvqR+ShqvRCag4mcz9
	 5MIsZde4wVKjCc0dAq1KdlzsWFZ41+I66u7Rce54DYOpynlKWDmsDmYuHEfo4aRmFvPjJ
	 13ujXq5DhLLUrtaxMJGhl8mtEQ4rDKogSwvOHqweFlO6+PpeolhQXc3R5avNbAtwN97X8
	 rg9oRiEWL/QsI7UXzJPfN7TfhXaDLJl4JMeH2oa45BgbDbe6yTUIgbvKn1ovyzBGgIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024309;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dXI9HLnZ2L80iSX5Wf1l58jwSFnHSQzQJMLkkRBjjl0=;
	b=xZ+DPoRQgD6WWbzQiNfpugeoakmSzDXuDdwF+dJaVKI0f8tINNZvsSzQ85DgPtbt8mxn
	 9hn0p/QZWpqrrArrDYTJFVA0IN00TAZ7BHX+OEze9+7P//tJwBG6CWjaeDNjoc+tt5BT/
	 AL0v0YQsHUKX8B5LbdWZZYfVcql6VJ83aP8IgTnwQcah4A8FWm+g+R8I2/nlgXG/oR9j0
	 elWRdYkbbw17jSZu3a1GgAD5wO5GUkpNx9jps6wj84JPygbV3v7dPzyxxPTSN1Wf2Ya8t
	 MYCTnMrOWj3sk3uMS8nI5gN0uKqsfEwEIIualV2mu3z/CFb9ADsHI7D2lf4kGZ/LkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R2nxtp/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D19606A31A;
	Wed, 23 Dec 2026 11:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2nxtp/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BFE21F000D9;
	Wed, 23 Dec 2026 11:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024309;
	bh=dXI9HLnZ2L80iSX5Wf1l58jwSFnHSQzQJMLkkRBjjl0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R2nxtp/hlY1E25QLSEWISR34nDLLT9FuhsXRalSlW6hbERg6TqF2SLruGuYauMx47
	 b6kwvha7EM8hRro79BcE9aQ0TJWqOl/cor9MsWzd22gzfXgE7VnJgsZCLV88shv0V7
	 K6Rvaeftqnx1UueZ3NeChl0CjMXyzkHxjkFOJP7BHFnC/oLxyDzpn/JT2pO8DACASB
	 RXGEWt2cPm38vaDtqhW7ZoRjXjEx1fNG+G1p5m0nk+5r09H5FVtU/6iAm86SkRBK8B
	 J9k70+P8dcRII8m4+8vzjcnPNOmfzWVkhZk3K2L2F6CT4hlQDdZm08f/mB/tFJc4Le
	 ReAmOqAvXksow==
Date: Wed, 23 Dec 2026 13:11:45 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Xue He <xue01.he@samsung.com>
Cc: bhelgaas@google.com, logang@deltatee.com, brauner@kernel.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file
Message-ID: <20261223111145.GD119829@unreal>
References: <CGME20261221112452epcas5p2bf2fcc4fed341b24aa28512fb0e2248d@epcas5p2.samsung.com>
 <20261221112449.1079529-1-xue01.he@samsung.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221112449.1079529-1-xue01.he@samsung.com>

On Mon, Dec 21, 2026 at 07:24:49PM +0800, Xue He wrote:
> When an application performs an O_DIRECT read of a sparse file hole
> into a buffer backed by PCI peer-to-peer memory, iomap_dio_hole_iter()
> calls iov_iter_zero(), so the host CPU writes zeros across the PCIe
> bus into the peer device's memory.  For hole-heavy workloads this
> consumes both PCIe bandwidth and CPU time in the read path.
> 
> Add an optional per-device ->fill_memory() callback that lets the
> device which owns the p2pdma memory zero it locally.
> 
> Signed-off-by: Xue He <xue01.he@samsung.com>
> ---
>  drivers/pci/p2pdma.c       | 122 +++++++++++++++++++++++++++++++++++++
>  fs/iomap/direct-io.c       |  38 +++++++++++-
>  include/linux/pci-p2pdma.h |  24 ++++++++
>  3 files changed, 183 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 45260423dfb0..8b603a816275 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c
> @@ -26,6 +26,8 @@ struct pci_p2pdma {
>  	bool p2pmem_published;
>  	struct xarray map_types;
>  	struct p2pdma_provider mem[PCI_STD_NUM_BARS];
> +	/* device-side memory fill operation callback */
> +	const struct p2pdma_ops *ops;
>  };
>  
>  struct pci_p2pdma_pagemap {
> @@ -38,6 +40,126 @@ static struct pci_p2pdma_pagemap *to_p2p_pgmap(struct dev_pagemap *pgmap)
>  	return container_of(pgmap, struct pci_p2pdma_pagemap, pgmap);
>  }
>  
> +int pci_p2pdma_set_ops(struct pci_dev *pdev, const struct p2pdma_ops *ops)
> +{
> +	struct pci_p2pdma *p2pdma;
> +
> +	p2pdma = rcu_dereference_protected(pdev->p2pdma, 1);
> +	if (!p2pdma)
> +		return -ENODEV;
> +	p2pdma->ops = ops;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_p2pdma_set_ops);

Please post this patch as part of the series that adds the new
EXPORT_SYMBOL_GPL() call.

The idea is understandable, you are providing a device-specific
version of memset(). However, you do not explain what the device is
expected to do if it can only zero memory but is given a value it cannot
support.

Thanks
