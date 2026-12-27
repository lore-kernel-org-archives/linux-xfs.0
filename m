Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798378720;
	b=KBM3bUOzF0d3cDwjMtZxl+CcRUMWl4PcDs1KTqabqOLaiByR/rHuGUXLNNBHhpSFfQgw
	 ytHN6gyIgNiTAUGkFYdA66PuPw66WOMzsl4HfG9oHM60nH/Kzjn+rAd+oyww7UlO/vFMh
	 xpKOK6+GlzONarSyutT2tIY9z4yCz/HZal0bHJh5XJKfnNOyR4jHQZ0dOL9TE2FDTLvAy
	 wG3BRVSkiGansy8UUwtQDhiZpIR1ITo+j3fJuqsrezTiTtscvC2xu+7sVEwhdnR5Gymv6
	 Ex3mlDtslk0fmHq0fN+Y/Lwn4LNMzZrndr7COw80KaV9IiCKXNEeCooedGItybQuZuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KGO9YXF2+jQWcw6UE22kq3NoHkDRBFNce6dIS+MTkqY=;
	b=lJERu0AqcIU642NPdd0u53X1D+d5MJYQtqRCbfxhWyg4/WWyRK3t2KMp/mxoaa2lvG/k
	 lmYQ3+hgYs0gh7JuKPv4Gt0aFv3i11Kl6pB2nI8ePbi0Albs5q+CPAdsQEu17rz5/dMS2
	 ZKtATB4t+YH1lULvrBCtax96y0HnTte6NeO0UmKBMw+Jq6TznrjUz2LIGZ9V4loMMeFHu
	 UV2E+bsMFBDjkI8ii0y1DZ/Z/VgdpyVpMfS0CmaO7dJrFRo5keN9/Q/M0GrL+rD7BXIOX
	 /nHXor+Gdj3Oi2bweh3ISm/IrfGSDojuM62ffDwooRFaxKI1IjF66U2ep4RnCOzEDtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jatLL1O7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6350E606A31F
	for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 13:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6350E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jatLL1O7
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-682570df1feso431064d50.1
        for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 05:38:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798378719; cv=none;
        d=google.com; s=arc-20260327;
        b=B3fWm/sC4TtU9D/9yXBGZT72p0KbWogycXuv8hHoHkVcq2h66KCtHCqXO9xciNTrSZ
         +7FKkHYJ+bdn4vN2oNjEZf4e/SuvE/d0/9UmRFK7tERqS/zI1UQ61KFn2T6cVxIQD90J
         zBJCOLhkZItPBvn9N6c+qBzSzq0y2CVj//KZU+5lkapJgTFwIOkrh8wymvH1OCxE7dqd
         u70QCMth8m3Ds6nkb0NjElsgDG777mJVfHsPd15V0PR3qG9aMWvWTPEAlbvfJFWHX7sN
         NSk07QGcKRkk9vCwptuVW1P9v8ahgEioImwPhZEcCaF8Z84P9RZxCaZShCY9SsTJw7To
         bDfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KGO9YXF2+jQWcw6UE22kq3NoHkDRBFNce6dIS+MTkqY=;
        fh=FVtc7ieBnsL3rq1QT8koNHpshkOM1BN4PDS1O9mz1Bs=;
        b=rmPPcernqmSlB5dNGgnWi/1PiqgtRiaMfrebuJOcG4pPtmf60vlNKcDTQvCu3o9ELN
         hnDEUR7XPhA+lA02XxZlS6gQkRxf4iICdrxlen56LagojzHKlw8aKvNKc5PRghHTQKF4
         dKRtWX/yi/cDN/eidqjuoRZ/Y+iWziuHp29zke7F/OgXmotpRuv5UnNW3S4PzrdmiANC
         6NsGNn6VdWFcPfdX4lOuOvHVXtUfqUDSC1qEmMUBx8Zw2nzQpkvwJLqkl2Hg0NKGAtwW
         fOKgAu+CdxNB3OD9Js0ldBRKbr98VDJfGsAeD5MSBoFFPm6uYQPTW5BtkbCSkoqd9d84
         ZH/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798378719; x=1798983519; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KGO9YXF2+jQWcw6UE22kq3NoHkDRBFNce6dIS+MTkqY=;
        b=jatLL1O7F3xXkiCNGgZwHT6J2C3yPpZfbWQjVRb/m6RlIjcggKP/Ar8MfY8xmrl9T7
         zswq/AsUgU143/SQIogFjR1jLeVytY/Q1Y5/IqmlRRsEroq7e4ENZlIYIjMj7gOQ9C9b
         qDC6qoPmETzo6i93GtzlzDRMMFBu8uoTugYktEm0RfkZfvUsF1IU0hSzWAx4a5OTJOgn
         g2KbwYuBolUYPQAHbNfclHCYAbgGr84ZSZJIDGHxdFXNq1R2DjsI/8SsHPADjPAtnUd8
         IFaUkwH97kE7w3kQhTQ6nYqgTsVDUc2zoZYIZcj0eFMfCbiyB+6J6xDnI+d3b4EO7q8w
         zq6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798378719; x=1798983519;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KGO9YXF2+jQWcw6UE22kq3NoHkDRBFNce6dIS+MTkqY=;
        b=kHgDzIYwkTDKnJ0WPYMEGZPDqqSXyB8EZ7zQWNNo4R8tD98YA9uNOv/j1ULXO9+A7m
         1Aede6A02irKyzx2PBKMdVdadi/zFAmaASDBio3djsMSr9D7d4gRtVxCzJ4GawBbuNd1
         7wHsKxQdaj+M7wWgVzApBWNn0Inrg8eihavTeKiU1Du9vz98wgvyaNME3ESWx62FH3Oq
         xX5mIkJ5i02Qe3vtEqmWyT/FMWMhkiKNJCtrBIeHwbDuBPAQ1X257L4PVquyNF/XXRZf
         sha0RMtDCUyW9rbByfpOjUjBifGevzaoqARECpwtIKDF3JnlrhWKi1n0HK5U4xfTiTd/
         h7/w==
X-Forwarded-Encrypted: i=1; AL+hErEGte3QU2kA0e/uIHlr17zSKhP71ORpiV255oJpL/UCbHHLJgarD90HZacigLlr2d/9PvT41Hznbzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDKoeLGNlGiFkD7VHKitEv9RNYUe8hqC1VfDQin1M+mI8oauiz
	AU0kbWqrD79iS/gm8Y+m4R1vGPOWUHSH6iHzUATgA0KI76RJr6fpaTbNDQuXE+2OemF37G1BDxU
	K8Ro0I6ekO1MsOrp65MYZd9SnkKZSqms=
X-Gm-Gg: AZFdTZeVsLxTqhmjTw1voticEhLXuV+ruTjUGhAgXvNjvBWLPGVSiFDJ9czowPWaSeP
	6ZlBsHTSzkkMPVAsx/hXAwVlgQkKXPt3QgYdumUwxJi3JymzP6dZ2bwnUoEAhk5Xd8/k5Go6sRG
	nwmN2UCmo/1uVkAKzfG318lYQxxtbje8evbBJDCvJdhKOjMR+k6D+TL4Byxz50YGVQ2D/mm1p2o
	EpFnaX1ZLb8IXshLItskAOXTlDVZRIJQD/pFHOwyU2Q64ljLHKYRwXL+ETNmNc/DHhQgOzL4wzf
	ssvrMTEJmc8HLnKNKA3ZPLb/+EF7UVVQEMNapQDHSwXjLjqM3rxKbifBLSM3ypPJEiRJVGE/8dK
	T9xtEJuVSwwhfYLXmNVMpbsoMFJlUDZQpP6PdTC5URGPrlhs2ry8ksllolR5YWw3+Hhz14vLmH8
	KuP5eih8TK+R/9oU8QF8SeEBpfMDSxmY5ljiPVaNgAbwX/JUOIngzzPJ1uzf7HlEwAa07EP0G/L
	I95sajIKAvcf7qiuMe0X83fNFRxyEKW+xI=
X-Received: by 2002:a05:690e:130e:b0:682:9b3:e741 with SMTP id
 956f58d0204a3-6820eb724cemr6275003d50.64.1798378719395; Sun, 27 Dec 2026
 05:38:39 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Valerio Ruggeri <valerio.ruggeri@gmail.com>
Date: Sun, 27 Dec 2026 14:38:03 +0100
X-Gm-Features: Aa3M54pPaUqreDeCqiWu6IqDsVHSp8Sthe4EsLnPcDNj6AIihOoQWzmfjH8zcz8
Message-ID: <CAEhxtxZRke8OZdQg6_6arv+qPaMTWXFiPmJkRPTUJ+MLbXMuTw@mail.gmail.com>
Subject: [6.1.y, 6.6.y regression] xfs: file system shutdown in
 xfs_iomap_write_direct, please backport 21255afdd729
To: leah.rumancik@gmail.com, djwong@kernel.org, chandanbabu@kernel.org
Cc: stable@vger.kernel.org, linux-xfs@vger.kernel.org, hch@lst.de, 
	cem@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

(I am sending this again as plain text. The lists refused my first copy
because it had an HTML part. Nothing else changed.)

6.1.y since 6.1.138 and 6.6.y since 6.6.58 have a regression: a direct
write can shut down an XFS file system that is healthy. What was not
synced is lost. xfs_repair finds nothing wrong afterwards.

  XFS (vda): Internal error xfs_trans_cancel at line 1096 of file
    fs/xfs/xfs_trans.c.  Caller xfs_iomap_write_direct+0xe1/0x1b0
  XFS (vda): Corruption of in-memory data (0x8) detected at
    xfs_trans_cancel+0xde/0xf0 (fs/xfs/xfs_trans.c:1097).  Shutting
    down filesystem.

It came with the backport of 6773da870ab8 ("xfs: fix error returns from
xfs_bmapi_write"): ddbfb6adb059 in 6.1.y, f43bd357fde0 in 6.6.y. Since
then xfs_bmapi_write() can return -ENOSR, xfs_iomap_write_direct() does
not expect it, and cancels a dirty transaction.

Mainline is safe because of 21255afdd729, which is in neither branch.
These three commits, in this order, apply to both:

  9d06960341ec ("xfs: don't open code XFS_FILBLKS_MIN in xfs_bmapi_write")
  2a9b99d45be0 ("xfs: pass the actual offset and len to allocate to
                 xfs_bmapi_allocate")
  21255afdd729 ("xfs: do not allocate the entire delalloc extent in
                 xfs_bmapi_write")

What I ran, on vanilla kernels in a VM:

  6.1.137                              ENOSPC, the file system stays up
  6.1.137 + ddbfb6adb059               shutdown
  6.1.196                              shutdown
  6.1.196 + the three commits          ok
  6.6.166                              shutdown
  6.6.166 + the three commits          ok
  6.12.123                             ok
  6.12.123 with 21255afdd729 reverted  shutdown

6.1.196 with the three commits, 7e51399bf330, XFS_DEBUG and
XFS_ASSERT_FATAL ran 500 random programs with no assertion.

d69bee6a35d3 ("xfs: fix xfs_bmap_add_extent_delay_real for partial
conversions"), of the same series, is already in both branches.

Please take 7e51399bf330 ("iomap: cap DIO reads at the last block of the
file") together with the three. Without it, they make a false -EIO of
direct reads easier to hit. I asked stable@ for it in a separate message.

I send the reproducer to the maintainers only.

This was found and tested with the help of an AI assistant (Claude Code).

Thanks,
Valerio Ruggeri
