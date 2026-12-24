Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075158;
	b=GNe6LuEjjnUW8hNZta9KHkg5o7MfuBHHZN7GwRZ/ggyDDRPLR79DbDgDtyyTE10npbbJ
	 2BNkdpDrwX8XGk+JTe50DaJO7o/Y2VW0wPN0aY6P6HCJOAWaCMSKfsv+GHCQC2380Ar6X
	 xu079dWUqig14wLC0+yWzDAdjT3Dta/5TKTfykiIYpPop0cM86Vw6vKUs9eA2JwlhernF
	 NlJDimKJ2ezZeXcS4g04xPwIBijyjN/jkwkLd7zGgU3rfBNOdKIwlI6eMQvEc44oLiXNa
	 56IbiQMXHdfOaV5kM3v9nPT31UH09CzE+F56P0J5aHnFVuTPbf3uNRKOZa7h0/sVa3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KF3u8qalHFcYNX3q5erMsts+Akhu4IzdcWtXs0vTTzc=;
	b=KYL83D/bRMtmInyfqKmLZJhY3B+rTGwWwHF8w34vkCqcITZFXXdQOFHXIjJCUZQXwVRj
	 wz5yUHh7f4t3rRTpOUL+WeCDHmaGhxkje8/Mz9g5ySN/0cS8wBfQyYU+VHgW6grJIjP3J
	 vi22y6dt7WyOncjDQNao9UwQGlScBko80QqY3wzYVyCu4GWXsobn9Cen5k6YeRjMh9FoV
	 CKflj9aPa3F0BHIZJKMrU8Qe/fXUgKwhRLWu86IqZ/HJ96LXDkUNqlKMePgIze0wD0/sn
	 WGAgUK7iaw4E3nm9n/le67WY5McPvFdSfyb9vXRrE/GIIWEoHmf8zWiL9T0LDCE5AXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dC5BZcMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265CF606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 01:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dC5BZcMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3C211F000D9;
	Thu, 24 Dec 2026 01:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075157;
	bh=KF3u8qalHFcYNX3q5erMsts+Akhu4IzdcWtXs0vTTzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dC5BZcMrfEK77Bqz4jsMonS1mQ6AXO/0eTxI5SUGpvB4gkQfYiRBrGJIm+8u0DvUC
	 fMWEOrYkOvYo4i2a4O6gRRLu04rzBkwxjycgseDv/I54hvHA5xAlz8xeRHY+oKJXen
	 jc1zh4z7E9HT3vtalOo7edFAjMbV1fj2+nhfspgClDKP/AoZOAEtzjCAhOJCGdVD2/
	 7VirgoulZgJvF7lZfZLHUwcWkOmA1VpzO+xpDs7zfW+8p1e1yf7TaFfSYNZ5/wGDd4
	 3fX35OFgAM1J4C6bxPkcAtaoDwYnbcm735V+yd1Rh0zRtS3ecVhIveDASkka+32rpi
	 6Qv22l7Q2Cr9g==
Message-ID: <sashiko-outbox-286694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH fstests] xfs: test that the log tail does not pass
 unflushed metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261224-xfs-log-tail-test-v1-1-882f431f4957@samsung.com>
References: <20261224-xfs-log-tail-test-v1-1-882f431f4957@samsung.com>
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
Date: Thu, 24 Dec 2026 01:19:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] xfs/842: stale kernel fix subject in _fixed_by_kernel_commit()
- [Low] xfs/842: _cleanup() runs rm -r -f on dir after unchecked single
  unmount
--

commit 18347d043cf1bd63ff49efb69e1af70c69b59dc4
Author: Daejun Park <daejun7.park@samsung.com>

xfs: test that the log tail does not pass unflushed metadata

This patch adds xfs/842 to check that metadata written back to advance the
log tail is flushed before a log record with the new tail reaches disk,
using dm-log-writes to replay partial crash states and verify them with
xfs_repair.

> diff --git a/tests/xfs/842 b/tests/xfs/842
> new file mode 100755
> index 0000000000000..5cd15ba280790
> --- /dev/null
> +++ b/tests/xfs/842
> @@ -0,0 +1,207 @@

[ ... ]

> +_cleanup()
> +{
> +	_kill_fsstress
> +	[ -n "$syncd" ] && echo $syncd > /proc/sys/fs/xfs/xfssyncd_centisecs
> +	_unmount $mnt &> /dev/null
> +	_log_writes_cleanup &> /dev/null
> +	cd /
> +	rm -r -f $tmp.* $dir
> +}

[Severity: Low]
Can _cleanup() remove $dir while $mnt is still mounted?

unmount_image() retries _unmount $mnt because a single unmount can fail
with EBUSY, and calls _fail on timeout.  _cleanup() then tries _unmount
$mnt only once without checking its result before running rm -r -f $dir.

Since $mnt is $dir/mnt alongside the loop image $dir/crash, that unlinks
$dir/crash under the active mount, traverses into $dir/mnt, and leaves
the loop mount busy on $TEST_DIR.  Retrying the unmount and only removing
$dir once $mnt is unmounted would avoid this.

> +
> +. ./common/dmlogwrites
> +
> +_fixed_by_kernel_commit XXXXXXXXXXXX \
> +	"xfs: don't log a tail lsn before its metadata is stable"

[Severity: Low]
Should this subject match the kernel fix title noted in the patch cover
letter, "xfs: keep the log tail behind everything that recovery needs"?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-xfs-log-ta=
il-test-v1-1-882f431f4957@samsung.com?part=3D1
