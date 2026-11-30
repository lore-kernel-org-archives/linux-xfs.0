Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043830;
	b=RH+gqCVtJczh8o/cMt/n4yq3VBnFuQBlDszLHzPGNJlwybBkaZ0nfQhRQaBI58D6PvT5
	 K3vQbU4Q+/xiBrbEbNlpSrOoajyyVX0EVHDd8lk0UhvNRjVAQld0XQnP8mABW9y1Qbmd5
	 HOiTsT4Xkf7vqTy8AwuMdlWj091HPKiCL6Js7Bq8yCDRpxmxVg8iRL4G5hI+FUtK9vt1t
	 msHnz+CafOWmPH81e9EZCjoHI44dO2wmLKoc72aM3gjv8Uv7yG3lQDaHnAE1sQAAjfAl2
	 fX98J21avJdBEPNwMaJo5RS77KiuydHUiG0DFLa4K16rk1QfBIVVhzvOkim6jqdC7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043830;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=XUTtSsxnb94d7dg9XyDJaHlKBFGGJ3pDyL0TTXR+4+M=;
	b=D3VZj70VLaD11VOaNUfhMGMEOEi2u4VbOtvzgxPAgBFTMIWt3GMzO6dmQYXV5xTeype5
	 6AzXBa3Bdvf0CYnIRZmXDYUDG9e/zFvohLCrWRQZvqOHDINU5MMYaSw4yOWO/wAy3Fck5
	 +FbbfezH7Zzs3jR3lDRzAJIWtxg27GQbNKDo7EZj6/wu1zmE73owZVN5HMMyIseHJZTr6
	 h0VBJM1SIhsrHUGJuIcICR0LZuqiEPKO+M1zsGTmRhzkqz3QTFFoZWBrS6mXVRuRLYYUB
	 W04DJjm7f245V/HlBpjULD8Rj5MvJzQl58mzN/NTqzcXuChh8Ct8dfZjC5/kgTF6qSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37633606A33F
	for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 13:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37633606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id A675768BFE; Mon, 30 Nov 2026 14:03:46 +0100 (CET)
Date: Mon, 30 Nov 2026 14:03:45 +0100
From: Christoph Hellwig <hch@lst.de>
To: Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, linux-xfs@vger.kernel.org
Subject: Re: [PATCH 05/15] xfs: factor out a xlog_write_cont_ophdr helper
Message-ID: <20261130130345.GA28792@lst.de>
References: <20261125144430.728485-1-hch@lst.de> <20261125144430.728485-6-hch@lst.de> <awh_wueCbvrnwqNq@cronus.toxiclabs.cc>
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
In-Reply-To: <awh_wueCbvrnwqNq@cronus.toxiclabs.cc>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Nov 26, 2026 at 07:51:46PM +0100, Carlos Maiolino wrote:
> 
> 	Shouldn't the new helper also update the ticket reservation?

Yes, it should.  It used to do that, and that got lost in a rebase.
An nothing in current xfstests caught it...
