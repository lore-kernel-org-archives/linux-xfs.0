Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234427;
	b=euj3pjbc8Sw5hs5mR4mt8+YvFBSk2Y0GfdIJNDzxMi+sgiRBwfddBdQxVntR4Xn3QnQD
	 ctmJo8wjZSmjQc17YC4XTjNGyWnMZrgIkAbHetu+CLp/VQamX0lK3DCcuLPzzF+iBYawI
	 1yqWykNZdeC7f26R0pkLyNmVHQTzsJAvMNKW1HA9fEHlBdBOkGw6BTGj65GrpqEJu39qg
	 P4rA+mqY3EdV0uUM1yx89S/ErNblBtxelmSyxRHMF8K577+M20unqJQrKPB/iFonI+E6Y
	 jAV2Oir+SPhj3MBq/klTpmb98mtPYqkJ0KOEEK9+54jKdNA9umDi3H0HaOvbdZ/db7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234427;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=vB5iKqH4zYwFu7mcFaGi1PgIYV3IJ9+/a7qOTITXrSs=;
	b=cVcxS4eOv7X5alIAXaaihLbhGmuOf8bqhM9XF3fw62rqyV2qsauRv+Qk0e9+Fy2DmOTL
	 9lG4HeZTH+kHSpakDP7i3RKi4XCfbru4l5kbZ96M0vTwbYdzDuYMg8hDzyHhzGuFJF10i
	 h0xYGICG30dVHxMtTNpFzmphd3t4jy5m640qsNKpDYk4qmnvz10e3UDB4wxTD8Fxmuqxb
	 x2lDjvTyLmzirhW6xE5so50rL1xUeD2GzHqe3dO2TOM7StfuXA556USwqCj32lq3sNorF
	 xP8KYbX3k+jDP34zH3sJihjSUZW8mDKts1GY1dZ0PtVnOTQxt6rXT7YpIg1B+AI5DQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577FD606A329;
	Mon, 14 Dec 2026 07:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577FD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4F96F68BEB; Mon, 14 Dec 2026 08:47:04 +0100 (CET)
Date: Mon, 14 Dec 2026 08:47:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v22 11/26] xfs: don't read-modify inode flags
Message-ID: <20261214074703.GD8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-12-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-12-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:32:17AM +0100, Andrey Albershteyn wrote:
> The read-modify without lock and inode_set_flags() is racy. Other
> threads can modify flags in between.

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

And this could use a a Fixes tag.

