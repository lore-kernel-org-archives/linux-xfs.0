Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797853818;
	b=iEOcXfzTdUSBKMKDFLm6E5xhJYlB5MTnW8N+N2umCOqonUaDs3EtZc84YJkdmeIqOgor
	 4QTOSESIrQpzRIL7wMqyEgDHcyatVdwqV0ZYZBIB0/ZFtd4TB+FQG5XBqxnfrodzPPu3f
	 yNdp8yoNmTlCVhwYxxt01rFORVQKWtPaggghPRaZ05M44cVaX5d3xKeHFC0LiNz5LTFuH
	 sWEHhieV9HpMdNJqloMo9/sdhTrMspSM4Szm1c26XMrg3zE84OffYEtUfx4uYMaU/qn+R
	 IVbe3qMLEoWqhNI7l2X6VNiy14yGxALpC4eJD/QJJJBDRkZQDByGh9Q/dyf5kW8/cSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xdV2CwSCUyMLLBBgkmYgmzek/dbj71ltnqdaE1yLaV4=;
	b=ReAYramMbh4aDjV2SI3cU5aDQPkfLSuSk2YGjFSw096UnQ5xzTKoMAMiXIClGYNeON+h
	 ciVyMZpNv3FxNb2b7JJNcr+WsVM8ll3LZVVjXgecu79lxONGZbQA0nc68+j4RJy7JpCAn
	 zcioBVr+6kQCtqLtTz8vnqUOIVoy1TILt7UcTAzLHw2niCpicIWaR3KWVh/jV4HGmfeFu
	 TSpITv6ErgN0SzJ9YcQJCCRUcdBUPibh+CMh/oQAlxPyu+FNs6mS4PG7oQjRpsUJUCiHD
	 HtAjFdVGbbLTr8pIZg/qqWmbW7aMLMTHjw3FufFBk+iVurJvqwrnMV7wJWCll0amiwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9gHg3XL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA73606A33C
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 11:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA73606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9gHg3XL
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8654b652497so2650264a34.0
        for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 03:50:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797853817; cv=none;
        d=google.com; s=arc-20260327;
        b=P86LcVBJXL9KFt1lFRbTHOpHa6E63shL6WlX6DC6Bso+FCgJogN1rPvkwQmp38ZIG6
         dl6UVcCJORpsXk2xg2+9o2YbD344DqxYU0O7FrJL348YnbxjAnwq8lNG+Ful2mP40wzp
         sYV75CLF6eOpTEW2uLqEr/2ZfbnvH/JQXmgHE+EOB1VOd3dQSz15dZVbC9WAYVT9Y8oD
         /1yb6ernkCvbDfeEY5iPTM/oK41Bn/v1DWZkHMWKVZAg23qAoqio9+8Ky2WA0w8mfRZl
         89oYNBM3KB5Y7jn/KRFMxERFLCC7m5RBu4kI8NVkg/9RjOiXB9pi5tdPV63HhPw7dlN5
         AB7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xdV2CwSCUyMLLBBgkmYgmzek/dbj71ltnqdaE1yLaV4=;
        fh=G6zkF/bIAxvY25GlErLQJPBfk2p/EyN5MeUYkXasijw=;
        b=KLKHQ4GL5LeRD5t+mlFwwpVdS56JEJWJERwSMaiRWSNMueNnWu/j8BojE0OvPlrLnY
         G4rErE3xk+1G4YB9+lChLU950oLSR8WWO1P/ArzbNLqIfmxhDbg3hzC4AdCXQ3IQEoTq
         rREazznU8PSePAJ82eUF93nfnKBHFw/ebF44lFx6Z1T9uCqn63zMJiqcmih4/zX0psr/
         ShczM/e7pP7wqA8TJIBRUB/3ZB04pafh6yBPQI/N+T5bs5tMYBy09jxVEok8RvrvbYXk
         nI5rirUCMedxia3ul8N/49KelVWauabT6cy8IeRueEDI7Iw24r34VJnHuJXi+VARc20x
         4O2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853817; x=1798458617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xdV2CwSCUyMLLBBgkmYgmzek/dbj71ltnqdaE1yLaV4=;
        b=l9gHg3XLGCrDi6eVU8elv+/vfXTOsBM6aBASssCyKF4y5Y2DJxxywBXslH+eHTp3UP
         190zS9cV7rQ0mQ8lbtWHhgBCQQTIv40Aiu+Hx9kjdwNXB2J0IsWtDoq1PbzlF++p/P5r
         xv1zOaEwVhhCBEz/QRns7QU/ACkqfOIuOZ3/zbyKw0+z2eWQdSP/n6lZ2FuNyOnnkFZc
         zv8b43Mc5BLkPZh3XrNckjdTL8/yUfbcDfjDnpkyzaLjV+Ob8kRABD/HPEKev3vkKn6r
         MIM719VIvdljpkHbP0ihXktbKFcGsOT4bGAJ6oJwBZNJxlSZBaNbXf1Xc8+u7shBCp9T
         kSJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853817; x=1798458617;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xdV2CwSCUyMLLBBgkmYgmzek/dbj71ltnqdaE1yLaV4=;
        b=ugPs1j/adDtJ/MdnInWvtPhASChs4Q8AGb/2uH7MVB8RrKHac73XLyNL4lNumVAyyK
         xriYZ9qLf3bX0y9H8BYcBzaE9UzxiRt9j+dyr97y1p5NrehP9RKT2tqvVhcnaS55cpF9
         Nf+dmsWl9zvBhPgVqpNI0tQ7iyai3ebFleyWOKd0KHDZahHTo+G3PpzP4Z6m2Apr9Veg
         5DbBD/tTeKW4+o1aRjVsf8HQV5a6YlCB/zC4N6h4Nc7UL+btptwvzTKfesA1Xj/14M+o
         QQUEANUBZ5IcLt6Y3yju6UIXBFt0WQ6egE1yErPH2WFKXtFFBw+epo19sxdhRJeRIL/P
         DJEg==
X-Gm-Message-State: AB4q+uE5MeQ0EKdL6H8LGmoYTcpAs4l0fZTqMcp3L7/gUnchPuq/ggpW
	jkY8qEEPZ2L9RjdMNZZPlDzdmi7ooMdQyL3WfUUMJ4JnQKHJwDt3Nw5rtrMsEZosYggBQZjogRq
	j7ly+Qd7z55s9FxW4OgVCkuOUn3NRxiAA36k+
X-Gm-Gg: AZFdTZcpnhfWQzrsfh9wT/Cg4Dzn4x7qsmpdTgb5vLtDlxRqW+6nCNlI0QniDJk/aQr
	nYUhv4LHTmUxtM1f5k0u8VHWubJxzlTNvvSmqmTRUtLRLTGi8lasO83UT7D78zDB8rS5R5De+nk
	CexBvnMCyTDq4DdpvOhKV9FoKQMjrRtByLF23C6OY8jh+NoOkz6fuTQz7fwRcxc8hjmvoAjxX2X
	yRv+RcxRJvaPWB6uW6aeDnOKYaf+uIo/X63lGCeJViuDem+lzgagqixzATMiSD8ekA3ETbuuC5t
	yzGNH1YkQc3cr4WcD9frSuDTsOKogne4E01NhjTRCVwtAZCDcgU5OwpS6y0gm4szoTZU941D2Ev
	jwoKRTfHz7oqW9E7+T1PQ+HVLKgtlJ6EavunGWSkx2fM80SFCNixEy9p3NR3diKuzjHZ+h0fxCA
	o/uAmDzqINVXXdcQ==
X-Received: by 2002:a05:6808:15a2:b0:587:a8d9:c7d2 with SMTP id
 5614622812f47-587a8d9cc23mr2441840b6e.13.1797853817345; Mon, 21 Dec 2026
 03:50:17 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218140217.1182904-1-moha.bekh.pro@gmail.com> <ayjC2KJZ7yMZ7MfQ@infradead.org>
In-Reply-To: <ayjC2KJZ7yMZ7MfQ@infradead.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Mon, 21 Dec 2026 12:50:06 +0100
X-Gm-Features: Aa3M54o0VYz0z5_h9g12R9yeTDqjakV6ARObgaMiq0nyYZ3KQuvZJigPRK4ikew
Message-ID: <CA+TGQ+qow8q3Lv68pRrvapieyKXk4wgg7C_Oeq_qnfrtAkAAdw@mail.gmail.com>
Subject: Re: [PATCH] xfs_db: fix rdump of remote xattr values
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-xfs@vger.kernel.org, Andrey Albershteyn <aalbersh@kernel.org>, 
	"Darrick J . Wong" <djwong@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026, Christoph Hellwig wrote:
> Can you wire this up for xfstests, please?

Sure.  xfs/633 already rdumps ATTR.FMT_EXTENTS_REMOTE3K, but it only
compares stat output and file data md5sums, never xattrs, which is why
this went unnoticed.  I'll extend it (or add a new test) to compare
xattr names and values before and after rdump, and send it to fstests.

> I'm a bit worried as we might be called with a locked buffer here, which
> will deadlock if use_xfs_buf_lock is set.

I looked into this.  The callback does run with the attr leaf buffer
held by xattr_walk(), and libxfs_attr_get() reads that same leaf again.
But rdump passes the empty transaction from libxfs_trans_alloc_empty(),
and the leaf buffer is joined to it, so the second read is satisfied by
xfs_trans_buf_item_match() and only bumps bli_recur; b_lock is not
touched.  With tp =3D=3D NULL, __cache_lookup() notices that the same threa=
d
already holds the lock and takes the recursive path (warning + b_recur)
instead of blocking.

To check, I forced LIBXFS_USEBUFLOCK in xfs_db: with the patch, rdump
completes with correct values and no new warnings.  With xattr_walk()
hacked to pass tp =3D=3D NULL, it also completes and prints two "recursive
buffer locking" warnings for the leaf block, but does not hang.

So it doesn't deadlock today, but it does depend on that recursion, so
I agree a comment is warranted.  For v2 I'd add something like:

/*
* xattr_walk() holds the attr leaf buffer while calling us, and
* libxfs_attr_get() reads it again.  That is fine as long as the
* walk runs in a transaction (rdump uses an empty one), which turns
* the second read into a recursive buffer reference.
*/

Alternatively xattr_walk() could hand the remote value location to the
callback, so rdump could call libxfs_attr_rmtval_get() directly without
a second lookup, but that touches the repair/pptr.c callers too.  Happy
to do either; Darrick, any preference?


Le lun. 21 d=C3=A9c. 2026 =C3=A0 07:10, Christoph Hellwig <hch@infradead.or=
g> a =C3=A9crit :
>
> On Fri, Dec 18, 2026 at 03:02:17PM +0100, moha-bekh wrote:
> > Tested on xfsprogs master e02d0a8efd81 and for-next 29ec67f10fc0 with
> > 4k and 1k block sizes: before the patch, remote xattr values (5000 and
> > 65536 bytes) come back as NUL bytes; after it, the restored values are
> > byte-identical to the source. Leaf (local) values are unchanged.
> >
> > Reproducer (no mount, no root; a filesystem that accepts 64k user
> > xattrs, e.g. tmpfs on Linux >=3D 6.6):
>
> Can you wire this up for xfstests, please?
>
> > @@ -384,7 +382,12 @@ rdump_xattr(
> >                       .valuelen       =3D valuelen,
> >               };
> >
> > -             ret =3D -libxfs_attr_rmtval_get(&args);
> > +             /*
> > +              * The xattr walk does not give us the location of the re=
mote
> > +              * value blocks, so look the attr up by name to fill out
> > +              * rmtblkno/rmtblkcnt/rmtvaluelen before reading the valu=
e.
> > +              */
> > +             ret =3D -libxfs_attr_get(&args);
> >               if (ret) {
> >                       dbprintf(_("%s: reading xattr \"%s\" value %s\n")=
,
> >                                       cx->pbuf->path, cx->name,
>
> I'm a bit worried as we might be called with a locked buffer here, which
> will deadlock if use_xfs_buf_lock is set.  Currently only repair does
> this, but this leaves a bit of a landmine.
>
> I'm not entirely sure how to fix this properly, so maybe just leaving a
> comment in might be enough.  Any other opinions from the xfsprogs
> regulars?
>
