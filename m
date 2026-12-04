Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376951;
	b=DOEnUWG1g3nACFnzSu7+SGhIiXRyYpVMnhEjN0vWnzfzTuMlnH6yf+YFk6xeHecOdB7z
	 TNOzQWbLk/INwfLtCXd0JMWikF21rhSI+2Pwf9IRBBjHluptFzsj3Uws+kPJ8UX+EVXUy
	 UBaoWeBrQhLpBlyKRx5lQEiRQReFYjhF4pvadlRSqrk2ByX/GoWKQ4z6P1DcN+ALwXFSq
	 HOoSX8op6DvNcaKHFjC9MzXOcliu+syHzjAyj6fp2qZkCkFJq4SeZvZD5ntctHpLz7Pyt
	 6O7VeHay+B79l7TKXg7HJw6l68roLEtV5argY9YHdwA/i4ifHEc9dm5AnQRhR5xPlgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376951;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=MDnM2Wo8YQdPPUVEOKLmqXhD3AzFbqhfCfaA6DjeOFk=;
	b=4EobjW/Zh/alKlM9pA62azsHy9kqAzK66uUtwEiGoFbB+SBo50T0d6BP7lEKrVK+jtCQ
	 PY02Q3zO1RXWgC8sQPwKajZQu6/Acfc97Lm8nPv+QPpBYu/YerDwMhANM7ec9jG5zVA9R
	 jM2UlC7na9KhAjuLG8y+zZWI4F4wpO9XfTJnGioGgDl0nIxLUm6DtIO5a+qFJs0mLhJ1h
	 WurK3NCqIQxQUNDvpywsDwAIygUOs+trHVxuNsQM60GoraqSftFZHlruQDZjd/DaCS6fZ
	 k4QLjxjApmzzqPoO+0UjDbnxPDWhKIcnGtsB8Hd+PvDXv/HA5s9WbOwt8jGl9qGKR/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF727606A32C;
	Fri,  4 Dec 2026 09:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF727606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4F5E068B05; Fri,  4 Dec 2026 10:35:47 +0100 (CET)
Date: Fri, 4 Dec 2026 10:35:47 +0100
From: Christoph Hellwig <hch@lst.de>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	Christian Brauner <brauner@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3 00/11] ntfs: delayed allocation accounting and stale
 data fixes, part 1
Message-ID: <20261204093547.GB22717@lst.de>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me> <20261204093514.GA22717@lst.de>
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
In-Reply-To: <20261204093514.GA22717@lst.de>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 04, 2026 at 10:35:14AM +0100, Christoph Hellwig wrote:
> Can you please point tot a git tree for review?  I can't get this
> applied against either master or linux-next.

and this was meant to reply to v4, sorry.
