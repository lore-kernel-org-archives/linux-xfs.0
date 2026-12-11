Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977068;
	b=qxa70634fA3El7Xx3w+SYxOGTN4I/nuO27UCOqrnGJ7G+VCSYokRr6O0iqgkCXuNRlaI
	 6UhcptNZf3ZG6ryXHf/+PaCGy7Nl76Y31yUvzugRJDSb9x9B68bQmu8d2ZVBqhuDpghVO
	 pWWURLGtfBQ/CKyHNgk3UzZSt4gPtblkRyT05HFu5p2slpaHkZ3jrkCcQfpa4vX2SAj14
	 wmVckrQD0Eom4dFA6Z2DUc3b3XI8tUOkPJEiAAxST08zkfxEHqL6uX86EPC0btLGKV5yP
	 CuWqceO27le1Yk7UTG39TiFuZtsAoEg7jOyDw6hxwqd+qNM88r3w77dhgd2tsFKj/yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977068;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=G/hp3eBsB85URecDWnYt6OxUoUoCqERQAfebnWplgR4=;
	b=z0AVdyxrNoJWyXuxJzzdHoqehIQmmsI3HgU9Ti8HzuZi6AadpCCCBeszjYNisamRbH4O
	 j+IyIAb2OeKRlg/AFKJmPUOlaJXGwnI43hMWsyTJu8mLL+bYTVqdzayKLln3SxFNIev37
	 ORKtCQGjzEpfyqW+nHtLidPH9NkKsDLPCW4ZbBmm32p7B0VN0HYArttvD6GtYsXm6O009
	 ob3forhtEag4UU7EX6Wwr3mwIgHxHhHSsZ7tCcmCpP15NHDBUha4JHfXtbaJ97h0TBk8W
	 PCwVBs9pOLKc7s7fo1SiLIOmlzSXe/xjLk0Jvz+9RPSkbWBCaELt3Wx913oZqTbn85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC668606A31D;
	Fri, 11 Dec 2026 08:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC668606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7AB0E68C7B; Fri, 11 Dec 2026 09:17:43 +0100 (CET)
Date: Fri, 11 Dec 2026 09:17:43 +0100
From: Christoph Hellwig <hch@lst.de>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, hch@lst.de,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com, brauner@kernel.org,
	linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>
Subject: Re: [PATCH v6 01/11] iomap: add iomap_dio_end_io() helper
Message-ID: <20261211081743.GA28433@lst.de>
References: <20261211010633.502503-1-slava@dubeyko.com> <20261211010633.502503-2-slava@dubeyko.com>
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
In-Reply-To: <20261211010633.502503-2-slava@dubeyko.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

As mentioned multiple times, I'd much prefer this to be called directly
from the core dio code if no ->end_io handler is set for writes.

