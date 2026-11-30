Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043182;
	b=aEBbdSGdx9pTlMxLZbIgnPl9IZqFE1LY7nTiUv0gfmMaPv68Pn/MjXgmARL+mYO1SjjL
	 50Z2KqaNHA9QJdEBiGWLgDajRipFDKXiMYHga09zgYbK0yZnndQ3JzLvpzG4/A/1I00w7
	 XvH/YoT+2kRKT6rxwPmbiG/qHf7jeBFI+On+q66vEM+HUwSIUqcl6wIqYSs4m+7UTjEpU
	 u3rbDNBdSTw4HWkmasvjc2JWTc1jUVoOch8s+xrj14lWFEIYxlmWyifZJ7MmZm8Gt16Cn
	 XZu917T2hNUPX1x1efvBTz9eWHvlkKZ44+Gn6X0umPOx7yHzTPCOSAdkc442wf1VZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043182;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=T14FI+7B64anMpks0k4cwWP7zUuPC/XIA4FexCx9a4Y=;
	b=NfMk9IN++HCBFLg7dIDLPUovDjAASfAdK9zpd+a6ptHK+Ojfm2Q2CLxa0zN5HsZTLVrS
	 8uhQRVl8kh2v2RGVk/8Gx+X8ztXaHfRkqaxszLGqPSXSUMH9aUwOcnffvRPkIvmbnQyCV
	 hfsm1WeJvpN6h5cpoYNBVMsjUt1xTY9FxDAt4sI2bP4yDPhlCkvYDQUrdJTxdxAM2/EWj
	 k/ez3yULvb1mpXHdf1I7fMomeHS0QufcPcklAdysgIhJUnSE+gajQYRFwxAsFWnDBkAA1
	 p9tIaFfS6lyKeQp5NfNdPra5YiAr4XeaM/sGJ8ce7bmf1N48r4IHnpz1/TPT42CQJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C78C606A683;
	Mon, 30 Nov 2026 12:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C78C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DAECC68AFE; Mon, 30 Nov 2026 13:52:56 +0100 (CET)
Date: Mon, 30 Nov 2026 13:52:56 +0100
From: Christoph Hellwig <hch@lst.de>
To: Zizhi Wo <wozizhi@huaweicloud.com>
Cc: cem@kernel.org, dgc@kernel.org, djwong@kernel.org, hch@lst.de,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	yangerkun@huawei.com, chengzhihao1@huawei.com, wozizhi@huawei.com
Subject: Re: [PATCH V2] xfs: remove duplicated lines
Message-ID: <20261130125256.GA27971@lst.de>
References: <20261126135947.2820748-1-wozizhi@huaweicloud.com>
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
In-Reply-To: <20261126135947.2820748-1-wozizhi@huaweicloud.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Nov 26, 2026 at 09:59:47PM +0800, Zizhi Wo wrote:
> From: Zizhi Wo <wozizhi@huawei.com>
> 
> Remove duplicated lines:
> - xfs_ondisk.h checks the size of struct xfs_attrlist twice.
> - xfs_rtgroup.h declares xfs_rtginode_irele() twice.

These look entirely unrelated, why combine them into a patch?

> Fixes: 650b774cf944 ("xfs: add static size checks for ioctl UABI")
> Fixes: 6b08901a6e8f ("xfs: add realtime reverse map inode to metadata directory")

and no, removing dead lines is not a fix in the Fixes: tag sense.

