Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927602;
	b=NBY+/DG/NIRq4jEUvmDwkr/hIUfmN/80vhMgQiznmudj2j3HaxFCNZ0nljiHdwJoBpjy
	 6BgHTiQF8Ii1N2glXJbz3uPE9W2WG5q3XZW9uLp3FUJnqkuXJV2dfuKtV6yhZ+Q5M576b
	 n855zlBerWCKNWKtCFZl+8jRcn/SPV3BxR0Ez/D5kzpNDYyv4wbYSG2+fd2l6Or4qRJCM
	 mCLipKKpq4UUIbhe3THih4M6Tk5tK53/TmytTPoXtYwHiBh/CIrE5GunG9bxnr1nr4rsE
	 VVGZLAjW3HLopsnoR4+rz8eDCX1HVH/MJczq4BN0s4QDa279UkzcDckz+qSwOmtxF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927602;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=kVaEZfaGp+JZAjC0ygkA9ri+fjyl6L6pqz5C5UdVtFs=;
	b=JaUe8+xANx7CN8vWcFAAo6vBsK0jfWG0IHf2GA8vro7DPbKFO8QK/6dcG4ghWsRwSBMc
	 ZvG9osKLS26xzEz6rZGa7KP96tI0XyXIhzs0xsAtrGnVYa108nWv7Q6rkE/QxyXQyB3CY
	 l0BG9vpTPZavq3pwLqoOSL0GD0kPCwyVFNJTup693oixavUP18eVPK2W6VBqYv63UNT5i
	 5sL5oRGJ5aIcG0mX27I67+YvIt5VsHabLXh09ZB/24SJMYAqIsrtCfoS25AN7sjt5f2d/
	 R08mAATTkiSWVK1uKPucYooxvN9UpPK+p4424vU62JoEGL28WUJ3krVNYXsPpsIfvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3469C606A336;
	Tue, 22 Dec 2026 08:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3469C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C849368D4E; Tue, 22 Dec 2026 09:19:58 +0100 (CET)
Date: Tue, 22 Dec 2026 09:19:58 +0100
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
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	Boris Burkov <boris@bur.io>, David Sterba <dsterba@suse.com>
Subject: Re: [PATCH v23 02/27] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Message-ID: <20261222081958.GB12315@lst.de>
References: <20261221174645.47242-1-aalbersh@kernel.org> <20261221174645.47242-3-aalbersh@kernel.org>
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
In-Reply-To: <20261221174645.47242-3-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 21, 2026 at 06:46:20PM +0100, Andrey Albershteyn wrote:
> The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
> Filesystems could return verity status with GETFLAGS, attempting to then
> pass FS_VERITY_FL to SETFLAGS is not allowed.
> 
> The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
> however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
> doesn't work on BTRFS for fsverity inodes.
> 
> Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
> file that didn't have it before. This fixes get-modify-set loop for
> BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
> file_get/setattr() path is fine here as this flag is cleared right
> before fileattr_set_prepare(). The future fsverity support in XFS would
> also need it.
> 
> Cc: Boris Burkov <boris@bur.io>
> Cc: David Sterba <dsterba@suse.com>
> Fixes: 146054090b08 ("btrfs: initial fsverity support")

What's the plan for this?  Should we get this and the constification
to Linus ASAP through the VFS tree?
