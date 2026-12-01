Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130281;
	b=wKfmL0ZcqShgxAZG70nLjNd/HluO2P6K/I5UsqCvBIWqCyZ4Paw89VAL4AJH8uV91hWK
	 x3pn6dM+5u+OJnIBLZUL47C2Rd7OGMT5owg36TqCzSazTepxSLSz1pQ2/ImBYwes9b231
	 EY603T/FJCTpUwwIM0LpZoQ5FRz5SK2MVFPxwVgSuFV5AqG9H4F3hNeyBJRBxMTMRMYI/
	 hM9xOnRg5lk+/EPE8AnhcCObl7g3GvAJuDu3vw0O64y7j9EaaGSnrdwvpawyfruV2qW7i
	 NU5G6ui3u0AHXP+I9gyuuJt3nfD/NTTycobJNh7VD5s6Gt+WVLea12g9c4CjeI25TuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130281;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=a8brNt6J592fQxJL66jhX/99kb7xszgRG7OdDtO6vvk=;
	b=r8SKC9i6Ss+y1Or3r7ina03U9r4E7r4N//7aa9Sn5CYPOJw/x0gFCtQJ0SKPbNxcxuE1
	 nELukI2KI2r+G9vJRzHvuQGPpTpwCkrForXcUAov94fXv7DZzrmriQ0jTTGc6SnwMHhx6
	 f2f8VmC7sJVdbbYh6Ij4HXVFVKtMAgD1vsEPpLgrZvkilqJw/ZFuIv0aOPaXmCStduGvW
	 P8gjO5tX9IuE/LYgWzs6T4ba2lKnR3jbC7hHxpMOn8VRR4wM3GWICJg0ZMGlGp5iJPtqx
	 HkItyMdi3l0PxouYXM+l6lGNGe7hVhoGRB0avzVwN0nmzzFN0+Ws8YJAP4R7XzUMt0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4m7ODKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C761606A320;
	Tue,  1 Dec 2026 13:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4m7ODKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9CCD1F00919;
	Tue,  1 Dec 2026 13:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130281;
	bh=a8brNt6J592fQxJL66jhX/99kb7xszgRG7OdDtO6vvk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Y4m7ODKrmY1pY9l4qlpMy6jomi84jLtKrJGl5Vbjj2NJg5QY0amVWMDcU4lHSrcPs
	 SV5QUdm/HL7p85Y0pjwilDe5thI7TNQL9GpnmOPGbpnYEZtTJaVjj73HXL4Ew4YGf6
	 9WLdQKvoUKqEX4rirRsuhuvvo9hxZ3Biqgc7WxOFRuZa4//sgVeP1bKrWWntXLmGml
	 5Nzod2sHGf6sLtQN7vPc3TTTcKGC+Zm8how8p8ifQX3ytp0mA1wqU1SYNkql07qJ8i
	 NbWtoP7az7/ByXiuurD7gQ84Ah5W+qLcjUO/gcifPWm/z6Zj/5OJSGSj/iP54F4+Fi
	 00O0C7pI5QruQ==
From: Christian Brauner <brauner@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Hannes Reinecke <hare@suse.de>, 
 Pankaj Raghav <p.raghav@samsung.com>, 
 Johannes Thumshirn <johannes.thumshirn@wdc.com>, 
 Breno Leitao <leitao@debian.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>, 
 Christoph Hellwig <hch@infradead.org>, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel-team@meta.com
In-Reply-To: <20261120-iomap-bdev-isize-v2-1-f25cc668fbc1@debian.org>
References: <20261120-iomap-bdev-isize-v2-1-f25cc668fbc1@debian.org>
Subject: Re: [PATCH v2] iomap: don't update i_size of block devices on
 buffered write
Message-Id: <20261201-zugefallen-dreikampf-aphorismen-256d675170b7@brauner>
Date: Tue, 01 Dec 2026 14:04:36 +0100
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-04696

On Fri, 20 Nov 2026 12:24:39 -0800, Breno Leitao wrote:
> We are seeing this warning on an arm64 linux-next host while the ublk
> selftests run (stress_01 deletes the ublk disks under fio buffered
> writes):
> 
>   WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x37c/0x490, CPU#40: iou-wrk-3496756/3497370
>   Call trace:
>    pagecache_isize_extended+0x37c/0x490 (P)
>    iomap_file_buffered_write+0x38c/0x5d0
>    blkdev_buffered_write+0xcc/0x138
>    blkdev_write_iter+0x32c/0x4e0
>    io_write+0x77c/0xff8
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] iomap: don't update i_size of block devices on buffered write
      https://git.kernel.org/vfs/vfs/c/dfd4ce60416c

