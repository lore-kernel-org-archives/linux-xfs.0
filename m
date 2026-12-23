Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017261;
	b=G8uBvHLyn7RRcJYXuV1MGg8rxdU25m2VsEfc3vb/Uxe4KkVmkmpB5JcSgHYNoynw795g
	 9HbjpnWVR2io8dRQViGDnA0TuIT8bMyoUEi5+KMaQ91JFFCbp/282243Zh+RcxGGX1xq0
	 JMxiSVi/9eBpZhl6gysgd9JQcxRsnxENYYQXIW/LEBryCyIfuWFYGYH/XJOS7moPdQE/v
	 cJWtnoVLBzmULvevZceKstD0XHhfObVEQDELGdT3WfC4eLPCp4Q3MZjb3pKIGXDdsDeyl
	 p29MBmiT8E7iz8z79i9mgxwMRew0XzduBF1IHWtNUCGDpLBTI/N0Nh9WnfcTpLmfgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DMh4SnW8ilGqcp4Yr+fXUzHh/0FZgmriOAI6L9y7pdQ=;
	b=X0r5ZW5+B76vIVicHwtxZ3ozzbdPoxeNqU6nZFf0d+J1lV8KtY395L6su6Mu3FyCz0Qi
	 HpyztlxKhZOm0xQqz5GGa0M/L5GlLiz5VO5oxyZzS6UV0UbCG/P5RUyHevl5fR+BxZcOe
	 CWafqeaYH1xeX6dZZH8++DkaNBScbwAWu1c+wAQxbQ3IJ2Cmd0KQXq+ztLGoXjKWlC4j7
	 nxftOWIUFCKlD2nCd6b0E+vUvGhFdKO5JHtPTW0emi/DDe5iOcFAnR7TGQrQeG0DbrTox
	 MJGqkA8A1KprusATwyICP6CzkcT/Ze0VQ/d2W/U3KsgO+KSQoBZvfVlJ/QpoeiacSsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiOfFMQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935EC606A31A
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 09:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiOfFMQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465341F000D9;
	Wed, 23 Dec 2026 09:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017261;
	bh=DMh4SnW8ilGqcp4Yr+fXUzHh/0FZgmriOAI6L9y7pdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eiOfFMQWFO1KsfI8jBx/5EH1f2sUFsxCggA5jRl20F6Jzf9BVp6MDM4pVFMa9HJYq
	 Ehp6bsIqOCYbXPlvH8tF2jnW/F/6Q12Ml/pnGkGO1LGPfaXXMRd8riTkpJXPv7DfNS
	 9yiDuqPztuBuIub81YeDQJ/6JSP6GaQjNJA8GUi41ifZu0xGM5yk/C9RqLXuyfRY5V
	 E2v7wvOg3a52iNXnTxhTeYvWC5bH7j5uPwsAjaTYma9X+n2eh3/h67bXYzbzItuRXT
	 ovwFlDupjNyfh4YO47AMZHeNt+ydb9MaqGmGdwwQWIjsQcqPWeTWWuqII1uc4hMzH/
	 j7oNWaagpMQHg==
Message-ID: <sashiko-outbox-285856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] xfs: test XFS_IOC_FSCOUNTS freedata underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261223165852519--obfDowMzvaIg-tK_-7F@zte.com.cn>
References: <20261223165852519--obfDowMzvaIg-tK_-7F@zte.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 09:14:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfs: unset SCRATCH_RTDEV misses internal RT volumes and
  harness checks
- [Medium] xfs: unchecked _scratch_mkfs_xfs() status in xfs/843 with
  redirected stderr
--

commit 1569156392c03970d5eedc9b4db9ddd2ed961d6c
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

xfs: test XFS_IOC_FSCOUNTS freedata underflow

This commit adds a new xfstests regression test (xfs/843) that checks
whether XFS_IOC_FSCOUNTS reports a wrapped freedata value after filling a
filesystem, reserving all free blocks, and removing every other file.

> diff --git a/tests/xfs/843 b/tests/xfs/843
> new file mode 100755
> index 0000000000000..e1e136c1cbf82
> --- /dev/null
> +++ b/tests/xfs/843
> @@ -0,0 +1,82 @@

[ ... ]

> +# Use a 2 GiB filesystem with 4 AGs and 4 KiB blocks and no realtime dev=
ice.
> +unset SCRATCH_RTDEV

[Severity: Medium]
Does unsetting SCRATCH_RTDEV prevent internal realtime mounts or keep
post-test harness checks consistent?

On a zoned XFS filesystem (sb_rtstart !=3D 0), xfs_setup_devices() enables
an internal realtime volume without an external SCRATCH_RTDEV.  When the
root directory has XFS_DIFLAG_RTINHERIT, new files allocate on the
realtime volume, leaving the data section untouched.

In that setup, xfs_fs_statfs() reports realtime blocks in statfs.f_blocks
while XFS_IOC_FSCOUNTS reports data blocks in counts.freedata.  Comparing
them can false-pass on an unfixed kernel or false-fail on a fixed one.

Unsetting SCRATCH_RTDEV also only changes the test subshell, so under
USE_EXTERNAL=3Dyes the parent harness still runs post-test _check_scratch_fs
with SCRATCH_RTDEV set against a filesystem formatted without one.
Requiring a non-realtime, non-zoned configuration avoids both issues.

> +_scratch_mkfs_xfs -d size=3D2g,agcount=3D4 -b size=3D4096 >> $seqres.ful=
l 2>&1
> +_scratch_mount

[Severity: Medium]
Can a _scratch_mkfs_xfs failure be silently ignored here and let
_scratch_mount run against a stale filesystem?

Both stdout and stderr are redirected to $seqres.full and the exit status
is unchecked.  If mkfs.xfs fails (for example on a device with a logical
sector size larger than 4096 bytes), the test falls through and mounts
whatever filesystem was already on $SCRATCH_DEV.

Checking the return status with || _fail, or probing with
_scratch_mkfs_xfs_supported, avoids silently running on a stale
filesystem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223165852519--=
obfDowMzvaIg-tK_-7F@zte.com.cn?part=3D1
