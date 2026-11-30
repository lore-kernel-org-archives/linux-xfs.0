Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046468;
	b=CulS+39Ub2Jc3cloNcb/7V/kuYdUrojqKp3Do0WGSPFeCCUDsYcx8LqJLuJgLpwpvdIA
	 Hty7X+zfS0BB8j3BSZwwviVtQSGsziZyEl2wYjnx4XYOVwkFHyLC+lsz1k5ayjq/I16QL
	 M14cVyG3vZQO7zMiAeJZ4tjrwKEi7qEaGkDjF+Lc+R+67CVM/RnHuIhOilOhz4kbpVa/C
	 Sr6QmC68vYNdrKyoE2iiY6iNxb0Mw4X6+PWsaZT4ByITLK+x/xqwAin66XhV60f1qg6sO
	 NACAJ4KYj6YXYq4xQtSOa0oCXXsawjyu8u1TvDslqe/xLMwwmoIvZwG47B21JNs0QeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046468;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=zrY2s8I005k7buj4PwW32WpAvTeLa/GayypzXCsc7n4=;
	b=Ch+bI97fUecJFSRVITGj5CEuAKDd4295UEfOHziq65prlBHEdgDE3IB0TMWSWBkobwVM
	 m0O6zPWbjpw1RkbBkk0f/kBBVNGG1SXKOeoyyIR0nfrnz3Alfoec/hw1O+PnBR8rV/OS3
	 7f2+wz7UbDKJUYWre0hyQ3whGkySdH3wSS2sR3O6T30DmH8D9P7PBOhh1qxenD5o5RtKM
	 vgnOrGxumgrhcDq0qAM8oYskU6JzdeTOwzJt8l2CVXdziceuqVZje/So37Gcf1M+Zr+6/
	 9dzeabcD/L/07UAQVaaQMDOgwupB1lwFEfhuWQlPc7+m+guvkMSkuo67RvjCSdPyZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10056606A31C;
	Mon, 30 Nov 2026 13:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10056606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D041C68BFE; Mon, 30 Nov 2026 14:47:43 +0100 (CET)
Date: Mon, 30 Nov 2026 14:47:43 +0100
From: Christoph Hellwig <hch@lst.de>
To: Carlos Maiolino <cem@kernel.org>
Cc: Zizhi Wo <wozizhi@huaweicloud.com>, Christoph Hellwig <hch@lst.de>,
	dgc@kernel.org, djwong@kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org, yangerkun@huawei.com,
	chengzhihao1@huawei.com, wozizhi@huawei.com
Subject: Re: [PATCH V2] xfs: remove duplicated lines
Message-ID: <20261130134743.GA31768@lst.de>
References: <20261126135947.2820748-1-wozizhi@huaweicloud.com> <20261130125256.GA27971@lst.de> <86f04f98-36b4-48d3-9ee9-f4545c53bfd1@huaweicloud.com> <aw17_c76NSFnUD1A@cronus.toxiclabs.cc>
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
In-Reply-To: <aw17_c76NSFnUD1A@cronus.toxiclabs.cc>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Nov 30, 2026 at 02:37:01PM +0100, Carlos Maiolino wrote:
> But again, I particularly don't see a reason to split those in different
> patches, unless Christoph thinks otherwise.

The general rule is to have patches self-contained.  Touching totally
different things in one patch feels odd.  Although we probably spent
way too much time arguing about this by now :)

> > 
> > 
---end quoted text---
