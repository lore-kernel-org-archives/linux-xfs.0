Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404930;
	b=Lyfu1K91otnvN9a+7bCORNHavXVeBA3egutHp7jsj8WKQecxwbNPvkiRLyBcKn1RiGY5
	 T9ymlfWSzCycKxE60hThbtdPHZ7lScmr969GxtcZYTXnwMIY2HTEa1C+1695kRnY+c3p/
	 5nEG0DBvV01a0yLI4Q/ya9ODtNts1aG6+N4DZRCaH1hDIrr27+O2KRaUgphmwg+57Ferj
	 w3yIz3CNlOHyCwSciyrFn5YoVnfCynHQROzPBOMndCklEeS/8ivLo99IM+HaWX2Spq0NJ
	 hYt3eG9X3F0xWA8mN/UBDI6MMNWM0e0BviVYKnoMZpTB4VKS8wrx46SOXqcy+n6EVlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404930;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y2Vm+eR4R9kV6nUPC3t29oxGKcTMYOJoX38V0XeFiE4=;
	b=Vd1ilBrIRo4iAQxIaUL6C5ojpRYomNl03CYMWmbCj5ZPd7bsuq4Lkd9mORkSiTq8ZnWx
	 +PBoL+Rhb6eNVc/21NiJYp7QbVv/DoDzzp2FxgYtuTt8Nqh+xywWHK6rXt8564Q9UxGBF
	 FKsakfFj8Rt3Kvd2rtAi2E5VRK5F7WYDmGVJrkbAA7KqdCHFTlFuyR2AaJ/u37Y+2dWaY
	 oYXzlVA9Lo41Kn7fTlm1i7YLGyVF4qt3Zxi3LEGNqUoUDxsL8Tz1w9KXbwbxGII1vOxXD
	 H247OEJItIzRVnqYMzCxe8jxxcSIMdCgLl+OuiZ5q8qNDRb/0mdglEd6zQTCEnT479w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gHL3lMWn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cr98is2n;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AF1606A31F
	for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 20:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AF1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gHL3lMWn;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cr98is2n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798404928;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=y2Vm+eR4R9kV6nUPC3t29oxGKcTMYOJoX38V0XeFiE4=;
	b=gHL3lMWn8WtaWMEpXErwZoj8xgJl0HIBshShSRYS52Q+ClaZbsNTUc44vt3Z15m5smUhxa
	X/pk0GcNWiH46RhqhuyKoUGEnnKOBBU7UQaMeIbcreqXBU6flIpxFVdqdnzxAvmuqg9nPy
	cfrqIw9e301wr8DAW80tfDcYTMYCIVA=
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com
 [209.85.160.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-685-oVn9uqUtNGy-zMyeuJsbuA-1; Sun, 27 Dec 2026 20:55:26 +0000
X-MC-Unique: oVn9uqUtNGy-zMyeuJsbuA-1
X-Mimecast-MFC-AGG-ID: oVn9uqUtNGy-zMyeuJsbuA_1798404926
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4a72bcd6599so4044925fac.0
        for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 12:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798404926; x=1799009726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y2Vm+eR4R9kV6nUPC3t29oxGKcTMYOJoX38V0XeFiE4=;
        b=cr98is2nhU1wtR2mdoAwnzzkZF7U4SL9vE8h+L/8F6m4OBMnlfcE2x/Vq28h4mu7SF
         F/4LvNtYgi8poDEGGzhmzwYgwh+ELW6QmW+dt0dwOetQEn1t9LLjeaXtRge++OIvKFaH
         DJWCsR058PdrhTW0ArTkX+US1YivycM9o2lvYUN+EgZlF5U+UyXKFiJPeXzwXpsK4W48
         p+zA9zBymxUYeHoBLZyveL5552BRIFIQiFjroE0659X194nac6GEg/NsEieENg020AcV
         tMBaGtoHFkoY7Qr4OtsujDvjfW2mu9E9Zu+7BQq1In8NfxSpbDexArmt24qnHeuJ1cPP
         YMKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404926; x=1799009726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y2Vm+eR4R9kV6nUPC3t29oxGKcTMYOJoX38V0XeFiE4=;
        b=GGLctCgEdunKgKebKeGePw8vHpaKPCe3s7X1LYW5NQZapEMk5iUsFaYDXyvT86xbwG
         bH+iAX1QFawQt6xFUdAd7juxJHai75fN5qJ/V5Cn+lg5N7/7jS/S4rwICeVT7RrT353i
         p21cJ2LSA40ocJu6+5/7/F0p1x4URZfyT32nl6VgXfMl+cjiL2dyDsNZA4q4EeKTAv1I
         HscO/lvlXzd8RK4+bIP95xjtyFMoEdyKJnSTsIPVVcI9fGYKGk8IPfz2mPl1XhiWkwty
         uO4jqbEffut5n2SAbLXn9SWjUKi4gaJ6DHziS1IIzePtoH85tFrZG2T9zzuVBpjobYcJ
         9nXg==
X-Gm-Message-State: AB4q+uEicM2hMtwjVBbPi9Go15D4QypL/H4UMH41cJgsYGwvxeSPuuY8
	fDbutK/+ed+uM7nXbpHWMR0rivQQhp6xFHIRKLJozh04HudXGlH6HoR4jabZxsN6PRtGCTUnBP8
	6xvA+W8j7oooHIU1tGl8ODzpBtxAjy4raXdXsS2YxZ8J/1uiIaenHlN2hFy0pNky3NcKygKq/Vf
	9XHzoV6v6MTo5eqHlKSprp5G0Rw9euvR1+DYSoMPUt+3fKGe8=
X-Gm-Gg: AZFdTZdiGjzigskBCMeeM0js1J375svJODrbgh8AmrjCOH2HpdrxnYKw0PBQxYbBvPL
	t+Akx+LS0sMiJMjRWfs50R60AKx7EW18gCu6zv7jdEBzLAVTzV1JiAqRnWUIv+Vw0HXpcVHUk+4
	eAHZHOyVbp/N5vnUnDZKcpD26ozqcFsMe1QDacYu0MoL8oGrpm1xfxRTqvlQ3Xie7Xne/6doct1
	1PWk0f4fDWVwHzSyNflnYgm+m8mxcXJYHnPjfX4FEpg0pD9DYr7tuI9OEyDKCwkFVvwdsfBdnQB
	E9gM7SefoGy3EA27i95eo7BYpGoxAaHYdmvvqGJnS9RQd/z9Hi9XfElFuMtYaYkweB0sGanxkj4
	3ccThG3GsTP+4pH53q9lexfNbK4+zI5LBlajWAugbx0IeMqOd+G+QojauKRYKadw9pQYCtFEF9b
	Q8KMNPcwm34w/PvuesyYTP5IN2
X-Received: by 2002:a05:6871:8786:b0:4ad:6026:d5fa with SMTP id 586e51a60fabf-51a77c09002mr15390447fac.38.1798404925963;
        Sun, 27 Dec 2026 12:55:25 -0800 (PST)
X-Received: by 2002:a05:6871:8786:b0:4ad:6026:d5fa with SMTP id 586e51a60fabf-51a77c09002mr15390430fac.38.1798404925127;
        Sun, 27 Dec 2026 12:55:25 -0800 (PST)
Received: from big24.tailafb26a.ts.net (75-168-236-4.mpls.qwest.net. [75.168.236.4])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b31a3c9acsm13487767fac.3.2026.12.27.12.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:55:24 -0800 (PST)
From: Eric Sandeen <sandeen@redhat.com>
To: linux-xfs@vger.kernel.org
Cc: cem@kernel.org,
	hch@lst.de,
	dgc@kernel.org
Subject: [PATCH 0/2] xfs: stale-but-valid metadata blocks with high LSN
Date: Sun, 27 Dec 2026 14:48:10 -0600
Message-ID: <20261227205522.1136213-1-sandeen@redhat.com>
X-Mailer: git-send-email 2.56.1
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

Last week or so I debugged a log replay failure that as far as we can tell,
is due to an unfortunate and unforeseen corner case with LSN validation
and "golden image" style system provisioning.

It originally looked exactly like a block device which had lost writes
on a power fail, with log replay failing due to higher LSN cycle numbers
found on disk than in the log. [1]

Scenario: A 2G minimal "golden image" with UUID XX-YY. Its LSN cycle
number after creation is, say, 2.

We transfer that image to the target disk:

|<-- golden image -->|<-- rest of the disk -->|
   ^      ^      ^ 
   L      L      L
   S      S      S
   N      N      N
   2      2      2

then we grow the image out to the full disk size:

|<----------- expanded golden image --------->|
   ^      ^      ^ 
   L      L      L
   S      S      S
   N      N      N
   2      2      2

Now, run that system for a while, and cycle the log a few times; the LSN
cycle number is now, say, 8. Metadata blocks with UUID XX-YY and LSN 8
have been created across the entire disk. 

|<----------- expanded golden image --------->|
   ^      ^      ^           ^      ^      ^
   L      L      L           L      L      L
   S      S      S           S      S      S
   N      N      N           N      N      N
   8      8      8           8      8      8

Now reprovision with the same golden image, with its same UUID XX-YY
and LSN cycle 2 (provisioning modifies the user-visible UUID, but the
metadata-validation UUID cannot be changed.)

|<-- golden image -->|<-- rest of the disk -->|
   ^      ^      ^           ^      ^      ^
   L      L      L           L      L      L
   S      S      S           S      S      S
   N      N      N           N      N      N
   2      2      2           8      8      8

And grow it again:

|<----------- expanded golden image --------->|
   ^      ^      ^           ^      ^      ^
   L      L      L           L      L      L
   S      S      S           S      S      S
   N      N      N           N      N      N
   2      2      2           8      8      8

Now we have a problem. If we crash before we get to LSN cycle 8,
and log replay wants to overwrite one of the existing UUID XX-YY /
LSN 8 blocks, xlog_valid_lsn() will fail, causing log replay to fail,
because the LSN is ahead of what is expected.

This is only a problem because the UUID matches (and the stale block
has a valid magic in it). Other UUIDs or garbage blocks would have been
ignored. But when replay finds a block with a matching UUID, a valid
header and valid CRC, it assumes the block is from /this/ filesystem and
validates the LSN, with no way to know that this otherwise valid block is
actually stale data from a prior version of this FS, with the same UUID,
which had aged further.

I really don't see a way to defend against this in practice. This series
does two things to improve the situation a bit:

1) Move the LSN check out from under the CRC check so at least it's
   properly reported, and
2) Discard the block device when we grow into it; this will at least
   save us on "discard zeros data" block devices.

I expect 2) might be contentious. ;) I'm open to any other ideas to
resolve this; it took a few days to figure out what was going on, and it
initially looked very much like a broken block device which had lost writes,
until we came up with the above theory and tested it.

-Eric

[1] example failure:

XFS (nvme0n1p4): Starting recovery (logdev: internal)
XFS (nvme0n1p4): Corruption warning: Metadata has LSN (8:63765) ahead of
current LSN (7:123511). Please unmount and run xfs_repair (>= v4.3) to
resolve.
XFS (nvme0n1p4): Metadata CRC error detected at
xfs_rmapbt_read_verify+0x28/0x108 [xfs], xfs_rmapbt block 0x14a5858
XFS (nvme0n1p4): log mount/recovery failed: error -74
mount: /sysroot: cannot mount; probably corrupted filesystem on
/dev/nvme0n1p4.

