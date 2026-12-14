Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260686;
	b=koObeFybZuCJx488F7ouQDUKN94/+F8m/GF5b2WcuGYJZ28Qm0/1cxO2GWUsxQ5Dpxj0
	 7ZY5Rpybx0GLcSU6dgArKC2dNRnLlwDOiMxzN54RCKV4gHbMOlyi2WoDTNs6WNYkcCByQ
	 SUMN6SaxkplNK3+X3O1GFvMbc0k9t4UsP25WGp8rG73gqN4LAuJ+CrU+XYGoEsKk8SEEJ
	 bVV5uEOPa6bkRM7WpyAw04rFJLsAMjcSmj6SLVXtnD2q2pw7f6izjcyUk7X1Fg/DdnwqJ
	 5XpSfvN8V/OJ4yEuZZnDEleKvbRiHzDF/qgqYGQpt3yOu6jxp4qlGZ+LRBVeytcLBgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260686;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8YBC8cxlSieMV12I7wtWQ9bbU056Ur79jmIN+6GbyQY=;
	b=XxHFs1p7S+fGgmstJoQTe3QbEhFi2TcrBmYcV9NMM7y4BudvsUS4gEMXEMrsHcfgdPJE
	 wbYQdUjZAhz/OOX9vHLQc/hjsmoPGv4TOUaIPlapvhiTbn2sJfhVBG/unVCxSF819RDk2
	 QaewQ+eFbqzoWFsRmE2g20j1RHvntNaF/cYSTcoAo3gFAz+OwR2vxjrsSuRCLB7nNwZpt
	 Vih1qONrO8mzlzWJ+hfCQgqEGTFZHzXb6I6WOlFc7povDAA1VmrgZdqOpKVykA3V6vHjb
	 t5cU0SwnVwdyOsjasxD6krC3pnV51ydrvZwFkAYeq5cOm5dRXFzUmHyZQfUtJKA+HgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27620606A329;
	Mon, 14 Dec 2026 15:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27620606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 09A8A68C7B; Mon, 14 Dec 2026 16:04:43 +0100 (CET)
Date: Mon, 14 Dec 2026 16:04:42 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>,
	David Hildenbrand <david@kernel.org>
Subject: Re: [PATCH] iomap: don't report -EINTR from direct I/O to fserror
Message-ID: <20261214150442.GB2911@lst.de>
References: <20261214091555.2643-1-mason@kernel.org>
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
In-Reply-To: <20261214091555.2643-1-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 09:26:25AM -0500, Chris Mason wrote:
> iomap reports a false I/O error to fanotify if a task is killed during
> direct I/O.
> 
> GUP returns -EINTR instead of faulting in a killed task's buffer, and
> iomap_dio_complete() reports that like a real failure.
> 
> The fix used here is to add -EINTR to the errors that direct I/O doesn't
> report.

Looks good.  I remember asking to whitelist useful errors, but IIRC
Darrick had a good argument to keep the inverse one.

Reviewed-by: Christoph Hellwig <hch@lst.de>
