Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775260;
	b=KBViSgFqiatzr+e6W5aAp9FSzjqmiT3Blhz/KCuRKUr8eIDBiw0vEWRyzbH2R6NTG7+p
	 XSjqJ65w8eHIhD/horq+snytAW00K9ONtbVm4z7+SvI7Gl3YtbzTolL9nO0Q61ch4spvj
	 id9ZIps9ifuEVOe0BrLZ5nLBJtR3YPIIcsoRwLuvWAwyJrebz2FHuSPFfHqFAHDllMPmz
	 +y7v1V49p4Z6wzLHzpDD9PgsHBOmgHGLQrqaUwDR9VoSVPxxzldW5JMWMRADFcjTWZPrn
	 hyynSNMzwyp105QARZcqB2sYvqSvS6TBYTDnDP2pqHWwVGWMsCRGDax7eggzm922JIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775260;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=MbnanL7e7e638WO66F9gnpwLOVPOFZNd4pCgGK6uZGA=;
	b=axQAqbR8q1rQmP0bPuvuXTz7h8lZvx3xYOm1UovneXIJ8iVVA1EuQv+sTGrONHkNR2VH
	 fN2/58H2hcE2poKpRRgJrjAqdZiwLaxdOdObBKb7pap3Egx3KkSNVKSkI4G0HZXdXDITS
	 Ahue8xft/kIc5NmuRwQAdkXXaysI/p/25RZ9knehPHPSXpXkITm/mkIfMHlZ5V8mM7LMj
	 jcJsEC5cajwLrq10gJPOYl/qfMh6vMZkyzABY4y2rs5bi5Gfo9M/R3TH3jnnPlFUpbpu4
	 ynMfDmHP0wczs4wvbXv24zjbmTU15o91XkvwXXjC+ImZPACz0dT98+kAV1xFFhfsNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ciz3xD/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B079606A31D
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 00:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ciz3xD/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFDBE1F00936;
	Wed,  9 Dec 2026 00:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775259;
	bh=MbnanL7e7e638WO66F9gnpwLOVPOFZNd4pCgGK6uZGA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ciz3xD/KRslSdSiw7oqW0JeWb8xDPzBNCOzUUzWsC2g8a4kWhPNpgbbk+F5uUDiUI
	 CfBHpfAe5zuGaUgudFtqyNVoPTW8slbVOTm6gpdfmTsMvse+7k3Rfcd8khpgZu4nA3
	 ZryXLqEeoB2DKM3GfBpUgk+iaCEWzvImU4Jl2+8jYUa0bKjrTRyuG+Xza4pz5lEgTo
	 huLll7zTXUUj5SXcJVM9FF5Q2+tIPNQs3kaTyw4gVBjoeF2hBpc+acyRwWRNjZV2D1
	 +mCV1q7JX9OFUWfcBDSdgtAo9GTR9lsnYtzoSLXdMRS61sg7qeYMKVs1jgkKpQFsmu
	 Oj5kW1OJ8obTA==
Date: Wed, 9 Dec 2026 11:14:11 +1100
From: Dave Chinner <dgc@kernel.org>
To: Ravi Singh <ravising@redhat.com>
Cc: linux-xfs@vger.kernel.org, cem@kernel.org
Subject: Re: [V2 PATCH 00/59] Validate journal log items during log recovery.
Message-ID: <axidU0FcXcFPpPnb@dread>
References: <20261116231707.3625263-1-dgc@kernel.org>
 <CAF-d4Os3K7aHBUhjBAV=D2MFVjNDWrtVDnJ=DZZ1VT2N5RFojA@mail.gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAF-d4Os3K7aHBUhjBAV=D2MFVjNDWrtVDnJ=DZZ1VT2N5RFojA@mail.gmail.com>

On Tue, Dec 08, 2026 at 01:38:50PM +0530, Ravi Singh wrote:
> On Tue, Nov 17, 2026 at 4:47 AM Dave Chinner <dgc@kernel.org> wrote:
> >
> > Log recovery reads log items straight from the journal and acts on
> > them with very little checking. Validation of each item type is
> > scattered and much of it runs only as the item is being applied to
> > the filesystem. Corrupt or malicious log contents can therefore be
> > partially acted on before anything notices they are wrong, and the
> > checks that do exist are inconsistent from one item type to the
> > next.
> 
> Hi Dave,
> 
> While soak testing this series

Great!

> I hit a case where the new decode-time
> buffer bounds validation turns the growfs geometry problem (known
> issue in the cover letter) into a hard log mount failure after a
> crash during growfs.

Yes, growfs+shutdown will result in journal verification failures
with this version of the series.

> For context: I am still getting familiar with the log recovery code,
> so I may have misunderstood something here - please correct me if
> that is the case.
> 
> Test environment
> ----------------
> 
> - Series: log-verification-2 branch (v2, 59 patches) on 7.4-rc2
> - aarch64, CONFIG_XFS_DEBUG=y, CONFIG_XFS_ASSERT_FATAL not set
> - xfstests from git (d07dca7, 2026-10-12)
> - xfs/609 run in a loop:
>   growfs under fsstress, crash via shutdown, cycle mount to replay
> 
> Observation
> -----------
> 
> During the crash/recovery cycles of xfs/609, log recovery
> fails and the mount is refused:
> 
>   XFS (loop1): Starting recovery (logdev: internal)
>   XFS (loop1): BUF: bad buffer block 0x3e801 length 1 recovered.
>   00000000: 3c 12 02 00 00 28 01 00 01 e8 03 00 00 00 00 00  <....(..........
>   00000010: 01 00 00 00 01 00 00 00                          ........

It's a single sector buffer, the address indicates it is likely
an AGF buffer, so it will be the first allocation from a new AGF
that the growfs created.

> Analysis
> --------
> 
> The rejection comes from the device bounds check in
> xlog_recover_buf_validate_item():
> 
>         if (blf->blf_blkno < 0 ||
>             blf->blf_blkno >= eofs ||

Yep, the buffer will be beyond the old end of filesystem that was
read from the superblock before recovery started.

>             blf->blf_blkno + blf->blf_len < blf->blf_blkno ||
>             blf->blf_blkno + blf->blf_len > eofs) {
>                 xfs_warn(log->l_mp,
>                         "BUF: bad buffer block 0x%llx length %u recovered.",
>                         blf->blf_blkno, blf->blf_len);
>                 return -EFSCORRUPTED;
>         }
> 
> where eofs is log->l_mp->m_ddev_targp->bt_nr_sectors, i.e. the
> geometry in effect at region decode time, before the logged
> superblock update has been replayed.
> 
> The numbers line up exactly with the grow boundary:
> 
> - xfs/609 mkfs's the scratch fs with -dsize=125m: 125 MiB is
>   256000 sectors (0x3e800)
> - the rejected buffer is blf_blkno = 0x3e801, blf_len = 1: the
>   first sector past the initial EOF, i.e. the start of the region
>   added by the grow that was in flight when the crash hit

Yup, that's an example of the "known issue" I described.

> Impact and question
> -------------------
> 
> The user-visible impact: a crash that occurs while a growfs is in
> flight leaves the filesystem unmountable. Recovery aborts with
> EFSCORRUPTED on a journal that previous kernels replay cleanly, and
> the only recovery path is xfs_repair. IOWs, the new
> validation converts a routine crash during growfs into a filesystem
> that cannot be mounted.
> 
> My understanding is that this problem is already mentioned in the
> design doc as an "open problem", under "Geometry changes during
> recovery" in xfs-log-recovery-validation-design.rst,
> which notes that recovery of a geometry change "can therefore fail
> validation on items that are valid". The rt btree fork root
> validation avoids this with a conservative bound; the BUF device
> bounds check has no equivalent relaxation, and that is the check this
> reproducer hits.
> 
> So my question here: is this failure mode acceptable for the
> current state of the series, given

Yes, because ...

> it is a documented open problem?

... that needs to be addressed before this code can be considered
for merging....

> Or should the geometry-dependent checks (BUF block bounds check)
> be deferred to replay time or given conservative
> bounds until the general geometry problem is solved? The concern is
> that xfs/609-style growfs workloads crashing mid-grow would leave
> filesystems unmountable in the field.

... and I've just finished all the changes needed to allow geometry
related fields to be validated correctly w.r.t. grow and shrink
operations during recovery.

Fixing it was not straight forward - it's another ~20 patches on top
of v2, that I now need to fold back into the original patches.

> FWIW, the rest of the validation held up well under
> the same soak: thousands of crash/recovery cycles of generic/475 and
> generic/648 on this kernel(with x86 and arm64) produced no false
> positives, no asserts,
> and no failed recoveries outside the growfs case above.

Yes, that matches up with what I've seen, but we don't really have
any journal fuzzing infrastructure or tests that would truly
exercise the new validation code.

> I am still reviewing the patches and testing the changes. I will
> follow up if anything else comes up, and if there are configs you
> would like me to try, please let me know.

Just keep hammering on it. I should have a new version out in the
next few days that handles growfs correctly, and then it's mainly
a process of doing all the work to get it reviewed and merged....

Cheers,

Dave.

-- 
Dave Chinner
dgc@kernel.org
