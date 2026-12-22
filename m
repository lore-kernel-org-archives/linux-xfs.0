Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932561;
	b=Nz1p3WZQ5uleAvbUIh7PT22d8SiXQ3A3y2oHvuTBTJqunqeuAqp9MU3w8e3H4aw4wSoo
	 s4A8X1MpaoRUGQVr5ibmFJRuU2s9OGxamqShLh9N1EPC8wQGLDUAYvRf9/Y+e95IjqL6g
	 MxN7GhC9/Llu3yV/41h4OnmR8pxqwnkcGlzSGoqzzEyEGxqzVHaorXiQ5ZPXoQmzjgZYG
	 Ehis/391Ku8SiCidlaisD3m0HDkgq6D8E5xvZi+XP9s4QRyRBSSCacf4tdl9MzcZR0Tur
	 yiCDjcnCZEeK2VAQ4xVHhIqzL/9G9Vv//GLM0ISmr1YzLkAms6FwvHA1ue0JZNbHG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932561;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uYcSwMTI7aBiDDHf95HmFB36WXRF4q40ri0FXrPCifk=;
	b=1rj7yHHF4ulJwfDT9YA3+WPba83lUfB4/SuyB/jV2NhPy20oeg9MlIKIxWbmnSr+ilr8
	 nO2MSjtLdyRtDQgakEfG1kd7gOivbW6ubU9f3YVerki42zHULmuNkyFp5ogha5daNxg7z
	 BTTlRJxXZO30/V9IH3IHuw1JZe3tpWkt6swweDej/ym2kF3AniZkb8yw3a9SguWzmsUx2
	 QMx6HS/xGle7G98m+bHx7EsluqpA/8ZSEyksy9HKVOEhRJZoXNvJ7RtoMUuTwoLxqx4To
	 rklx7fDyUwbyvN41i3JCNs8+8XmsWCRp59m5HeExAb5nsMxiSbmKJnAWE4szhTY2Hjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqLy6Xzz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B73606A333;
	Tue, 22 Dec 2026 09:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqLy6Xzz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BDDE1F000D9;
	Tue, 22 Dec 2026 09:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932561;
	bh=uYcSwMTI7aBiDDHf95HmFB36WXRF4q40ri0FXrPCifk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dqLy6XzzX1Q00LDrbR5HuIHGVBEut2K1dhEnSH4cntGBEgh1fIsNym9laQXgcIcdT
	 /8SjH2ARbcHfJer9Jmr/R5HozFECKUn3hASrXkxolfs5cn0jNnI7a2q0WebM8nibrC
	 DOF+9xBEyhLzLZFh+sEyFSw0jQIHeWXCh8Wc70pVnisTa1AgvOge2ur0/JvUGiRJ/Y
	 sRU8AlrmCbwMsR6EaVCOyLVoGyMQNUtpMCW2wydq0AmCpotq5VhP2S8jLyVekjHYcj
	 b4yU1WAn0N6lnkkXs/EWX4IMMh7g4solpu52WxXISQrNbEGuusfOYDTuTM710848zS
	 He4FTcNpfOAVA==
Date: Tue, 22 Dec 2026 10:42:35 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>, 
	linux-ext4 <linux-ext4@vger.kernel.org>, linux-btrfs <linux-btrfs@vger.kernel.org>, 
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	linux-xfs <linux-xfs@vger.kernel.org>, Christian Brauner <brauner@kernel.org>, david@fromorbit.com, 
	Boris Burkov <boris@bur.io>, David Sterba <dsterba@suse.com>
Subject: Re: [PATCH v23 02/27] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Message-ID: <aypFzs-LWBGn_Agl@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-3-aalbersh@kernel.org>
 <20261222081958.GB12315@lst.de>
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
In-Reply-To: <20261222081958.GB12315@lst.de>

On 2026-12-22 09:19:58, Christoph Hellwig wrote:
> On Mon, Dec 21, 2026 at 06:46:20PM +0100, Andrey Albershteyn wrote:
> > The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
> > Filesystems could return verity status with GETFLAGS, attempting to then
> > pass FS_VERITY_FL to SETFLAGS is not allowed.
> > 
> > The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
> > however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
> > doesn't work on BTRFS for fsverity inodes.
> > 
> > Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
> > file that didn't have it before. This fixes get-modify-set loop for
> > BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
> > file_get/setattr() path is fine here as this flag is cleared right
> > before fileattr_set_prepare(). The future fsverity support in XFS would
> > also need it.
> > 
> > Cc: Boris Burkov <boris@bur.io>
> > Cc: David Sterba <dsterba@suse.com>
> > Fixes: 146054090b08 ("btrfs: initial fsverity support")
> 
> What's the plan for this?  Should we get this and the constification
> to Linus ASAP through the VFS tree?
> 

I can send it separately

(and the xfs fix too)

-- 
- Andrey
