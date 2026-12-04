Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375945;
	b=EjripjHE95cGGayjecQgVnLeSx9XMVTv932LG8zSHy+h2fNpnFwWTrK2pvz1j2I2+H68
	 irPPJRoPUsz8UZWKxvfoYWkamlvvIARmsi+iNO7Tk4TBMkwwCDqJAuJYK/6M7gxJtYaNW
	 IqZHo+iCpOZ0QfozMrmzh6qHg+RVHHt+Oo6hFBdbHVqOesYWP5j60ot8titYOcZ/YvDCx
	 U2hlFeu9limrCGjm4U6+9yzrvLpwDZLEddI2WHIBIENmHJtPr02v9AloHiVSFmDsrjG4Y
	 hUtFxfo5xEYgtP/L0LFL6gRb/XIwu84WMBfP7HlGYYuiy8R/yi37khiB1OebHyYMZYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
	b=S7JPas+YA7YSsBhzyqSsg7iDvIHNqP2WrwWGULTnY6OKtGQwGkrmFMbbviKDeClCoYhb
	 bvnyJ8cqXG9hmuDbobb7zsDzFmQ880aZkbmvtC+dkxfsijbx/Y9lblRVUqS0uQ1T0gQs9
	 1Xe8xMJZsS8dgREClsXccU7WmieBx1dchu/dC1PWU5qfMlhOjXJu+GHdkUPfz9hc/pD+s
	 NmZfAjbWxW8xW5eFpSFTVgoocnCMhrLDqBr4PrSSqKyr3gPxdeSuD/KhmEkJy/Ol+paVZ
	 yGK4uu1GVXd8tuSy5/gAvYwWVouqB5twpsrtqMMOC/Q/nAOzjZ2WcleWFWsYoKlYxLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1570B606A32C
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1570B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so834989a12.2
        for <linux-xfs@vger.kernel.org>; Fri, 04 Dec 2026 01:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375943; cv=none;
        d=google.com; s=arc-20260327;
        b=YOc94mc6szTRMe4D9wwD9mGAt9ElaqxCSKyaITlcREGsdDmeJUIkUtG2hscN4EX7eJ
         thxFLSPeYp2/y34Ohv1ww5SboIbzWSm7i+2Ns4wNYY8DSmmmViIBeP2Q43mUvMVLB+P+
         /azjv1mK5MdlMcCIuA/KeThgdGmgL5tT341ZX8kb+XoNRZw0QOBD2nV3JrlhWEB8ArmS
         4nKI471y5gIz7+eQ85wPB7emN+hYzTpqEA6t7RAjUVqxBJwf6f95qXjHiYfTL/wP8t7W
         om3KN543hnPSZCNkrA/B6vg6+3JVxTaRE7ZVvrMNOpun9SYCHZw9BPd861wZ8wAApTOp
         Oa4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        fh=lS/WiO00tnLcObKQ+mpUeI+1ZquoPE/vWhb/LtCbbcg=;
        b=LX6cbqJYQ34e8erxX67xR2U6/X0UdlnTwVmI7GquPHTSD1VDmpnlIdgzcJ6rI1INeI
         KMjpCVYvDc1TQ/ZaZl2YB6IGMT1QmDK2P3IGHoHt9fGvEcTxcwg3ZaOTa8Dw4BhXDulk
         4GL7JoqvNmUq1G4q8HyBjswp5ej16TTCgI02iv2+mLzvmb2uoVUFTmhLLy2Hc1rkcR4r
         FjCQS87VBQy0RSNDJAl683bQ6dXkhIdgN9iuJbs+hkW2NTeN1CZhkDBgZRHJdLtWxR8T
         Ba8CDfmU7wCEECR9tmb6BVG00u4rdrKWZ60DvVNC7+0kdM6e50jaSE8M4pPrTt8Uq0Ea
         5BTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375943; x=1796980743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=g2UGmHPrL2NV/nC1A+aTMhwmNrTeaC1UIUEXXPGppxxZgwcgPkEMUOb3aebHnpiJ6E
         Ah6aqY8xHjXCAbmgX0X7+wJEIt5GnXZp2tmE9Nr8nvEttVK9Oc9SkD7OMcQcfCwAtt9R
         9Rn8oZZNN8qthtghpg2b1RbsRCySGhYrirptjjzh8p5IOcTg7mTKCTGKaV5FL2EfQsht
         d5ymi1W1LCh6TWZSZWn5F1fPVbALCEd9vqPADrzdvs2HjrdeWencQqezcWbYa8SnJndX
         jt89JK2IUYNS6m6sopUAcZDWB27Grb/dtfxM8xznoasAW7RiFZGXQLnfFtiZ172UuvH9
         KqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375943; x=1796980743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=eFCEySiN6sjYfhh+Lxifwm0DYziNuf7xk7kD6oe6lQE6Dm4MJO4FR+vl0jeOF0+0AG
         c3eLwC3a3BQNKVDjur2GAiIxiwItPnP6a8ow/ybjOSz1IDLtJCCEx9/+gAoTdszpQ/9+
         7DQH6FYYtKD961/BFRD3GnTc0she0T20RruV+opAp0kyAwI1oILK5+6kNZ9U8q/8pVjd
         np1Re6WuFXzDh2z5Mg+vSOsYCsN4pSpFVtiuVyixNlkFW8aC9mvVj9bqK76Zs0BuDlyp
         HKuhR1Mq88K1Qyc7OFgQxESsT6HsnQE7TrRo4hQyM/HOaTmyUny4vTyFHHyxZVz7oV5f
         cyLA==
X-Forwarded-Encrypted: i=1; AL+hErGs9sVIieLT9J5EU4u3Ta3fO7VY8aKIzB14DrQjbeqxeBcXURbYJfCsuiPL9DIbsr7939uthieBzBU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Km9aJTbHOPYA4DBaPZbHfravE5gyNiIz2uX8so1imVFiCq812
	oDDm0r9ITi7c+x+Aq73Rpzd2Tau3SLW/+zrAsrSreBKDYFXV+4KDna9z5nb716MwjuNKLP3aUlp
	84nF7vCaeSkhNU9M1NJr09go94i/y8ok=
X-Gm-Gg: AZFdTZeQtBXfkhuIznesaebPmWzEHlwE2rgGG391jI+guUx43QuCYutQIwhCfmHdm7S
	uouQHX54KTfhGzCLuvd0xm/NmguQyDLqWzxv5uMIJNK4aJ95lse8jd1J0QRth6QxT3ydLc55iNx
	jHTrqbFzgNEUgZsfZxlhd8GIhfPdC2b2zc3s+vKCSIxANktM5RgFwSqrRLDuBrmaEMwqg5cNFTd
	9OQozZNADU/cj9FTFQaZ7F3J5xFzjjwQOaG3ITG5xi+cyqdzqFQdR5JlmNzfAcYJ0FGtD6MDmUL
	uX6hX5QQPt+vOv6WoMeyvG+qnMRJLEE8kd562BY51fd5tp7uj30iZgVlgMFbl6o55sBMGJWxult
	twsH4XcMbfxHUrCSEBm/skajrtDK/pDIJUB68d9RudhghFRVwyKIwlmhDOk61jTqYKPFEni2Odg
	RIenMeP5ZSl49Ok4w=
X-Received: by 2002:a05:6402:1f09:b0:6bb:2a86:1a31 with SMTP id
 4fb4d7f45d1cf-6bcc0c4d0damr812737a12.13.1796375943139; Fri, 04 Dec 2026
 01:19:03 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com> <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com> <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
In-Reply-To: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 10:18:51 +0100
X-Gm-Features: Aa3M54oG9cD7ZXaSqKq3H0vdKsrSGJldKr5NNkZxC5hXQ5N1LIsJOv_pv39dmzE
Message-ID: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
> ...
> >>
> >> We are talking past each other.
> >>
> >> I didn't mean to remove any INFORMATION that you included in your
> >> docs, I just proposed a compact format for the same exact
> >> information that was in two bloated tables inside one compat
> >> table, so I ask again: what information is missing in the table
> >> format that I proposed?
> >>
> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
> >>
> >> is a non converted old flag entry
> >>
> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >>
> >> is a readonly converted flag
> >>
> >>> >   | ``BTIME``          | MRW | -  | Birth time.
> >>
> >> a masks only flag
> >>
> >> What information does it not describe that you want another table or m=
ore
> >> columns to describe?
> >
> > Ah, I'm sorry, yeah I understand now, that makes sense.
> > Basically it's "concept" "xflag support" "flag support" and if someone
> > wants to see the actual macros they can just grep the concept string an=
d
> > find both, right?
>
> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> What do you think?
>

Awsome!

Things to improve:

1. The order (by bit order) makes no sense.
   I suggest to order similar to your seconds table:
   Start with BOTH, which are likely the most important,
   followed by XFLAGS only, followed by FLAGS only.
   Those are arguably the legacy least important and when
   a legacy flag is converted to an XFLAGS it goes up the
   list because it is obviously important.

2. MRW: Read-write only with masks.
   I know I suggested the name, but now it looks a bit like RMW...
   It would read better as RWM (Read-Write only with Masks)
   and would look better in the legend.
   I am indecisive about the desired internal order in the table for
   XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
   being the last in the BOTH group, this order also happens to
   place PROJID just below PROJINHERIT which is a nice outcome

3. Some flags are implemented by a single filesystem, e.g. most of the
   XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
   ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
   please do that consistently for all single-fs flags, so readers know
   which flags are generic and which are fs-specific.

4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
   attribute and has no place in this table.
   The "Reserved for ext3/ext4" comments in uapi fs.h are historical
   bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
   JOURNAL_DATA are real attributes, describe what they mean.
   EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Thanks,
Amir.
