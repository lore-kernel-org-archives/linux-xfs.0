Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581063;
	b=Y8cJXk51SsKr3lLJUzVw5W7DqYECzpqwRmZOVySIPi5R50muWhr0osEr6Y3kK38DcWEf
	 o0IcazYr1Lxc9wgGALdI1yf/7CVanlM1m4Mq46WqnM1Rl4l1+NGIMVNK2giwLGdSvMgzZ
	 /HUl7PooImFFDx5Vy3Cn8JEIwmF+rZo2xm3uTB6hgFgT9B8OkHwF5tRoLUORaWWNumO6+
	 wdmQUqpqubYpo1OSXEsu+qiqqZkS3affNdyV3YpZbs95cUFfYawxsF40EHf7LdMSCR3tZ
	 pw+IMcGe8ZtXWnQA0ushawEhg4isbav++5woJzCKapQwRfW+ug1yA8gTwV6R9IJDj/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581063;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yVYzIOida/eMBj7RK/T8r5Ifx2+EiJ8fwnausgsMoIU=;
	b=4rXhKJIyC5ldmNtqxphiyaGBXZcfAB/BofF0EOSiQfwYhSpw02XZjzEj5Djph8l3uZjn
	 1IGszyj2rp+OQB3WiYo2af7ryOxm6Bwnas41BPX9A6hHpdAW/JljGnSg9TUIh6U9FdurC
	 vM043tdQ3HlcpkIGCxAW579HxNavbGBW31gPNfuox9q54Ijs6IT4mJW/hOZWD+075U8On
	 cvfKS0CytzUPGvDv691m8RC4nleCu96QtDkXR7UwkSzOebLlPHmJoZZLi2VX9ERnf6rD6
	 jAEp+izOjGGX5tQcb72i7I/clJR4y0pmJNHknFjkdv41RoHlUqqhTGloa2uG5ByxNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761BC606A32D;
	Fri, 18 Dec 2026 08:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4EF5B68D1C; Fri, 18 Dec 2026 09:04:19 +0100 (CET)
Date: Fri, 18 Dec 2026 09:04:19 +0100
From: Christoph Hellwig <hch@lst.de>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] xfs: flush device caches in syncfs to avoid
 data loss
Message-ID: <20261218080419.GB12238@lst.de>
References: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io> <20261216-b4-xfs-syncfs-flush-v3-2-dbb6cec5c271@bacik.io>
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
In-Reply-To: <20261216-b4-xfs-syncfs-flush-v3-2-dbb6cec5c271@bacik.io>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 16, 2026 at 03:16:45PM -0500, Josef Bacik wrote:
> xfs_fs_sync_fs() only forces the log, which flushes nothing if there's
> nothing to write to it.  That's the case for an in-place overwrite whose
> timestamp update has already been committed, by an fsync() of another file
> for example.  syncfs() then writes the data, but leaves it in the disk
> cache, so a power failure can lose it.
> 
> Fix by flushing the data and RT devices if the log force didn't.  Don't do
> that on a frozen file system.  The freeze has already done it, and if
> device-mapper has suspended the device, sync() would block.
> 
> If a flush fails, shut down like the log does if its own flush fails.  The
> disk may have lost metadata from its cache, but the log's next flush can
> succeed.  The log would then move its tail past that metadata, and recovery
> couldn't replay it anymore.

The same would also apply to at least fsync.

I'd much rather take the previous version of this to fix the missing cache
flush, and then do this policy change (which looks somewhat reasonable) as
a separate patch that includes fsync as well and stands out.  That allows
to backport or revert it separate, and for a much more descriptive commit
log.

