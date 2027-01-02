Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867703;
	b=pJg6ZYk5sEblwoSU0jzGQeW0c0doPQC7mZOhTmWnfzQNVrqNAlkdNysb9pDsSiXvtf75
	 ex0hPYqpMOK7dufagzXT8AgBmODCJ8qaCXyuGZzrZFltmsWclshqmDxmPaAnyNNYqA4l+
	 hJ99bBCirOsgAgiwrV/ADG/nZsXw+ACs4SiI34Fzwwry9COWe6giZB1vXZfIUkXn42myo
	 qkKOBDDXJ4bX682jygVkGJUcFbl5eDK4znYdR0o1v3yDAuv2cJA4aqbsZMlH46p81jUN2
	 Xl36rDUXnwFAzIen87W+g0+DvrPfern3q5MZrfQbREQO0BlCAQ54/5LKbiiqPC0VXNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c3nZUf2OxAFuqZlbkgeqM9S3ZaDmLdWkmNVGZJ8++uo=;
	b=LYqEgeU0rMZXyHBBkVKBQAJ8/Rlok0hNWXR9jUP3UyPoF76n4I0n9/3oUVPkfoZVhuUD
	 1ElpgwKgwZUqd7mfabZUICRXwa8OGziwMBxqzxkXZjKIPLx5X+Aid7FKp9aGv1XzgMBvK
	 uDYiQhbFvpkbuEg3vdOb1i6hFHGC+bhsXpBOFBndBoGrUiV2EW8aaMge0SMSaGx9Ipdb9
	 4ygXa/J+Gmj5lNrps7p8ZtHiQl2D41NmiRZyvwdn5twQEYDkHYxJx7dZnV/N7lA9p5iy3
	 NRijUvzPmS2bFie0q9zpKypfwuPFR5jwp2OL3IRsIy95CbERztiFsnDUN/U/kEYeqvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVcStaab;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47009606A683
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 05:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47009606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVcStaab
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5608e3fb9f5so114496491cf.1
        for <linux-xfs@vger.kernel.org>; Fri, 01 Jan 2027 21:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798867702; x=1799472502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3nZUf2OxAFuqZlbkgeqM9S3ZaDmLdWkmNVGZJ8++uo=;
        b=FVcStaabrEWwKC5v0mTH3ra9iawoEmWyIyGpO5cVKyQ//ZdPB1PWmJwVt/UWLB6M0O
         KGD2o7p4jicgAMHThzNx5bLHCXoo7xCNNjatDv2zzOi4aMr6mKneWMlHab3iIxVJYA7v
         mMxPDIYyVEv6BoJDQ+5gDb8EMUMdBpoyeGVjSMRJwQqf+r7g6Xyn2X2CCB4oHfptSUEb
         ogVDLbx8yLux3J1jc51ibUn3QcoP+Zs+mBlKUPSoYUh29eRo/RMSFVYEV0Yr3mSskPxr
         Ap2X2KBRMJ92SKl45MBfvARXyser8cnq6MGutoPGUIF5AwSTKx6lOZHiKQ6wwSXyY/iY
         z0rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867702; x=1799472502;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3nZUf2OxAFuqZlbkgeqM9S3ZaDmLdWkmNVGZJ8++uo=;
        b=T8oZXmVXwbifH2jh0Xg6PgeoDsJ+556huaFwhS5i0hU5Z1Vq0ZCeVbgJ7EQF3Lp5Ei
         eHa9CRacYOWfUfcnTFcdmSQKAUj9xccpvhpjJfnYZMoFRuz1nDdAwcCgonlLL4eC6SDU
         xlMTGJMGk59VbTocd8djo2xexfHHDKC2I8k9doK5F5tCMRm8JNpyEIi8YoTzB5HQCt4A
         rNPobiD8lrP5TIV/DVAvrPibSOPZx6Xc3XlZTwKUSgvzCFBlpm3yH21B3sWl2W8Gu813
         RgeG9zOwV7MBOy63nrlt6lAVDhBMe9b25/Mw7cPExfIrEC2OmIJBFlnZc8f3IRXvQ2Rm
         QiGQ==
X-Gm-Message-State: AB4q+uF/q+Lq814sboHYBFIQGRJA8RX+/eJxQTtzI6s6iWa9WP7EKMxe
	R1rmYPc4uv4q7fhwTgGTysFW0W6rnOIlrE2VyY/L+/S7ReIqacPB0SmBIUYZR6E6tZo=
X-Gm-Gg: AZFdTZcunDOpjmm1LExCBij08bZFEvks1A7vyC05ge2Z360Uz0Igs+mHP2/YNGrSKMa
	oTpz8KO2VQAOXM+fvctEkZiv/prXX+r0sV8R8nxv8d/lnRnSqNDA2wywjX375gIgj6L0ymplbgA
	Vi1nrGII34YF5iCIpg5D7fabKlUt2WqsV3j4qCUot63gS1vnTWpTNKrwnJMyx9qn7C1Zy18EP1T
	vQvBiC+D6H/NvTTqyv//UkGie/NrjJy+CuLqGItHTyWgKvswOYZbkEHCcb8H6zvtW2QAIuy2ANw
	U9CujOT77AuRKjhGEx9gQH1pR4eH9Wjl4TTokEN/uaOo0dTmv3+bpmUU87CHN/Zwj7ZPniUsNyk
	1ITH93ysyj4Ek6hn0vIW6j28wZHhk3oPWgbh0VaZZWIB7TeWupeBfWFEPPId6wnFtGIhdWRij7g
	whQ2vHGqDphER5T66WUYbd/RL0smErt7E0jGxZWsH9OSwOCqaj5UBJdvWlzkRjrB6jTecguhXyp
	s0Ctj9kwcBZ9bd2P682eThSj+H3pAvDQwtI4RNgSZBA3Grf9njQ2lFXKQrmsiYDuTP/vU4qaNiM
	lNzr9SjSGoZPuFpGFsfp9t7CaLSakadEkiMsBLiYBZACtZdSj2NiRc6MGJyQ0LSX9EFI1hBF9Hr
	Wr5CsISDgREAfvmKMtp1amxSHcxy7yNxAKcmen6ohpnSj9PvNWhZ2Ld7osljb+gWSoxt0yVBQFc
	RPYfYPfIO+UQ==
X-Received: by 2002:a05:622a:a882:b0:560:7560:e0e7 with SMTP id d75a77b69052e-5608f48817amr599814381cf.63.1798867702128;
        Fri, 01 Jan 2027 21:28:22 -0800 (PST)
Received: from desktop.myastound.com (216-164-35-7.s7685.c3-0.snb-ubr1.chi-snb.il.cable.rcncustomer.com. [216.164.35.7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56092fcebf6sm251424851cf.11.2027.01.01.21.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:28:21 -0800 (PST)
From: Eddie Susalla <ejsusalla@gmail.com>
To: cem@kernel.org,
	brauner@kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 0/3] xfs: protect direct-I/O mappings during CoW
Date: Sat,  2 Jan 2027 00:27:36 -0500
Message-ID: <20270102052739.343755-1-ejsusalla@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Carlos and Christian,

XFS CoW completion can retire an extent while older direct I/O still
uses its physical mapping. If those blocks are freed and reused, the I/O
can read or overwrite data belonging to another file. IOLOCK_SHARED does
not prevent that remap. This series keeps the mapping valid from before
lookup until submission and all data bios have finished.

New iomap methods let XFS take and release a mapping reference around
that interval. Before remapping an extent or cancelling written CoW
extents, XFS excludes new mapping users and waits for existing users to
finish. The wait happens before transaction reservation or ILOCK
acquisition. The reference is released before filesystem completion
work, so a direct I/O does not wait for its own CoW completion.

Because CoW writeback waits for that reference, direct I/O must not hold
it while faulting in user pages, acquiring mmap_lock, or locking
destination folios. Iomap pins the user buffer and dirties read
destinations before taking the reference, then accesses those pages
through a bvec iterator. It also disables polling for protected
requests, so data completion does not depend on the submitter polling.

The pinned vectors are checked against the device alignment requirements
before each non-bounced bio. Bios stop at incompatible P2PDMA page
boundaries, allowing a request to continue in another bio. Hole reads
and bounced writes retain their existing buffer-alignment behavior.

Patch 1 adds a separate bioset for direct-I/O ioends. Patch 2 adds the
iomap methods and buffer handling. Patch 3 adds the XFS references and
drain, and releases write-integrity resources before metadata
completion.

This applies to direct I/O on reflink-enabled mounts, other than DAX.
Pages stay pinned for the whole request, polling is disabled, small
reads lose the simple path, and CoW completion waits for direct I/O
across the inode. These costs need consideration, particularly on fast
storage. If part of a user buffer is inaccessible, the request returns
EFAULT before transferring data. Other filesystems and XFS mounts
without reflink keep their existing paths.

This series covers direct I/O only. It does not change buffered reads.

The base is 4282ca8931bb8199f569bb2bb46752b22b6b31f4. The XFS patch uses
Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork
after copy-write"), which source history identifies as the origin of the
retirement path. The first two patches are prerequisites.

The final debug and non-debug builds completed with W=1 and no compiler
warnings. Fresh tests passed for delayed-device mapping lifetime,
ordinary and IOPOLL io_uring, normal and registered buffers, page-fault
and mmap races, invalid buffers, short I/O, and requests up to 300 MiB.
Pin-accounting checks refresh the per-CPU counters before comparing
them.

The non-debug RAM-disk tests check every vector, including malformed
later vectors. The debug DIF/DIX suite passed all nine cases, with a
clean filesystem check. generic/143, generic/362, generic/463,
generic/647, generic/708, and generic/729 passed with ordinary writes on
the non-debug build and stable writes on the debug build.

Testing used x86-64 QEMU guests. Additional review tested P2PDMA with
mixed RAM and controller-memory buffers, and device atomic writes, on
emulated NVMe. Those tests exercised REQ_NOMERGE and full-length
REQ_ATOMIC bios. Real P2PDMA or atomic-write hardware, low-memory
exhaustion, other architectures, and the full fstests suite were not
tested.

I checked current mainline, XFS for-next, linux-next, public archives,
and CVE records for an existing report or fix. I found no matching
public record as of 2027-01-02. The detailed report and reproducer will
be sent privately.

AI tools assisted with the discovery, code, and testing. Please let me
know if this is already tracked or if you need anything else to
investigate it.

Thanks,
Eddie Susalla

---
 fs/iomap/direct-io.c  | 224 ++++++++++++++++++++++++++++++++++++++++++++++++--
 fs/iomap/ioend.c      |  12 ++-
 fs/xfs/xfs_file.c     |  75 +++++++++++++++--
 fs/xfs/xfs_inode.h    |  62 ++++++++++++++
 fs/xfs/xfs_ioend.c    |   8 ++
 fs/xfs/xfs_reflink.c  |  28 ++++++-
 fs/xfs/xfs_super.c    |   2 +
 include/linux/iomap.h |  24 ++++++
 8 files changed, 423 insertions(+), 12 deletions(-)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
