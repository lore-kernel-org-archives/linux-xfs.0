Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288734;
	b=QlP1SR829dEiSg3nbYlZR83dZFMd2O0Dx6LrFOJDasxrSjmUrqYercEL2UbVL3K2p1PO
	 c+mMiYIN38Eli3KX/zbkF5Axpj/z/tR4zGnC63XUrM71sNuhDexuVjpcHldF7aGtT026e
	 5Om46I0OrMyadETOZssdxYAwQoQNNLGdmd7jg8JQB07amRWMY9eR/qwfvdpb79eXCi8hl
	 261CXacbeePUq3xKHLEZ5ZLJtJdZ+QE6fpkSXF/Djavjg56/how3vLwENkpeENIn8FTCA
	 ZZlD4MJOV7CoYnIvYki7L0xaeJbVfACK+WrHcry3+d8Tx7mxxN1wubnoP9hyPU8WsIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288734;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YS/3CwYOkpe0wLrkcCv8Wv1EwXarHF0b0PaMUEvSblw=;
	b=KqwdpnNzf6hfFaEKVFQWI+2N9YJAEL9vpyMJguhVuhPPn8pWnQvVl2Qic6uFRneSbl2b
	 3ySo+POxHHuiut+MHZdkKpDO+UQkSX/1nj7eOzPNYebz12hnjPh4YTOifN3bcKwkYj9EQ
	 9UD6fSEoNvDhOHbKil5Cs7ILtG3NAdOF9BYuUYPnkm3FiKUfeFABsSeYF7HqL/NkPe1FK
	 ysT93QdwEtLDIGAf4W5uqJNIXfdvYxIAm/ptP1biKNwLGEMZy67nhNSuB2aSIDB9Dpsrh
	 48+Z8OXWMGb/nMYm/Fm2zFPmUHWLnKbVdofF0niYhmU7I5wsXuSBe/tfIbfmSU1NpHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DX9buV0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C210606A322;
	Thu,  3 Dec 2026 09:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DX9buV0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B84A81F00896;
	Thu,  3 Dec 2026 09:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288734;
	bh=YS/3CwYOkpe0wLrkcCv8Wv1EwXarHF0b0PaMUEvSblw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DX9buV0vgyvAjI5G1biAPEGiwr0MBm9w2/X/Ar5JNhNpCbWc8A6NsSzDYQyXMd5BR
	 UQB+s+gjrclikwb82IRsuIP4kIq865Ga4hPdENTpJkLIafJo97xb3DtNguDl4tqjws
	 +26cojnxcjZ4OV/bxMoWDMpdqnQ4Ts3lHLgQ+RNg5h3K2MCT3xKjjcnJ3isFdrH29B
	 w2T5JNEaFs7ywuUukg/2R7UNUcojIgcN4N7nSTkzUOuKJIRzhm4fgNwOny1C1G53bd
	 a5muCyj5AisULCxoyQ1CIJJwJKKGMHlvJOhxrV3jTG3A+mYhTcJ6uov2tYadAjGE8G
	 T3PX6riu2nHHg==
Date: Thu, 3 Dec 2026 10:05:29 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>, 
	linux-ext4 <linux-ext4@vger.kernel.org>, linux-btrfs <linux-btrfs@vger.kernel.org>, 
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>, Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>, 
	fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>, 
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v20 04/23] fs,fsverity: reject S_APPEND on fsverity inodes
Message-ID: <axEsWBu5XBlanPOI@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-5-aalbersh@kernel.org>
 <20261203000530.GE338490@google.com>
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
In-Reply-To: <20261203000530.GE338490@google.com>

On 2026-12-03 00:05:30, Eric Biggers wrote:
> On Wed, Dec 02, 2026 at 05:56:34PM +0100, Andrey Albershteyn wrote:
> > fs-verity rejects enabling fsverity on append only files. However, there
> > are two cases when FS_IOC_SETFLAGS can turn inode append only.
> > 
> > The first one is right before the lock is taken in the enable_verity(),
> > making original check useless.
> > 
> > The second one is after lock in enable_verity() is unlocked, therefore,
> > when merkle tree is being build and after fs-verity inode is sealed.
> > This one is not critical, it just sets incompatible flags on inode but
> > append-only inode will not get any writes anyway.
> > 
> > Fix it by checking S_APPEND again under the lock, serializing this with
> > vfs_fileattr_set() and reject S_APPEND on fsverity inodes.
> > 
> > Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
> > Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
> 
> Does this patch solve an actual problem?  It is not mentioned.
> 
> Setting the append-only flag on an inode has never caused writes to
> already-open fds to be restricted to the end of the file.  Similarly,
> append-only files can be truncated, unlinked, hardlinked, or have holes
> punched in them if the syscalls were already in progress -- even though
> those are operations that the append-only flag normally prevents.

ah didn't know about that, yeah, then lockless check is fine

> 
> The lockless check of IS_APPEND() in fsverity_ioctl_enable() seems
> consistent with that.  It's considered an operation that's blocked by
> append-only, but it's accepted that it could occur anyway if it happens
> to be ongoing at the same time the append-only flag is set.
> 
> I assume LLMs don't like the existence of the race, and this is why you
> added this patch.  However, I don't think it makes much sense to change
> here unless we commit to also change all the instances in the VFS (which
> are for much more common file operations than enabling verity).
> 
> Also note that if someone does have the append-only flag set on an
> fsverity file already (which was possible before, by setting the flag
> afterwards), then this commit breaks the usual FS_IOC_GETFLAGS +
> FS_IOC_SETFLAGS sequence for changing unrelated flags on such files.

Right. Anyway, without write IO on already sealed inodes this flag
is harmless I suppose.

I will drop this patch.

-- 
- Andrey
