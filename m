Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720413;
	b=PYwRNKE6evMiOLNhIBv4Db+QEueg9Z2tKMwcWZJy3HGQUkOl9lcwKE+J8ey3ZnPWJ8kB
	 6lnrBcJEcsg1oR6dF81390F1K7Vj4HXMaCgNSOrqZ3l0MCgtd8aXWB/cLG7FP91flIqgf
	 2F/00cJEkB5eZqvHDmNXNOQXRrgOobjUao31mgWw8noLZ9PPaacuG796AVVJtaqcxUlZD
	 2+uaCXEgkz/A+iDXvuraI/QJa4U9CZA5J+h2Px5IfShIFo8/T7PHNx2E22QiwBPoj5Zs7
	 yHbw4mhF7cxpifkhu7qcKKIPG8HRw3ttqGFdRDo1scFVaQktVMKegON+XQLyuOofKkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720413;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-SRS-Rewrite;
	bh=eNuFCalnCy+41qqqsll/aJnEPXD8AG5ZSurncMUte9U=;
	b=3p8LbIes5Kg0WliTBRutfOiHX9G1sgvUYGgC0tRS2zfOvv4EDfFFGwmjSVC/St5kwLFG
	 sCkKuPBlxuGXe9ZguwZkvk798lROOpuezzpiurecpMY1jhy9DKTp8K05QhGL2ZDrxD0q2
	 45QrIkjXC1lwVTW9KJvXxFbnLp+I3mPuajUjNLe4Xh8hhZ6i/DfecOEDJmfdYZTeQYDT0
	 x7KeTV1lj79qEszEakUJK22V9WYaEq3MnpEIw26yU2CUgiuKDAKjHWsaaAbs5WyRGYerw
	 UCLWG62+J68JeHtWI+MgRMZ0IqAc9xr4RqKfUuMNb6/1T+Na0pnePZrvh9Bl96/v2CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fhB4pH2X;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACEC606A31D;
	Tue,  8 Dec 2026 09:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fhB4pH2X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Transfer-Encoding
	:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=eNuFCalnCy+41qqqsll/aJnEPXD8AG5ZSurncMUte9U=; b=fhB4pH2XFlGIY1ZZI7xqMQXGqM
	wp1DXq8pmdsH/3yonaSVKbNYW6BsjYYQnAVA7E1slgcIcCWHGoRrd2Gmoa8pMsRJj+NN+W/opOJJy
	j3fFwfJs/nwH6topsfLwdzNHJ+UFJX5PyuWRYJ2Ptr1i51nfS7habYLpMFVslqz/DN3DcteDjsNy9
	PWMWivRcx9MYU9iVJ7alCalxgXO9EgK7iPH4PLtVcoVIRYwDyKvkNE2vI2Lj/7kK0LW2s5RE938+8
	ZWPKO0f8rDNEBYhB1PnGYKl9O9NPX4b8xK7+qLfS68OD1ibkO80a9xMENm2eLmnJojRpBcl5nz2Wo
	+TYcdF4Q==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar3U-00000008ZZC-1mh2;
	Tue, 08 Dec 2026 09:00:12 +0000
Date: Tue, 8 Dec 2026 01:00:12 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Zheng Shuhao <viennaoffh@gmail.com>
Cc: hch@infradead.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org, cem@kernel.org, djwong@kernel.org,
	hemanth.selam@gmail.com, shinsj4653@gmail.com,
	syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] xfs: fix slab-use-after-free in xrep_newbt_free()
Message-ID: <axfHHBJd5TmT2HTP@infradead.org>
References: <179630412330.565.9260762935217160800@gmail.com>
 <axKAfM1uEnYL5x_n@infradead.org>
 <179644866020.268.4885883217145755379@gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179644866020.268.4885883217145755379@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Sat, Dec 05, 2026 at 01:31:00PM +0800, Zheng Shuhao wrote:
> > The email format is a bit odd.  It obviously is a reply continuing
> > the previous discussion, but it breaks threading and adds a new subject.
> 
> I was told that new versions of a patch should be posted in a new thread to avoid mess. Sorry :)

Yes - but the patch submission itself is not the place to continue the
discussion, as the patch will be the record committed to git.

> But is it appropriate to do so? It does change the original semantics to some degree — is this the kind of change I shouldn't be the one submitting?

I think it is the correct thing, that's why I suggested it.
