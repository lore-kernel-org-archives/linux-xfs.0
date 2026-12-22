Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905659;
	b=037DW4N7Ldb8arjjDNs09zVxXh0KLCnPa4OxzGSZp4CoTgzzbM++GHRAeGuP2DXyG2wT
	 TO3oYOLDJsUY3n8QvOj7TO2IxCJyHK869Cgl7IXgTtrZNJgdBM3KoKsK0Tjz+VJLUczua
	 GFDLkz++9vQwnoEO5mwCNiKpSQpjNyeplSWrBh4ZXDDxpLFewiUm3bMxmPbww3hWysL0M
	 7hJLtwm0Ff5Y9FWY4hUviL1Z9jrq7B586acuP/T1XvTLOckVRcpFjq/+/DxLmJZ3RgYmF
	 zYvail2k6H8Myi8zIO7XxYuXe868XUY8v90WScM7i8Fg6mjCdwgrApwC3N6kNB0U6lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905659;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3niSjRTdQc0/ucG8XlWskGejfrO0DgD9GfvRRgatQWY=;
	b=RtOswvEs6SB2p5gBvG2lxmaFMmjeGa8qrqQHHFLdRiPjVnG10tC6ko6LQsotJFUYbHxM
	 z2sBkm+nUjVoNn+RbKXr+sdimWX26Q/3qD7uqAwo5lZJQzy1I2vQRHz1AwUMndt46QVF+
	 xNMqw731/H4gBraPyL3jCD96NhEXz37bqieruDG5hhFywi5IPWWIPdllsa0R8O75e/R1k
	 xYJ0w3rLwWg8XmPBRGQxwFvboVtJbnjHTllxeNHEWsTgz2o7z5glanRe7/PmMKMCd0mfd
	 Y9QKM4QgT3ZJrqTzPE+l2jESmUS3Yj4QLCtKCH0DoH0LP+u2mWmi5j2v1eFD1bxQxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQ07gRrx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC95606A31A;
	Tue, 22 Dec 2026 02:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQ07gRrx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BA431F000DB;
	Tue, 22 Dec 2026 02:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905659;
	bh=3niSjRTdQc0/ucG8XlWskGejfrO0DgD9GfvRRgatQWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NQ07gRrxKX2PyWHQrTHlYuO+48Xx59i3+BdYRsWrL4p00survZmhfa07JBFiguKBi
	 uz+KRNw3mX7u28MslwFcLB0xyYyIcdOXhhloL9IDtnOAwoDH/i9dxYf7t+VDWVrh+Z
	 3Q/TNhyroSE5WuOZRKh06mneiwZv4Ghre5gN/XqBFehyzmNHQboc/IZkiH5TYVOqKf
	 OrQOrzm+VdhuIn6YKGah4wnJmy7s1ZcgclS3qv/0r2V/s8XtZfBaFeRlacj0g70Kcs
	 zqS66wiXuMtX5fmZHfg59NFR0UWkMIPgaJ8V4vicbyq417wcgBSOUokMNxGsjlOBo3
	 uEf3y38qMVJ/A==
Message-ID: <sashiko-outbox-283617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] generic: kill a truncate just before it zeroes the
 EOF block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261221-generic-kill-zeroing-v3-1-b916184ef4cd@northecho.dev>
References: <20261221-generic-kill-zeroing-v3-1-b916184ef4cd@northecho.dev>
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
Date: Tue, 22 Dec 2026 02:14:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fstests: writeback race between pwrite and dmsetup suspend in
  generic/816
--

commit fe5b89b67f89806c053ab0e22e8b55c4184ed826
Author: Christopher Lusk <clusk@northecho.dev>

generic: kill a truncate just before it zeroes the EOF block

This commit adds generic/816, an fstest that suspends a dm-delay device to
hold writeback in flight while killing a shrinking truncate, verifying that
the filesystem remains writable and data below EOF stays intact.

> diff --git a/tests/generic/816 b/tests/generic/816
> new file mode 100755
> index 0000000000000..bf413ec68e481
> --- /dev/null
> +++ b/tests/generic/816
> @@ -0,0 +1,146 @@

[ ... ]

> +# Dirty the file again and start its writeback with the device suspended=
, so
> +# that the writeback stays in flight until the device is resumed.
> +$XFS_IO_PROG -c "pwrite -S 0x59 0 $len" $file >> $seqres.full
> +$DMSETUP_PROG suspend --nolockfs $DELAY_NAME || _fail "suspend failed"
> +# Run sync_range in the background: if the filesystem needed other I/O to
> +# start the writeback, a foreground sync_range would never return.
> +$XFS_IO_PROG -c "sync_range -w 0 $len" $file &

[Severity: Low]
Can background writeback race with dmsetup suspend here and cause a spurious
test failure?

The pwrite dirties $file while the dm-delay device is still active.  If
background writeback submits bios for those folios before dmsetup suspend
blocks new I/O, __dm_suspend() drains them via dm_wait_for_completion()
before returning, leaving no dirty folios for sync_range -w to flush:

generic/816                       kworker
pwrite -S 0x59 0 $len
                                  wb_writeback()
                                    submit writeback bios
dmsetup suspend --nolockfs
  __dm_suspend()
    dm_wait_for_completion()      <-- drains bios, clears dirty state
sync_range -w 0 $len              <-- submits no writeback
truncate 100                      <-- completes without blocking

When that happens, truncate finishes without blocking on writeback and the
test fails with "the truncate did not block on the writeback".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-generic-ki=
ll-zeroing-v3-1-b916184ef4cd@northecho.dev?part=3D1
