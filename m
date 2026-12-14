Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238138;
	b=B2hLFGp8hNE6xqBd39L6NvFEpvHmvEVMVoA1CwTGmL9UjFGE8VVpl/6ish6AXzx2/Xet
	 e2dM/L1lzKnjrfBf5NbGEoputPZaUyR2JSUAL4yG51q7ZGcS4RP9m3+XwGjzZ3fa37vln
	 MA1IEB0yRgWyUTfjKJXuScCPmj5kNBPCixJ5+3VYmcOEFvz6T2TmJZRXvwsgm7n1KOcQ0
	 zzjO+wMRAk66A5DScOqWRH6ahmKwJY2FgDde4CQqYR3Ped+hpxaHNECBJr5eXfUAWAKj8
	 vss7exZrpijxJOOVydIwmd8BOvuNP8w5+e1gkcPyseb0u0WJoHzoNAYtHOhX7imGfHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238138;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=CvUGuH3vmzpY76VsBXuO6MT26Twkwp9bTaRek3TTF+0=;
	b=tcvBoRschvsoN0ColNOuWIQXFQI/2rRv3OY/fsb4IzdQ4VY4peR+sw/MQXR0otLtV+w+
	 jUnSBbiGgj6uSXTOEuhyWOaXwKG8/G2A/+98VoMbll/maULxTXYj4IGLe1fDIe2UCJF/z
	 r51xAg6JgFFf/VwVZlKsFjET+XoPiUEszV+WD7pySG13dqDj/iLuFta3hjRFuO+AE8V/t
	 ffYm+UlEMMUyj/9/u/xrLuTlF7kk0y/3H08jwlTG4cozDuhZuxfPVbi4wAlnFYgZ7p5Jm
	 eW5vdQnaWiaEmfgtVLYA86sOeL6InfPR7y7SGxXgqMpq3sheem+WcE1ALxkboc4qWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8C1606A31D;
	Mon, 14 Dec 2026 08:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E8C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8C1F168C7B; Mon, 14 Dec 2026 09:48:53 +0100 (CET)
Date: Mon, 14 Dec 2026 09:48:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Christoph Hellwig <hch@lst.de>, glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, vdubeyko@coreweave.com,
	brauner@kernel.org, linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: Re: [PATCH v6 02/11] iomap: add
 iomap_dio_fallback_buffered_write() helper
Message-ID: <20261214084853.GA10118@lst.de>
References: <20261211010633.502503-1-slava@dubeyko.com> <20261211010633.502503-3-slava@dubeyko.com> <20261211081926.GB28433@lst.de> <c8de37533031916402df59833a93cd772d38a0d1.camel@dubeyko.com>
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
In-Reply-To: <c8de37533031916402df59833a93cd772d38a0d1.camel@dubeyko.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 11, 2026 at 02:27:17PM -0800, Viacheslav Dubeyko wrote:
> Yeah, you read my mind. :) It was exactly what I was thinking about
> during v6 preparation. Let me split it on iomap related and HFS/HFS+
> related patch series. Are you OK if I prepare HFS/HFS+ series without
> iomap helpers and then modify the HFS/HFS+ code in iomap series?

That's fine too if you're otherwise ready for this merge window.

