Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372825;
	b=2q/wlFN/h9ACcwqhT8wJDtNOXJwXXKuV5TJB6q67HnPCk6HPrTqLfUGNJ4875PSUpv0Y
	 uRfeNtuI7P9re/hem1qFouPrGys+kKCCR5HCNbs1PcuHeFCT3DjB5zPSceF0lbuPA+a4L
	 /ecSnRtUO+H0WNeaev0bBoTRMQjYJ++jCYbBBnYi0sI23nZwLBJCcTQF+qd7WnbOIM6D/
	 iWVrJ9i7YukItKPCSoxK//wVyvoRC+ti1SzWdqUzsEnESJ0y48bfa5qbyEOIihTfpTXVD
	 E+27vLO5b4vC4VGppmq9V9SCCCcQFvgOrv6WTz4mw4eI02evtiDAgwhcv4+EHXBLD1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372825;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=BXC+YmMeHS6KBOfUINxcHKMCCP/1McS+kqelCUOApcO95INyOdBCpqXQXjOE4docqRzS
	 8KsmFNSqM4A808qyvnE98unKgg9Jfn6JsIOuB+0miv2oZByigRuNkVzRFex6j0W6CFkf3
	 ZS/g2Sl+C+TX4Q/qbC5I9WldlU44RBNFbnSCge5hwrWWw+e/kevB/4LdaDWAk7kzkv9kd
	 9iyQKoDjARWTa+LqWpzuX0/Enq+BS6Zy+dpQlij4YN3NpKetA375NcL8u+mzFQlVVb4fv
	 MMHINWlgnf1iD3ahMEjw+5sHS4UmmGD5YSRDQsMJpJd/P6WeLSctvmwwH+wo6bw0gBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CD2606A322;
	Fri,  4 Dec 2026 08:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CD2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 67A3268B05; Fri,  4 Dec 2026 09:27:01 +0100 (CET)
Date: Fri, 4 Dec 2026 09:27:01 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yifan Feng <evanfengff@gmail.com>
Cc: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Subject: Re: [PATCH v2] xfs: test that a remount keeps inode32 and
 max_atomic_write
Message-ID: <20261204082701.GB17682@lst.de>
References: <20261203225210.52237-1-evanfengff@gmail.com>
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
In-Reply-To: <20261203225210.52237-1-evanfengff@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

