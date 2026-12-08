Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701282;
	b=kxUCsKjBVxWYQsj3YyeM35xA8yXKzksv+6qmqSu9s5LhewODd+xsFNZ7/XVTRig2RFMA
	 /7kltt0AFPh38JS6k6wbSqwr9m/MDPOl+6+xlzxXdKCdzCGUM5C+aWjmwMoQ2OgGUg5dr
	 1jhb/MVsFy8ZO7T0r1t33qhk+YeN3++ytGcdSK6Kgr4VF2FN8qOEC6O2WPq72qOU4upze
	 AoVEFqah9rUnkl/q/ImjmzIykasHMoxUm2tYbwO6NNjBwdSh4fxw2riTu+kEvEvb/qcOD
	 sK73oOCqr+1Qm2puskFALibG8S3po+K++ycWUWQ0al+cNAGSzwuYeWf8H+B+0pEMmMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
	b=ke/7d0DKjKZkfM1c/NIfJA3jfI3Q+quBDh6vBpDvDoG0XwOi4oM9nwnsL4hhmtrD+gLb
	 i8I+8+3YO6qvZGxCtHKdTLvjcR/0o2SxO3/VYW7qh/jxq/wpEiGORttXfScZc8VP9D7u1
	 zQAjymRQkpV+DNgdw0UqRi1D/tCtoWtFWxPQU5YDs0DmX80Gyiu44tLkacFi4eG4EFEko
	 ZJvtjEAIrQuBdVBodqEQV2ClVbdeh9zHPyaOoZWes8Xp+voHc7/GA6v8RZsxwtQI9gVLY
	 3qCJnL5z1Et7T9/6gOrxT1VJnX2QFVUhCzh1yen1ppZvILnzryejvvggKUdTNjiWpMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaRDcPBb;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616FE606A330
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 03:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 616FE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaRDcPBb
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso1550166a12.2
        for <linux-xfs@vger.kernel.org>; Mon, 07 Dec 2026 19:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701282; x=1797306082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
        b=HaRDcPBburXw08nRLyABytefZCWvtSq1D0BoGmMwqnz8+1UpsKTAoQmr+cDPN7VLtD
         gyhpUQoxnHaTf+Ie0gTvDnDYkKyHFzhNCUg4z5Cp0NcvnmRtEW7XKKWEv61mgYQF7i/w
         XApHZFgQMQOWSpOKpwD8mYve2rCnBkpzjZvuEHVgW8eUidPaKJ5gznj2oIS68jad1mt5
         t0SSdKX5eP9KhSR8SK1JdpjgNKh4n1HqOyJdF9GigPaLG4hjlTnihm7mPP9+eBG1tYbu
         BpzbUYBOXqeKaGyDT+v6tY+F2Be9mTCAA1inWAUV71s5rhBlBt/qHgSUMUeCmYZj1KQ7
         P4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701282; x=1797306082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
        b=l9WUiLNPb4wBVdVKA/KbKCQrK32bgcKFUiJQGCVpavBGkLoEI+/CCJ8vfkdx+c/q5A
         FqkAREMVj5v4D5CeBzlsjCc5ArpIRlpXH117972wOpA0NMgpPaHX5FhM1w9he4JYiVds
         I++Kf2jNHsMzejcBcu4lRYErfaRPKWXK7hQ7AlRfqaq/bLe2l1t8CJTf0c2FQozinHln
         hbctArukKPxh1oQpSB45lLZ9L5BVGVElnhJCr8JSAqqHxIVzkmCe0OU9v+TWmgr5uv2e
         Zc2ioEYXI+FP6NAZrwRLjl69C9f/B3Jv3pGV0G/i8+wz9DmaHxWR14Fa3X2LlaaOMl/q
         spZQ==
X-Forwarded-Encrypted: i=1; AL+hErEQwtVXGwJ77z6YEeiksHOq8FumN0kC8NE6mIZpQFT4vptGI1qx4dVTs/wJJyU5exKtfC/IIlAw9Oo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ttSbl6udeQCjz2sC/yEwf5Np2qZURYKK6M6zd8ElTy0EssGZI
	neLwXCmu5ze40/HXkk4IXJjDSMMRt5tRmsasYPXlrp4w4UW67V4ScTdq
X-Gm-Gg: AZFdTZd79kgojk+Fm4xofojhRzLxDLXlyGp307NzwyySZBJw264TVwMAzXZj2qfIkfL
	53GDQ8KHx0gvPDZFU2Hb/NxOWUZYjLo+XZSRTAsgln/ZF10IYPDRYvMmtM3WfUfulmoar3Ey/e0
	Ph2M+Y0xjer6QZD2y7u4OLSfXbJL4Rkr5+1AqLY8znFaIdhClLPgHxfriUPOGGkf0XcfwbLRadY
	IOl3vTdxBXyHruIl59Ci+Ro5S+HOSYVbHLKvnhJBg1y1bI3Ivx+5yYoC9fmMy5lqnJmyKM0HNn6
	LYmf3dw7myyONkMTb5Na2m7oPeJIT3AGIw++1zrSWkv5UfLlxCMX3FTzHW8LKKi1MuGvJCmqNgO
	2R7Z5Ynsvsa3ANLaGDIOLojKkBLX9vkfp7g7RG2bvD6duSCPq/+Qr7zgUedTPxEIoSgCaXlN/6D
	7Sh6RkZQbJo/0xpWUZt7VZrpL+Sh3e71Oq74dN8fZRRa2dsQyEF+MR5aiRXE9KgxLeYKC0G++WW
	ehGKSQE8FmZKdTXwtkypKnrR89F10S/+OfUwgIvk9U98xxCUIt8IH3be4XHX3x/9HZBSHFZD3Ub
	4bE0IM0OIoDiPSwtcPD4qbQ4HvbQwtj/pjZxg7HTnpGh8MAJgtb01h6/G2Mj
X-Received: by 2002:a05:6a20:4f1a:b0:41b:5b56:2474 with SMTP id adf61e73a8af0-41b5b562821mr274466637.41.1796701281744;
        Mon, 07 Dec 2026 19:41:21 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237bb41bsm5565747a12.20.2026.12.07.19.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:41:21 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Carlos Maiolino <cem@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Sergey Bashirov <sergeybashirov@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] xfs: factor the mapping of one pNFS extent out of xfs_fs_map_blocks()
Date: Tue,  8 Dec 2026 12:41:11 +0900
Message-ID: <20261208034111.5-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201081728.GB26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com> <20261126-xfs-nfsd-map-blocks-v2-1-6d85b1388739@samsung.com> <20261201081728.GB26856@lst.de>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 09:17:28AM +0100, Christoph Hellwig wrote:
> > +	error = xfs_bmapi_read(ip, offset_fsb, end_fsb - offset_fsb,
> > +				imap, &nimaps, XFS_BMAPI_ENTIRE);
> > +	if (error) {
> > +		xfs_iunlock(ip, lock_flags);
> > +		return error;
> > +	}
> > +	if (nimaps)
> > +		xfs_trim_extent(imap, offset_fsb,
> > +				max_t(xfs_fileoff_t, end_fsb,
> > +				      XFS_B_TO_FSB(mp, XFS_ISIZE(ip))) -
> > +				offset_fsb);
>
> nimaps must be non-NULL here (I should have spotted that in your
> original patch adding the check).

Thanks. v3 drops the nimaps checks from xfs_fs_map_extent().

> > +	*seq = xfs_iomap_inode_sequence(ip, 0);
> > +
> > +	ASSERT(!nimaps || imap->br_startblock != DELAYSTARTBLOCK);
>
> Or the very original addition.  IIRC we used to have a corner case
> where 0 nimaps with a 0 return value could happen, but we fied that a long
> time ago.

The ASSERT loses the !nimaps part as well.

[...]
> > +	if (!write || (nimaps && imap->br_startblock != HOLESTARTBLOCK)) {
> > +		xfs_iunlock(ip, lock_flags);
> > +		return 0;
> > +	}
[...]
>
> Maybe keep the original flow here that leaves the alloction is the more
> exceptional path in the branch?

Will do. v3 keeps the allocation inside the if branch, with the
unlock in the else branch, as in xfs_fs_map_blocks() today.

> > +	error = xfs_fs_map_extent(ip, XFS_B_TO_FSBT(mp, offset),
> > +			offset + length, write, &imap, &seq, &update_inode);
>
> Passing the offset as FSB and the end as bytes is a bit odd.  I'll
> see if there is a good reason for that in the next patch, but in doubt
> we should avoid this if possible.

The end was in bytes only to keep the byte comparison with i_size that
xfs_fs_map_blocks() does today. v3 passes both in bytes, and the loop
in xfs_fs_map_blocks() turns the end of each mapping back into bytes.

Best regards,
Daejun
