Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720142;
	b=kJiShKokxFHdSKXxgt4wpZXAc2I4gMMFz6zAh8JpOTY1j0hhY4OW64W9GAS4S4ZFbLdR
	 emVzb4tZPs2MCoVYTzoZbJTbAHPiEw5OhHryBOwEcfa+jGGfH2lP6C2n7Jo63vYnPCe0T
	 BGUr3NVZqa0Lh0zsTD8mwGqqPAqJz0oy2HYuJ+7mdqaSRHLuez9mb4sUQDrQ9OZPHgrmN
	 27NIA8eO7st1xDWecwMbITt9/Blb8j+yO0zYN+SLRnDiHK1g33VcoqK7QgpTmLZaXE6mO
	 8G7snaDIhp5ufvGCdYlYFx3syRnub+8k0Q9XB2YEyiCKDNs7phgfLki2J0pp0oND6SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720142;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=824HBbd7LUSxVi+MS3rMZ1PB58VmFH5/Qzfaq0fqtfs=;
	b=t3Siu4S3XqobeBVXsLiaK+1nwXAmkolAFnopnmeO1T6CO/qFZS9y4M2uXevRX6oGOEGA
	 r5ylLYcRAsEEvRRxoKL6PTbCoarN3qQpmVDiPC4nW+XMyVzBYD8vVfDvdTnuge8s8+Buc
	 d3uWHIyVrG0Pqh7PbLrpV07qJU7u+YG7sw1nL0SCFummPiytY15hZqwlQYoFhDl1oHAM7
	 13Pqn2vQtyKNHzBZ18ooCTqjNwuq4hWlYDYt0YVk03+Qacrp1LFEN5s4fv7moW3NtIXeY
	 M74VOJ6qyh2BcaM849O5lxnRZp7CMjFLP0XsvlUNXNuxPriluFhIGGQRCjEaHV7HQ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xFoXJwIo;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F443606A32F;
	Tue,  8 Dec 2026 08:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F443606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xFoXJwIo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=824HBbd7LUSxVi+MS3rMZ1PB58VmFH5/Qzfaq0fqtfs=; b=xFoXJwIoafSxVpOGKz1EmBBocP
	OK+FTj2AflvlFiT7sBXUjePOkCulPQcSIUOG+1fMK218gIrDX06QawCzgGMs5DhBCS/5aXF6nIv8P
	WULklvdkAFZEaIzxnw/Yz7jSG6m193ovlqDqeEGlRksqI11yJn0UO7XpSxLvGFdrOxXUsjSVYtXcF
	XNxWELHkMla/3h7qGeLEotLxEqeiCYpcCLlD0poZu1H1xIEat73ND+LzSN/xSygMsaJH2QUrbX5jA
	WLOYUp638xRBkHpmCq8mzLSM0li+efbFEkw/DVcnv76Wi/CCy0fe4r57vvzXCTeyyAcOE5OM1dGYz
	Q6vVHzCg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqz1-00000008YvT-0abF;
	Tue, 08 Dec 2026 08:55:35 +0000
Date: Tue, 8 Dec 2026 00:55:35 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH RFC v2 2/2] ext4: don't report a truncate's -EINTR as a
 filesystem error
Message-ID: <axfGB6nWH1EniIA9@infradead.org>
References: <20261207-b4-ext4-eintr-v2-0-5131ab55a302@northecho.dev>
 <20261207-b4-ext4-eintr-v2-2-5131ab55a302@northecho.dev>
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
In-Reply-To: <20261207-b4-ext4-eintr-v2-2-5131ab55a302@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Dec 07, 2026 at 10:12:30PM -0500, Christopher Lusk via B4 Relay wrote:
> From: Christopher Lusk <clusk@northecho.dev>
> 
> With buffered_iomap, ext4 zeroes the tail of the EOF block through
> iomap_zero_range(), which fails with -EINTR when a fatal signal is
> pending. A truncate whose zeroing finds a fatal signal pending gets that
> -EINTR, and ext4_setattr() reports it through ext4_std_error(), which
> marks the filesystem in error and, with errors=remount-ro, remounts it
> read-only.

Can you create an xfstests reproducer for this?  At least XFS would
probably show the same issues, maybe also some of the newer iomap
conversions.

The fatal signal exit was added by commit d1908f52557b ("fs: break out
of iomap_file_buffered_write on fatal signals") which really was
primarily about actual write operations, but it also ends up affecting
zeroing und unshare.  I think for unshare it generally is fine, unshare
very much is perfectly interruptable operation.

> A truncate-down zeroes after it has recorded the new size (and, with a
> journal, added the inode to the orphan list), so it can't back out
> there: have ext4_truncate() zero with iomap_zero_range_nosigcheck().
> Its other callers get the same: cleanup after a failed extending write,
> orphan cleanup, eviction (which sets the size to 0 first, so it has
> nothing to zero) and fs-verity setup and cleanup (a filesystem with the
> verity feature doesn't enable buffered_iomap, so nothing changes for
> them).

In general I think a lot of the zeroing operations are once where we
don't want to randomly back out.  So I suspect the better fix is to
opt into returning early on fatal signals.  Write and unshare would
always do that, but for iomap_zero_range I can't see a single caller
where allowing the fatal signal to exit would be a good idea.

