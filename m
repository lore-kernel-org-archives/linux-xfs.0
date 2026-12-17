Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516463;
	b=DwvcqUq0si/4sXK96coBbQrfrkvDgjR7i9woXJMBnA99I2F8gbb1rwAWSO0UA24sSoFO
	 1ElmEI2SRuzuK/xbcVOxDe6kAyOxqCaBydu222pxyXxDo0nyImG9H/kyv4RlW36dB9i3W
	 h44Sz6ze9XuZln4YjY/Dl+zRw0blkniKXhceRvDnFOa21vMvEWyfsLd4ivX7XZqGRO5Fh
	 IxMfcb6XTST7dnpVjBHYKmNS2sYGSuD2xyZ953+KEk1sS5+T9C4Qu1a5Bjfvqnm9YPF3b
	 Nb/HWP/ShB9Dz9cxPj2GqbJhEu7Opk8iOA6Ypi+UI3VGrn61WbZOIlg1Jkwo25HvhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lEbxMK3iFwqBXa4G8tTzzfmzHC5XN3YrJ4qePrP/F4M=;
	b=0LlyF4ZXPVsftX6/VnL1H5Y9CzcxSaOgoQY5zsifr2LbsjqCCHXxSdrW1or/u4MoC3E6
	 qsoKyLOWGNNLbsnZ/5JiD7iqCkWgtCUXbpPTdoCOZQhAASwUrsx1xQJEIha4zOCvGxfv3
	 eGnWaOA0w6YD3Jm3pDR5FvxPg0oaSYmjOvkfhY3/lNvRM+EhOvQje1NM51h4dVCVwfaMV
	 tvIInNvZBnQa5uum2Q4Zn3F3M3VWWTy4nBi6TRuw22aDlIDr9hftTAbVIky1YO3kSssPW
	 KkrtgFBdduohTNDYdmpYXsIy6foSV7MI1hshGByKyrP62XtrYWuL22lvb/LMBPdKC9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZasYCrUI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5412606A323;
	Thu, 17 Dec 2026 14:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZasYCrUI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5811F00936;
	Thu, 17 Dec 2026 14:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516463;
	bh=lEbxMK3iFwqBXa4G8tTzzfmzHC5XN3YrJ4qePrP/F4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZasYCrUIPkDSRRZ+2iyAC4Eoh7KG2vY58RvtBBCe0l1C3bTNkNyvSLhd2z6Y0SFhM
	 hCKyOhZSFG/gTalbJv66RMtG+vdEmC3zTVJE+n0K1c3T1qNXjRIniJcCRXkX3dHCsd
	 xqhv3zDfOyUqCNSDb4obnwoVmzbTa0aoWVGOROpdBYbeJBclRDVQjA8yoJ8hWTRHRI
	 po9tB8ZiGH80EO24dvdtBKhhMIJu1rCHRih4sBE24QfbPsAlMWjylRdvpt0WcrnaAJ
	 h7lxOdnTG2DPEST+aTg9BRYSWahriOQOggjqdoBZK9fCDpm+SnSaMWNHOcUKgGxR/B
	 nwubgPS1ZFUSA==
Message-ID: <sashiko-outbox-275443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] generic: kill a truncate just before it zeroes the
 EOF block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261217-generic-kill-zeroing-v2-1-8e36ac7899f5@northecho.dev>
References: <20261217-generic-kill-zeroing-v2-1-8e36ac7899f5@northecho.dev>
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
Date: Thu, 17 Dec 2026 14:07:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] fstests: foreground sync_range -w can deadlock on suspended
  dm-delay
- [Low] generic/816: missing sync mount option exclusion causes spurious
  failure
- [Low] fstests: stale PID kill in _cleanup() and polling timeout in
  generic/816
- [Low] fstests: writeback race between pwrite and dmsetup suspend in
  generic/816
- [Low] fstests: generic D-state poll and unchecked wait allow false
  pass
--

commit a2d2fc1485ca55a364114795bc6a6ec8d0819335
Author: Christopher Lusk <clusk@northecho.dev>

generic: kill a truncate just before it zeroes the EOF block

This commit adds generic/816 to test killing a shrinking truncate while
it waits on writeback of the EOF block, verifying that the filesystem
stays writable and data below the new size stays intact.

> diff --git a/tests/generic/816 b/tests/generic/816
> new file mode 100755
> index 0000000000000..b26e2b0052081
> --- /dev/null
> +++ b/tests/generic/816
> @@ -0,0 +1,117 @@

[ ... ]

> +_cleanup()
> +{
> +	# Only wait for the truncate if its writeback can complete.
> +	if $DMSETUP_PROG resume $DELAY_NAME > /dev/null 2>&1 &&
> +	   [ -n "$pid" ]; then
> +		kill -KILL $pid > /dev/null 2>&1
> +		wait > /dev/null 2>&1
> +	fi
> +	cd /
> +	rm -f $tmp.*
> +	_cleanup_delay > /dev/null 2>&1
> +}

[Severity: Low]
Can _cleanup() send SIGKILL to a stale PID here?

Because $DMSETUP_PROG resume runs before kill -KILL $pid, the resumed
writeback can unblock the background xfs_io, letting it exit and be
reaped by bash while dmsetup is still running.  Running kill -KILL $pid
before resuming $DELAY_NAME, as the normal path does, avoids this.

There is a related window in the polling loop below: the last iteration
sleeps 0.1s without re-reading /proc/$pid/stat, so if $pid exits during
that final sleep, $state stays stale and the Z|"" check fails to clear
$pid before _fail invokes _cleanup().

[ ... ]

> +# With data=3Djournal, sync_range starts no writeback for journalled dat=
a.
> +_exclude_scratch_mount_option "data=3Djournal"

[Severity: Low]
Should this also exclude the sync mount option?

When the scratch filesystem is mounted with -o sync, generic_write_sync()
flushes and waits for I/O completion during pwrite before dmsetup suspend
runs.  sync_range -w then finds no dirty folios to submit, so the
truncate finishes without blocking and the test fails spuriously.

[ ... ]

> +# Dirty the file again and start its writeback with the device suspended=
, so
> +# that the writeback stays in flight until the device is resumed.
> +$XFS_IO_PROG -c "pwrite -S 0x59 0 $len" $file >> $seqres.full
> +$DMSETUP_PROG suspend --nolockfs $DELAY_NAME || _fail "suspend failed"

[Severity: Low]
Can background writeback flush the freshly dirtied folios before
$DELAY_NAME is suspended?

test script                       background writeback
pwrite -S 0x59 0 $len
                                  wb_workfn()
                                    submit_bio()
dmsetup suspend --nolockfs
  __dm_suspend()
    dm_wait_for_completion()      <-- drains bio, cleans folios
sync_range -w 0 $len              <-- no dirty folios left

If writeback starts in the gap between pwrite and dmsetup suspend,
__dm_suspend() drains the in-flight bios before returning, leaving no
dirty folios for sync_range -w and causing a spurious test failure.

> +$XFS_IO_PROG -c "sync_range -w 0 $len" $file || _fail "sync_range failed"

[Severity: Medium]
Can running sync_range -w in the foreground while $DELAY_NAME is
suspended deadlock the test runner?

While $DELAY_NAME is suspended, dm_submit_bio() defers all regular bios
until dmsetup resume runs.  On copy-on-write filesystems such as btrfs,
sync_range -w enters btrfs_run_delalloc_range() -> cow_file_range() ->
btrfs_reserve_extent() -> find_free_extent(), which can block
uninterruptibly waiting on block group cache or zone finish I/O.

Once the foreground xfs_io sleeps in D state, bash blocks waiting for it
and never reaches dmsetup resume or _cleanup(), hanging the test suite
indefinitely.

[ ... ]

> +for ((i =3D 0; i < 100; i++)); do
> +	state=3D$($AWK_PROG '{ print $3 }' /proc/$pid/stat 2> /dev/null)
> +	case "$state" in
> +	D|Z|"") break ;;
> +	esac
> +	sleep 0.1
> +done

[ ... ]

> +# bash reports the killed job when it reaps it, so keep that in $seqres.=
full.
> +{
> +	kill -KILL $pid
> +	killed=3D$?
> +	$DMSETUP_PROG resume $DELAY_NAME
> +	resumed=3D$?
> +	[ $resumed =3D 0 ] && wait $pid
> +} >> $seqres.full 2>&1
> +[ $resumed =3D 0 ] || _fail "resume failed"
> +pid=3D
> +[ $killed =3D 0 ] || _fail "kill failed"
> +
> +size=3D$(stat -c %s $file)
> +echo "size after the killed truncate: $size" >> $seqres.full
> +case $size in
> +100|$len) ;;
> +*) echo "unexpected size $size" ;;
> +esac

[Severity: Low]
Can polling for any D state without checking the wait status allow a
silent false pass?

If the poll catches a transient non-writeback D state during execve or
open(), kill -KILL can terminate xfs_io before ftruncate() runs, leaving
the file at $len, which the size check accepts.  Conversely, if xfs_io
finishes truncate 100 and becomes an unreaped zombie before kill -KILL,
kill still returns 0, wait $pid discards the normal exit status, and
size 100 also passes.

Checking /proc/$pid/wchan for writeback wait and verifying that wait $pid
reports termination by SIGKILL would close both gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-generic-ki=
ll-zeroing-v2-1-8e36ac7899f5@northecho.dev?part=3D1
