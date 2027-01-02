Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798873970;
	b=qItWku9Rr2m4LFF/qm+bCpUYG3fA8L5OmU1j+/NOcFoYNFbbp+kydsXkl84Dde8Zp8HB
	 HB0U7YrEh8JaYtfSIvsQXR5iWIB+Y1oA0PkOLlRkP8wakQW8vvH6w5Y+sWMXopnrtLc5A
	 NK3Z+leUUV/igF/Q9uSp2Br6d83xVf8dzBHhBId8Qq4EuLSrbWnUign0Q8j8TudM8+anm
	 8E1BGsgRoGSWxTX2rIMI53DFZYeJq9OFTLfjJNXRjNlWyoLarkeJ/TGya+/OXqxUe9Gf5
	 CkwV2Z1W9LJYjvQN/XrPys81zbRG8gFpJrUX3VYUtTpZXS9fRH4kDLPD81rN70+iwRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vzxoUuty/o5Z6SzCNSsn82WN8iFDP+LuIioYAERpZjg=;
	b=QYqLE5WfOoCBKOimmTBRD/UpDIgRJ0AN3QecrxjE4XKCI5qNflinB7KffllSbuXeuCCn
	 CWLM6ZSydYLAKtzZgIIQgFSHVNBawGD+JKS/K0Qq1sSSGI5oR7IvGmBKNvuhvTKK7lyoI
	 piuYO6AUjR9b1AjcsJ3MjSKN1Fsa0gHg/E53LTDngd9+OTJzS5IFg0jMCLTCE7u/LtuZg
	 Xa31H/vWssImhBy4ivMB9cCiBqAbedEvegH42xFwGlOT2+E4khhRtfK+MGTWSDL3F5T7G
	 wgOFjAzIzTwgWM+3Lpipc8o9+1g261qWw1QawzOjgl12T+nx9xJVPlz73b2dDR3wBdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpHLMm2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD201606A31F
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 07:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD201606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpHLMm2y
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4d7034a99a9so5878246b6e.3
        for <linux-xfs@vger.kernel.org>; Fri, 01 Jan 2027 23:12:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798873969; cv=none;
        d=google.com; s=arc-20260327;
        b=BVprRTYOGHKUolFjdyXJsLmZpnloeGVhdJd2fN4R9D+UUA7OWyOqCv9MaXameeiiSk
         wpH1lfg+xzYirIjEAb4P9iS2MOwoe20zu9fPP9ZmDoDG9FnOHfyWdEoUS+MaangMiw1l
         5p8WNIAFe+UYEG6nAqaI2KzgKLCDeBeTjVfStxw4dQQAMb5ygxw11Kvu4K1295FfZh1/
         h3q3rN2+GZII0QUuWV6SEntxC2OfNMdIC8LWS7hXVW7mCoRROLD9JM9vLM1kA6SfrbgI
         i9bLLI6ncHpwlfTWBiLPBF48JeFN5htsSmOFV7JmnIx2r82XM36ePMyY4CP08v08zFfs
         sdCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vzxoUuty/o5Z6SzCNSsn82WN8iFDP+LuIioYAERpZjg=;
        fh=LFSdPdssnKw2L2BZPhFl7goMFEpxiKUnPfCFnHMbU3c=;
        b=kjGMs9e9/0TA6vNUs/fBCxt3qHP8oyYZzkvdgxqtvCZsGWelnFm2Jv+05tRLd2xp1/
         Uze4UIsM1KgJZvKMG+FCSPaF7bYu+/3ZaOdNoh1KsgsY1c+HYYkUM02bUaeKYR/pNCqU
         9VGZ410yIHH0eICGsP+9iRiepcjXWkMVNVzFIvgBccABcX10ZGmRG8S9Ib7iNekUzGKD
         uFXbWXPaoEcfSlJVO+njFyXInu2ng2sQ0xBYBNmuAqaS5ijVbwzJKWnhAHhSMgyJICD3
         sGc97MCxGiZ2Zg1hgM/N76ArdnsnMIhu3msZe/Fegb8zxz1QA/XNR68NIy7/6FuURI4R
         RN3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873969; x=1799478769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vzxoUuty/o5Z6SzCNSsn82WN8iFDP+LuIioYAERpZjg=;
        b=ZpHLMm2ykrjbfUHB584TW2vOaXmqwEif3H+v/pRTyXHDvkLCrfOBKBYbifGzWI6psf
         2OY8EE0s+nTS9NCJyvRdyC5Z9i6b0SoT0swszonj+NuTcuZdrpH3PuC+zBpMrIMtDpRu
         xzZfLBrho+TRi4Wy750pfuEjn4VhAV+UGDyDGSHb6859LgbYX3dA272bPXAvLfXDg2xj
         KfPo29Hm8waBgKYtJWip7zmMe102cFE7xDX6ZlbFTSATVrvR26cu40Sd0nDiZaupg6vK
         zylTHQc4ZqiF1g0l+UUyz5vda0bMEZKaqGieYKbUUB2lW+QJBED4nrO68Psws66HRKi4
         fEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873969; x=1799478769;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vzxoUuty/o5Z6SzCNSsn82WN8iFDP+LuIioYAERpZjg=;
        b=SExXJJFVSVb+tGonxbVHnZHKtQ6jhUNM4WXylJSONM/767aIEFXBccHgNk/4tG7sqj
         qKTie065yboHFqeP7F7ALQcsqWIQq2lcd4AmwNlWFRW+dmRSdC5H7WtThXOp5tLtdq8l
         SIBsB1oytW4D4kT98OkG9iQlanDWky9elNp4t6v6+uAvHJOplXChasHLaBJ6wpixy5JF
         A2KfraN74ybHB8EwnCbVgi6SxRWCWWnt2m5MaIb4+R1Iymv7c0ZjwHT2Qb5KxcKJTTY9
         Xb4eMAra5Q7AwMbXEbXY5M1shCK38k6Clv6qYOmGpd+GkHjnX3FQ1sBmp/VWZrJ9IP8P
         Vgsw==
X-Gm-Message-State: AB4q+uHpUoJv/065wh0bfwprcplk7AhTXAc0mEBK+e6zcaApwORZ9NY/
	oR2xQab35VI4fmpNO66oxes5hWlz6xSBjo3BBYsfX5z9PQPjx1bmP6yd6ACt/h9cCn/KlAp8atT
	CJvArRRWVsJZ718bZ/dZeXoxPR5i4R30=
X-Gm-Gg: AZFdTZcHoNTs2H83ZreqxGZxMQ1cg4rfDRRLMJ+t9Xq2uJ9De3gcPQTJpU90+2H1oKf
	iJ+1aLtnPOgaai4fMhtq+j5HvE19fwAgDqreTzQQmOiAe0QkHN3Q6Y7gswPvv0MUwerNNyF6hDL
	W62jqZZCy6oAiBvqILJfhCYVfj0Hgfz7El5LaPAH1kQJ7DZVKli06tJjY4pcizCtLt5VmcXfGcs
	eMcQ7y2IN2TuO1AhWa2jecQk6gel9nzeHnVptvBAqWr2vRTnAeG/5jQHFIWfyhSNr7knHaUxnFs
	wNNc05F5G135Fz7uvfRNALyVTKosKTScUtHOtP/rAM4qcNskxEnWFS8CUGf8bokYLhP5pLcKl4S
	ny0MvdxTkM0uqQHNGv4XikXq6PzFbFxbbxXKLyWRpytdPm3TupV/jBKLk
X-Received: by 2002:a05:6809:212:20b0:58c:f2e0:7351 with SMTP id
 5614622812f47-58cf2e07463mr14977012b6e.45.1798873968625; Fri, 01 Jan 2027
 23:12:48 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270102052739.343755-1-ejsusalla@gmail.com>
In-Reply-To: <20270102052739.343755-1-ejsusalla@gmail.com>
From: Eddie Susalla <ejsusalla@gmail.com>
Date: Sat, 2 Jan 2027 02:12:37 -0500
X-Gm-Features: Aa3M54rgK8QmIhYh0Xbqf3koMcmnXvAhdD7RiFzNo8C-Jfl4SgiLc3vJVyJ1GDI
Message-ID: <CALavJQEp45ste58kO133uiGTwzF4TNWqSJr7fQT6M4DMgBgCJw@mail.gmail.com>
Subject: Re: [PATCH 0/3] xfs: protect direct-I/O mappings during CoW
To: cem@kernel.org, brauner@kernel.org
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sashiko found valid issues in this series. I'm working on a v2 that
attempts to address them, so please hold off on reviewing v1.

Sorry for the noise.

Thanks,
Eddie

On Sat, Jan 2, 2027 at 12:28=E2=80=AFAM Eddie Susalla <ejsusalla@gmail.com>=
 wrote:
>
> Hi Carlos and Christian,
>
> XFS CoW completion can retire an extent while older direct I/O still
> uses its physical mapping. If those blocks are freed and reused, the I/O
> can read or overwrite data belonging to another file. IOLOCK_SHARED does
> not prevent that remap. This series keeps the mapping valid from before
> lookup until submission and all data bios have finished.
>
> New iomap methods let XFS take and release a mapping reference around
> that interval. Before remapping an extent or cancelling written CoW
> extents, XFS excludes new mapping users and waits for existing users to
> finish. The wait happens before transaction reservation or ILOCK
> acquisition. The reference is released before filesystem completion
> work, so a direct I/O does not wait for its own CoW completion.
>
> Because CoW writeback waits for that reference, direct I/O must not hold
> it while faulting in user pages, acquiring mmap_lock, or locking
> destination folios. Iomap pins the user buffer and dirties read
> destinations before taking the reference, then accesses those pages
> through a bvec iterator. It also disables polling for protected
> requests, so data completion does not depend on the submitter polling.
>
> The pinned vectors are checked against the device alignment requirements
> before each non-bounced bio. Bios stop at incompatible P2PDMA page
> boundaries, allowing a request to continue in another bio. Hole reads
> and bounced writes retain their existing buffer-alignment behavior.
>
> Patch 1 adds a separate bioset for direct-I/O ioends. Patch 2 adds the
> iomap methods and buffer handling. Patch 3 adds the XFS references and
> drain, and releases write-integrity resources before metadata
> completion.
>
> This applies to direct I/O on reflink-enabled mounts, other than DAX.
> Pages stay pinned for the whole request, polling is disabled, small
> reads lose the simple path, and CoW completion waits for direct I/O
> across the inode. These costs need consideration, particularly on fast
> storage. If part of a user buffer is inaccessible, the request returns
> EFAULT before transferring data. Other filesystems and XFS mounts
> without reflink keep their existing paths.
>
> This series covers direct I/O only. It does not change buffered reads.
>
> The base is 4282ca8931bb8199f569bb2bb46752b22b6b31f4. The XFS patch uses
> Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork
> after copy-write"), which source history identifies as the origin of the
> retirement path. The first two patches are prerequisites.
>
> The final debug and non-debug builds completed with W=3D1 and no compiler
> warnings. Fresh tests passed for delayed-device mapping lifetime,
> ordinary and IOPOLL io_uring, normal and registered buffers, page-fault
> and mmap races, invalid buffers, short I/O, and requests up to 300 MiB.
> Pin-accounting checks refresh the per-CPU counters before comparing
> them.
>
> The non-debug RAM-disk tests check every vector, including malformed
> later vectors. The debug DIF/DIX suite passed all nine cases, with a
> clean filesystem check. generic/143, generic/362, generic/463,
> generic/647, generic/708, and generic/729 passed with ordinary writes on
> the non-debug build and stable writes on the debug build.
>
> Testing used x86-64 QEMU guests. Additional review tested P2PDMA with
> mixed RAM and controller-memory buffers, and device atomic writes, on
> emulated NVMe. Those tests exercised REQ_NOMERGE and full-length
> REQ_ATOMIC bios. Real P2PDMA or atomic-write hardware, low-memory
> exhaustion, other architectures, and the full fstests suite were not
> tested.
>
> I checked current mainline, XFS for-next, linux-next, public archives,
> and CVE records for an existing report or fix. I found no matching
> public record as of 2027-01-02. The detailed report and reproducer will
> be sent privately.
>
> AI tools assisted with the discovery, code, and testing. Please let me
> know if this is already tracked or if you need anything else to
> investigate it.
>
> Thanks,
> Eddie Susalla
>
> ---
>  fs/iomap/direct-io.c  | 224 ++++++++++++++++++++++++++++++++++++++++++++=
++++--
>  fs/iomap/ioend.c      |  12 ++-
>  fs/xfs/xfs_file.c     |  75 +++++++++++++++--
>  fs/xfs/xfs_inode.h    |  62 ++++++++++++++
>  fs/xfs/xfs_ioend.c    |   8 ++
>  fs/xfs/xfs_reflink.c  |  28 ++++++-
>  fs/xfs/xfs_super.c    |   2 +
>  include/linux/iomap.h |  24 ++++++
>  8 files changed, 423 insertions(+), 12 deletions(-)
>
> base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
