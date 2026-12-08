Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796717354;
	b=4KbyRl1QAZ0RupR0DB06zFFq07YFlMOns55lKepTEBYitoo5ISX460AIiR9spnPWLVNr
	 I5CdX3UiWCBQfGdCONd6rbcL4r7OH0LVmb8IpJikmuoWSHL7HJ6O0+6hOY3EDGUWIQvuM
	 G4iVY0ZZcKMCzHqZxUpqsOchXKpD+OjTA60gM/vfKc/DMa3h3NpqdgXM97HiNERkAmil7
	 zrQ7D9CDBm/8WJH0WWhL80+iBT73Yboc+K7kL2OobieLTU1pGttiGkzaD+ig5F245fuPB
	 mG84d9uvmEVdO11nJ0U5T7Jj6rIWEPxlhTErkWWSiBzlRiyDpb2n0BDwiBXg048i2fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717354;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=3mLu81cQaM9Lhycq9a19fUxEoaNXCd77ctX9SdZlTkg=;
	b=qq+OaNprwPdnHlBdbUqSM9OCzcrhf2CpMuOhEBvLZv8Tsc697/zl6nW2zka1i/RriaQk
	 l/ED0hnQznTUjYvSEfgbjpjloNW02DXpHpWuRL+kQZQdeYtvT6oi2c974wWAeQQmyJFDh
	 7ikfB1oLtb3yzCZOVo8/IHiaB2GzCTzRqHX94cT+vsqfgF2TO7a3GCNlhOz3VN1ppy/64
	 vpkxowa8HkWsn65xoEUIDUGfk2h7BYL98Qd/S3zo2AT8Bibb+BCIJFqoolm2BIkEmjtt/
	 sebtTRLZT3v8A0GW9Cv0WihT5MuydWDk/JqvKqmarUHxjw8hmkYVEcaCS/c/72yReFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FOBMLULk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bwLRCHP7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F130E606A32D
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 08:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F130E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FOBMLULk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bwLRCHP7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796717351;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3mLu81cQaM9Lhycq9a19fUxEoaNXCd77ctX9SdZlTkg=;
	b=FOBMLULkQb8wyiv9Vd2SjYknCstN44ttkGChpK2eNihMepgwUQJWmrGRfXxfn96mozkHU7
	2bH/IFk6/jZ6CL8abTdADeecBowXXDgrneKzqjW9KfuOFAKrSeheoof4jaU1VpbWLRxcXR
	Ko7FdPOkT9oX1BLoOW3sLZQQHlg2XoI=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-449-NEusTRHZO--_bU6u97ZsNQ-1; Tue, 8 Dec 2026 08:09:04 +0000
X-MC-Unique: NEusTRHZO--_bU6u97ZsNQ-1
X-Mimecast-MFC-AGG-ID: NEusTRHZO--_bU6u97ZsNQ_1796717343
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5499e2b4a4so194170066b.3
        for <linux-xfs@vger.kernel.org>; Tue, 08 Dec 2026 00:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796717343; cv=none;
        d=google.com; s=arc-20260327;
        b=MR+J2L1vFMyBiafXYIiMA6WJ6AZrefzVjZq4VlBDZ+59F9I/2Bkmr5kGHDa+wMPHqd
         I/k4PI4EtxsRv8ZbhzjfsFG29Ywk+90PtNaIQGnmG5v1Ep5YfoBN5RnE8Hj+6+0viQXG
         U+bCrc3SWzKnbGtnBVfSMOFvCNK/iqcmD8lLrN4fpTeUv+Xqh/r+vOqAj/WI9pmISCdC
         Sy4Pja6oshXVcKiZnxl878RpTWgzJNysca3WjOT+1ZmHlPjO+P4Aw84xnrhHmOmw1JRx
         dzXzUZwwEsr0edmlIoakvnoRz3P1ewCLtH7ENyKcYkxQE8PnvV4AfRXEn740tR5nk/tf
         WTmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3mLu81cQaM9Lhycq9a19fUxEoaNXCd77ctX9SdZlTkg=;
        fh=3HCPGF7ySt31hsLXMIkGfXLcUiwazIWtJJh/57wYVnM=;
        b=lhEFM8CHPqxJ0eazRyreB1nxWK6O/m8FcGDC7S1r7i35vYMAwWo1YLCXYBH9FhlPPD
         DUWC0N+0Df/+svlE96WZ4AOFB9jcTHXoLRpzl+pqheDVIC0458ARBiux7SreMsQ8mjrW
         qpSgkaPSaiF3ZqxKXnrZysBcuWasLaFD/nibti3W5Hy7zMV96N/O7JPIqbaBTfqZGexF
         F1rS070rpZ6NbvQtYez9iBZZX6wCVJDU1qwgpHi/Ef1h6fI/NyCGceyw8GLndeSJbrPw
         AVGtU7RzhTdnPmpneWbwHMBpUIzEgyaqdzJRjfqKGfFv69q3rBC66NYzXeSDKYgoXu7h
         OMtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796717343; x=1797322143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3mLu81cQaM9Lhycq9a19fUxEoaNXCd77ctX9SdZlTkg=;
        b=bwLRCHP7qM+9nmdv/yha+IONII3KX4ws/xYQkoFbZJ8x3HGREpj62NFMufVjM9r300
         CLxKlLh1DTFewUslMc7DRqJqQt6P3je5Sx1r+EWcjDbzAs3BUfxx7ZSLtgta1Kaf2uBg
         FQLxq1ZVrelPjtKkp1nJMw9Eea+/X0T+PkdeG55n4a2rIftwRcSNLGI01Ny+caLE8IAN
         valU6oiLQFsI9OXquvK3cO6bsm585IpcJI5gyaeCLfJMd4rKSnJ/HcYCz8szT+pFboKr
         OtlIGnrlyo9CpnDadWd4yiD1f1XKbSpiPDd4MYhNueNzBoWx0ds6mUdX2wO6Q7rHmw3Z
         ZJdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717343; x=1797322143;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mLu81cQaM9Lhycq9a19fUxEoaNXCd77ctX9SdZlTkg=;
        b=b+clcV7ZnfbtD3g6gsh7BcrHyzRzxwl01rgbIhXq6jxJ91IsEu7LxSxBQSgJxLDsto
         DyfSFjcmkRtMMaZGe6yM72mF7GgY7y5d50rzJmpbPEoINMt1pobJdwmy12GRWHVp4a9X
         6WmRkbR4x5BZnMU56v+xD7sa+hzmgSTdUu3NXJG2Ya/We4pKOrOkrxVy2d6mTIPyPPJI
         XQKrPmylIf4f/J3X2v5NWVOhT7wnjJt/Yqf8ulX3NLpJmEES2p1CZepS+Jg2DC5TkDET
         DpVCV2c4kmbRIeWzZ+AWtBEFz3A5XO0GM4ifIrAFHe5T7Sn+L6JB9TQPrzcsbCWw1itf
         shIw==
X-Gm-Message-State: APuU4Z810khxsaXgM3soYEcmM8PVha9MFKgBeudVrJfqq5iI5d9eRG5S
	h8c6do+98mWSyhxbBcxlDT2krVrSePjwPM31Pch4VxVee+Jpx0Q7q8hc3uGKxv+QcEc6+nGdBLS
	3MvPFd08cXb0D+qNxI+r9RDBRBKSBVl5Ms3XTYyJoeylZW19rF2kxrD80hgyhvpYRx42IJ53ktf
	Uhmqj/vwRrSH7iX4NjTvG40ELWG697kDc9SCQuDKY/J3ALK60=
X-Gm-Gg: AZFdTZd16ZriYFrirf2V0wBDG0Y3W7EXGyf/2t6yEd/HW+i2f0/Huq2XLuiyRpCNJVd
	BYdyXtKShfvh194pNN9DoYX9umdIYCRqsfGwU06MMSmWYJ8jEgWh4Oebg2mvAwIVZubBMeRpKVn
	QOF+cTP9oN1//wB8lVt+QRvx5Rev6j3rXSDWf6PEQ/uGMPMUQCa5aBKfmMXHxg0sdx3OAcIFSRV
	9MPuXbNNhmDeiEGSyBwl0P0ZTC1gEWMtSc1mOHoA/cDPgBXZPpZQ/9QQoWK/hoIgxmiwaeXy18=
X-Received: by 2002:a17:907:c491:b0:c50:f1c5:f815 with SMTP id a640c23a62f3a-c52624761b8mr828875066b.31.1796717342913;
        Tue, 08 Dec 2026 00:09:02 -0800 (PST)
X-Received: by 2002:a17:907:c491:b0:c50:f1c5:f815 with SMTP id
 a640c23a62f3a-c52624761b8mr828873166b.31.1796717342231; Tue, 08 Dec 2026
 00:09:02 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116231707.3625263-1-dgc@kernel.org>
In-Reply-To: <20261116231707.3625263-1-dgc@kernel.org>
From: Ravi Singh <ravising@redhat.com>
Date: Tue, 8 Dec 2026 13:38:50 +0530
X-Gm-Features: Aa3M54pBX9fNnhZMoEd99p9QJFl6vOGCK1BprcK6q9QOqoQkjpyTemNTvWcvqtw
Message-ID: <CAF-d4Os3K7aHBUhjBAV=D2MFVjNDWrtVDnJ=DZZ1VT2N5RFojA@mail.gmail.com>
Subject: Re: [V2 PATCH 00/59] Validate journal log items during log recovery.
To: Dave Chinner <dgc@kernel.org>
Cc: linux-xfs@vger.kernel.org, cem@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 4:47=E2=80=AFAM Dave Chinner <dgc@kernel.org> wrote=
:
>
> Log recovery reads log items straight from the journal and acts on
> them with very little checking. Validation of each item type is
> scattered and much of it runs only as the item is being applied to
> the filesystem. Corrupt or malicious log contents can therefore be
> partially acted on before anything notices they are wrong, and the
> checks that do exist are inconsistent from one item type to the
> next.
>
> This series makes log item validation a first-class, up-front step.
> As each item is decoded from the journal it is fully validated
> before any recovery code acts on it, so downstream recovery can
> trust the item's structure and contents. Existing validation is
> scattered through the commit handlers, and is largely ad hoc in
> nature.
>
> This version starts with fixes for existing bugs. Exact validation
> exposed them, or depends on the state they leave behind. They carry
> Fixes tags and do not depend on the validation patches. Of note:
>
> - Several btree root level checks were off by one. The bmap btree
>   maximum height calculation was one level short, and the rt rmap
>   and rt refcount root checks allowed a root one level too deep.
>   Validation bounds logged roots by these heights, so they must be
>   exact, and they should be consistent across all btree types.  The
>   minimum log size calculation keeps using the old bmap btree
>   height, so existing filesystems still mount.
>
> - Growfs, and recovery of a growfs, leave mount state derived from
>   the superblock geometry stale. This includes the rt btree heights,
>   the transaction reservations, the realtime extent geometry and the
>   mount features. Recovery validates and replays items against that
>   state, so it is recomputed when growfs runs, when a superblock
>   change is replayed, and after the log has been recovered. The
>   mount's own superblock updates are applied after the post-recovery
>   superblock re-read, so recovery no longer discards them.
>
> - Changing max_atomic_write on remount ran the minimum log size
>   calculation on a live filesystem, which temporarily changes
>   mount-wide btree heights. It is replaced with a check of the
>   atomic write reservation against what the current log can hold.
>   Mount teardown after a failed growfs, or a failed growfs recovery,
>   could also try to free groups that were never set up.
>
> The new validation is driven by per-region and per-item-type
> callbacks on the recovery item operations, so every operation
> header, region and item type is checked the same way. First we
> validate the ophdr based record framing, then we reassemble whole
> regions, and finally we validate whole items.
>
> The scope is the on-disk log format and the in-core structures
> recovery builds from it. Every log item type is covered. The
> validation is what can be checked from the log item alone together
> with stable mount and superblock geometry.
>
> Some checks cannot be made at decode time and are deliberately left
> to the first runtime access after recovery. Realtime group bounds
> are not available because the realtime inodes are not set up until
> after recovery. Filesystem block number bounds cannot be trusted at
> decode time because a growfs superblock update is not replayed into
> the in-core superblock until pass two. Hence extent and pointer block
> range validation will need to be reworked before it can be relied
> on.
>
> More detail on these issues can be found under known issues in
> the version 1 changelog. Version 2 does not address them; the
> changes in V2 are a result of LLM reviews uncovering pre-existing
> bugs and issues in the initial validation code that needed to be
> fixed first.
>
> The known issues will take a little time to be addressed, so I'd
> prefer to get feedback on the rest of the patchset before I spend
> time reworking that aspect of it.  Early(-ish) feedback on the
> structure and implementation as it currently stands is more
> important right now.
>
> The patchset passes all of fstests on 1k and 4k block sizes (except
> for the couple of growfs/recovery stress tests) without regressions,
> so it largely works for known good journals.  Anyone who has been
> fuzzing journal structures with LLMs and/or modified syzbots are
> welcome to try it and see what holes they can find in it.
>
> The entire series can be pulled from here:
>
> https://git.kernel.org/pub/scm/linux/kernel/git/dgc/linux-xfs.git log-ver=
ification-2
>
>
> Known Issues:
>
> 1. Validation runs repeatedly on every recovery pass
>
> Except for the CRC validation pass.
>
> Pass 1 needs to validate all the transaction/checkpoint structures
> as we walk the entire active journal to find cancellation items. We
> also need to validate buffer and quotaoff items as they are recorded
> in cancelation tables.
>
> Pass 2 readahead needs items that are read ahead to be validated
> sufficiently to ensure the location being read from disk is likely
> to be OK.
>
> Pass 2 needs to fully validate all the items being recovered, before
> they are recovered.
>
> Some of the item recovery also reformats the items being recovered;
> things like 32bit vs 64bit incore structure differences are being
> resolved at item validation time so they don't need to be handled
> differently by validation or recovery code. This means that
> validation needs to run on those items on every pass that they will
> have something run against them. This needs more thought; inodes are
> the main issue here, and largely they are only parsed in pass 2.
>
> Hence we might be able to split up validation into pass-1 + pass-2
> variants. pass-1 needs to validate the number and size of regions
> matches the format header to ensure checkpoint decoding is always
> valid. pass-2 can then do the full item validation.
>
>
> 2. Geometry validation versus growfs and shrink
>
> This is an extension of issue 1, in that validation occurs before
> replay.  The geometry items validate against is the geometry in
> effect at the start of recovery. A geometry change only takes effect
> when the primary superblock buffer is replayed, which happens during
> transaction recovery in the second pass, not during checkpoint
> region decoding.
>
> A growfs operation logs the superblock geometry change ahead of any
> metadata that uses the new geometry. A shrink also logs the
> superblock geometry change after relevant internal metadata has been
> updated and/or invalidated. Hence if the superblock geometry changes
> during recovery, item validation at region decode time will fail to
> validate geometry-based fields correctly.
>
> This affects any item that carries a type that encodes geometry
> information, such as inode numbers, disk addresses, and extents,
> including the realtime variants.  Structural validation that does
> not depend on geometry is unaffected.
>
> As the geometry change only takes effect during transaction
> recovery, any validation that depends on it must run after the
> superblock buffer has been replayed.
>
> This causes issues for readahead validation, which decodes
> addresses and submits IO, potentially for addresses outside the
> range of the initial superblock geometry. Readahead silently
> discards reads beyond the end of the filesystem, but we shouldn't
> issue them in the first place.
>
> Even in pass 2, the checkpoint where the geometry change is
> recorded cannot be validated until recovery even though items in the
> checkpoint are correctly ordered either side of the change.
>
> Hence it is likely that we need two layers of item validation for
> pass 2 - the decode time validation of everything except disk
> addresses, and recovery time validation of addresses. This will
> order all disk address based validation correctly against
> grow/shrink operations.
>
> 3. fold ->complete() into ->validate_item()
>
> The xlog_recover_item_ops ->complete() callback was added early on,
> when it was not entirely clear how item validation would end up
> looking. In the end, it is used by only one special item type:
> the transaction header.
>
> ->validate_item() already runs on every item at that same point, so
> ->complete() probably should be folded into it. ->validate_item()
> would perform the header copy and signal that the item is consumed,
> removing the need for ->complete() altogether.

Hi Dave,

While soak testing this series I hit a case where the new decode-time
buffer bounds validation turns the growfs geometry problem (known
issue in the cover letter) into a hard log mount failure after a
crash during growfs.

For context: I am still getting familiar with the log recovery code,
so I may have misunderstood something here - please correct me if
that is the case.

Test environment
----------------

- Series: log-verification-2 branch (v2, 59 patches) on 7.4-rc2
- aarch64, CONFIG_XFS_DEBUG=3Dy, CONFIG_XFS_ASSERT_FATAL not set
- xfstests from git (d07dca7, 2026-10-12)
- xfs/609 run in a loop:
  growfs under fsstress, crash via shutdown, cycle mount to replay

Observation
-----------

During the crash/recovery cycles of xfs/609, log recovery
fails and the mount is refused:

  XFS (loop1): Starting recovery (logdev: internal)
  XFS (loop1): BUF: bad buffer block 0x3e801 length 1 recovered.
  00000000: 3c 12 02 00 00 28 01 00 01 e8 03 00 00 00 00 00  <....(........=
..
  00000010: 01 00 00 00 01 00 00 00                          ........
  XFS (loop1): Internal error xlog_recover_complete_region (-117) at
line 2411 of file fs/xfs/xfs_log_recover.c.  Caller
xlog_recover_add_to_trans+0x120/0x2c0 [xfs]
  XFS (loop1): Corruption detected. Unmount and run xfs_repair
  XFS (loop1): log mount/recovery failed: error -117
  XFS (loop1): log mount failed

  Call trace:
   show_stack+0x20/0x40 (C)
   dump_stack_lvl+0x88/0xb8
   dump_stack+0x18/0x30
   xfs_corruption_error+0xcc/0xe0 [xfs]
   xlog_recover_complete_region+0x114/0x270 [xfs]
   xlog_recover_add_to_trans+0x120/0x2c0 [xfs]
   xlog_recovery_process_trans+0x118/0x1a8 [xfs]
   xlog_recover_process_ophdr+0xa8/0x118 [xfs]
   xlog_recover_process_data+0xa4/0x190 [xfs]
   xlog_recover_process+0xfc/0x1d8 [xfs]
   xlog_do_recovery_pass+0x2d4/0x778 [xfs]
   xlog_do_log_recovery+0x70/0x100 [xfs]
   xlog_do_recover+0x38/0x170 [xfs]
   xlog_recover+0x114/0x208 [xfs]
   xfs_log_mount+0x10c/0x2b0 [xfs]
   xfs_mountfs+0x3ec/0xcb8 [xfs]
   xfs_fs_fill_super+0x454/0xa88 [xfs]
   get_tree_bdev_flags+0x148/0x1f8
   get_tree_bdev+0x1c/0x30
   xfs_fs_get_tree+0x20/0x40 [xfs]
   vfs_get_tree+0x30/0x100
   vfs_cmd_create+0x58/0xe0
   __do_sys_fsconfig+0x2ac/0x550
   __arm64_sys_fsconfig+0x28/0x58
   invoke_syscall.constprop.0+0x9c/0x108
   el0_svc_common.constprop.0+0x40/0xe8
   do_el0_svc+0x24/0x38
   el0_svc+0x40/0x198
   el0t_64_sync_handler+0xa0/0xe8
   el0t_64_sync+0x1b0/0x1b8

This reproduced on every run: xfs/609 iterations across three
runs of the test rotation failed, each within seconds of its first
crash/recovery cycle, with multiple mount-failure reports per run
captured in the kernel log. Note this covers the non-rt growfs path
only.

Analysis
--------

The rejection comes from the device bounds check in
xlog_recover_buf_validate_item():

        if (blf->blf_blkno < 0 ||
            blf->blf_blkno >=3D eofs ||
            blf->blf_blkno + blf->blf_len < blf->blf_blkno ||
            blf->blf_blkno + blf->blf_len > eofs) {
                xfs_warn(log->l_mp,
                        "BUF: bad buffer block 0x%llx length %u recovered."=
,
                        blf->blf_blkno, blf->blf_len);
                return -EFSCORRUPTED;
        }

where eofs is log->l_mp->m_ddev_targp->bt_nr_sectors, i.e. the
geometry in effect at region decode time, before the logged
superblock update has been replayed.

The numbers line up exactly with the grow boundary:

- xfs/609 mkfs's the scratch fs with -dsize=3D125m: 125 MiB is
  256000 sectors (0x3e800)
- the rejected buffer is blf_blkno =3D 0x3e801, blf_len =3D 1: the
  first sector past the initial EOF, i.e. the start of the region
  added by the grow that was in flight when the crash hit

So the sequence is: growfs logs the superblock geometry change
followed by metadata for the new region; the crash happens before
the new primary superblock reaches disk; at recovery the kernel
mounts with the old 125 MiB geometry, decodes the journal, and the
new bounds check rejects the BUF item for the newly grown region
because it lies beyond the pre-recovery eofs. Recovery aborts with
EFSCORRUPTED and the filesystem cannot be mounted at all.

Impact and question
-------------------

The user-visible impact: a crash that occurs while a growfs is in
flight leaves the filesystem unmountable. Recovery aborts with
EFSCORRUPTED on a journal that previous kernels replay cleanly, and
the only recovery path is xfs_repair. IOWs, the new
validation converts a routine crash during growfs into a filesystem
that cannot be mounted.

My understanding is that this problem is already mentioned in the
design doc as an "open problem", under "Geometry changes during
recovery" in xfs-log-recovery-validation-design.rst,
which notes that recovery of a geometry change "can therefore fail
validation on items that are valid". The rt btree fork root
validation avoids this with a conservative bound; the BUF device
bounds check has no equivalent relaxation, and that is the check this
reproducer hits.

So my question here: is this failure mode acceptable for the
current state of the series, given it is a documented open problem?
Or should the geometry-dependent checks (BUF block bounds check)
be deferred to replay time or given conservative
bounds until the general geometry problem is solved? The concern is
that xfs/609-style growfs workloads crashing mid-grow would leave
filesystems unmountable in the field.

FWIW, the rest of the validation held up well under
the same soak: thousands of crash/recovery cycles of generic/475 and
generic/648 on this kernel(with x86 and arm64) produced no false
positives, no asserts,
and no failed recoveries outside the growfs case above.

I am still reviewing the patches and testing the changes. I will follow up =
if
anything else comes up, and if there are configs you would
like me to try, please let me know.

Thanks,
Ravi

>
>
> Changelog:
>
> Version 2:
> - New patch: fix the off-by-one rt rmap btree maximum level checks in
>   the root loader, block verifier and inode repair, allowing an empty
>   level zero root before growfs adds the first realtime volume.
> - New patch: allow an empty level zero rt refcount btree root before
>   growfs adds the first realtime volume, and make inode repair use the
>   same root level rules as the loader.
> - New patch: recompute m_rtbtree_maxlevels wherever growfs recomputes
>   the rt btree maximum heights.
> - New patch: re-derive the mount features and recompute the rt btree
>   maximum heights when the primary superblock is replayed, and abort
>   recovery if it adds a realtime volume without a realtime device.
> - New patch: move the post-recovery superblock re-read out of log
>   recovery into the mount code, and reinitialise the mount geometry
>   state derived from it after a dirty log has been recovered.
> - New patch: apply the mount's in-core superblock updates after the
>   post-recovery superblock re-read so they are not discarded on mounts
>   that recover the log.
> - Metadata btree root validation now uses the same root level and record
>   count rules as the runtime loaders, accepting the empty level zero
>   root growfs creates before the first realtime volume, and gates each
>   root on the btree feature.
> - New patch: reject logged btree fork roots whose compact on-disk form
>   does not fit within the inode fork, matching the runtime root
>   loaders.
> - New patch: fix the bmap btree maximum height calculation to include
>   the inode root level, change the bmap btree root level checks to
>   match, and keep the legacy calculation only for the minimum log
>   size.
> - New patch: check the remount max_atomic_write reservation against the
>   largest reservation the current log can hold, instead of running the
>   minimum log size calculation on a live filesystem
> - New patch: recompute the transaction reservations after growfs changes
>   the rt btree heights, keeping a configured atomic ioend reservation
> - check for a missing realtime device before updating the in-core
>   superblock during superblock recovery, so a failed mount does not free
>   rtgroups that were never created
> - update the mount features before setting up new rtgroups during
>   superblock recovery, so the first rtgroup excludes the realtime
>   superblock
> - recompute the realtime extent size geometry when recovering a
>   superblock change
> - recompute the realtime extent size geometry when reinitialising the
>   filesystem geometry after log recovery
> - compute the minimum log size attr reservation with the legacy bmap
>   btree height, so the bmap btree height fix does not change the minimum
>   log size, and set up the legacy btree heights for the whole minimum
>   log size calculation
> - new patch: skip group indexes with no instantiated group when freeing
>   groups, so teardown after a failed growfs or growfs recovery does not
>   dereference a NULL group
> - document that full item validation bounds the realtime btree inode
>   fork root level by the largest height any geometry allows until the
>   recovery geometry problem is solved
> - bound logged realtime btree inode fork root levels by the largest
>   height any geometry allows, so recovery of a growfs that adds the
>   first realtime volume is not rejected against the pre-recovery
>   geometry
> - noted the pre-existing growfs vs max_atomic_write remount race in the
>   trans resv recalc patch header and comment
> - added a Fixes tag to the rt geometry superblock recovery patch
> - Restored the XMI ->validate_region()/->validate_item() wiring and
>   commit handler cleanup that were dropped from the mapping exchange
>   intent patch when v1 was rebased.
> - Fail recovery when a commit record arrives while a log item is still
>   being assembled, instead of silently dropping the incomplete item.
> - The unmount record check during the head and tail scan no longer fails
>   the mount: a record that fails validation leaves the log dirty for
>   head verification and recovery, validation there is quiet, and the
>   unmount magic is accepted in either byte order.
> - Zero the buffers allocated for EFI and EFD host format conversion so
>   structure padding is not left uninitialised.
> - Check the logged dquot buffer offset against the location fixed by the
>   dquot ID, and bound the dqblk within the cluster buffer without
>   arithmetic that can wrap on 32-bit.
> - Zero the buffer allocated for inode log format host conversion so the
>   padding field is not left uninitialised.
> - Check the logged inode buffer block and offset against the location
>   fixed by the inode number for all inode chunk geometries, and bound
>   the inode within the cluster buffer.
> - Report bad logged extent records against the validated format header
>   inode number rather than reading di_ino, which is beyond the end of a
>   V2 log dinode.
> - Buffer item validation now accepts an unknown buffer type on non-CRC
>   filesystems, rejects a non-cancelled buffer with no dirty regions, and
>   the header notes that split page-boundary regions are no longer
>   accepted.
> - The redundant buffer replay checks patch header now notes that the
>   removed handling for split page-boundary regions is rejected by
>   validation.
> - Only read the dquot buffer data region after checking the item has
>   exactly two regions.
> - Logged bmap btree root validation now bounds the root level at one
>   less than the corrected maximum height, matching the root loader.
> - rebased onto v7.4-rc1; __xfs_inode_fork_size() uses the new
>   XFS_FORKOFF_TO_B() conversion macro
> - rewrote the headers of the documentation and transaction header
>   refactoring patches to remove stale AI prompt tags and add Assisted-by
>   and Signed-off-by tags
> - rewrote the log recovery validation design document to describe the
>   implemented four layer design and the open growfs geometry problem,
>   removed the implementation plan, and folded all later doc changes into
>   the doc patch
> - reject a zero length op header that opens any region other than the
>   checkpoint transaction header, or that completes a region
> - fail recovery with -EFSCORRUPTED on an unmount record inside an open
>   checkpoint instead of warning and discarding the checkpoint
> - dropped the redundant host format size comparison from the EFI region
>   length check
> - use SHUTDOWN_LOG_IO_ERROR for the unmount record op header length
>   check shutdown so it does not force the log and deadlock against the
>   CIL push that called it
> - corrected the design doc commit message (four layers, no
>   implementation plan)
> - design doc: quota off regions must be 160 or 88 bytes with valid quota
>   off flags, and inode/dquot buffers may be logged without their type
>   flag
> - quota off recovery now accepts the 160 and 88 byte regions that v5.14
>   kernels logged, and checks the quota off flags
> - buffer item recovery accepts inode and dquot buffers logged without
>   their type flag (V4 inode allocation, online repair), and the repair
>   code explains why it doesn't set the flag
> - dquot buffer recovery comment and commit message account for online
>   repair logging dquot buffers without the type flag
>
> Version 1:
>
> - Initial version.
> - https://lore.kernel.org/linux-xfs/20261013060204.3138690-1-dgc@kernel.o=
rg/
> - https://git.kernel.org/pub/scm/linux/kernel/git/dgc/linux-xfs.git log-v=
erification-1
>
>
> Commits:
> 45b1d70066c7   xfs: set the unmount record operation header length
> f1199ef01d51   xfs: fix the rt rmap btree maximum level checks
> b42451a39759   xfs: allow an empty rt refcount btree root before the rt v=
olume exists
> 0bc1f0d3a14d   xfs: recompute the rt btree maxlevels when growfs changes =
them
> 1051b2bb4bbd   xfs: recompute the transaction reservations after growfs
> 01eb31903a63   xfs: skip missing groups when freeing them
> 8a62f4b00eac   xfs: update the rt geometry when recovering a superblock c=
hange
> 7216d4a64759   xfs: reinitialise the filesystem geometry after log recove=
ry
> afaf768b097a   xfs: apply mount superblock updates after log recovery
> ed3fc2f8a765   xfs: check the atomic write reservation against the curren=
t log size
> 298f54b2ce69   xfs: fix the bmap btree maximum height calculation
> b03a3941bad5   xfs: add log recovery item validation design document
> bc1fea813fb1   xfs: lift transaction header parsing out of the region ass=
embly
> a20a7f77bd02   xfs: track transaction header decode state explicitly
> 1347f4fe9f5a   xfs: track the log item being rebuilt with an explicit poi=
nter
> fb996aa82b19   xfs: complete log items explicitly during recovery
> 1296a786754f   xfs: add log item validation infrastructure to log recover=
y
> 250789ccb8c2   xfs: recover the transaction header as a validated item ty=
pe
> 0673f7673082   xfs: factor out xlog_recover_validate_ophdr()
> edeb9a121555   xfs: validate operation header length and alignment during=
 recovery
> 4baf15d9e2b9   xfs: validate the operation header padding during recovery
> 7e57a8976e19   xfs: validate the operation header flags during recovery
> 55c3a57b62f6   xfs: enforce zero length control records during recovery
> 8cf887589d89   xfs: validate the unmount record during recovery
> 73ea77f87940   xfs: handle zero length continuation op headers during rec=
overy
> bedc12862c52   xfs: bound the assembled region size during recovery
> 13c7907b8278   xfs: dump the corrupt region when log item validation fail=
s
> 1fb1b54316f9   xfs: validate inode create and quota off log items during =
recovery
> cd26dbdbe15b   xfs: validate extent free log items during recovery
> 9daa54c92774   xfs: validate and convert extent free intents during recov=
ery
> b8519bbce522   xfs: validate and convert extent free done items during re=
covery
> c5b15f11306c   xfs: validate rmap update intents during recovery
> 09207a252d5a   xfs: validate rmap update done items during recovery
> 518a2de12579   xfs: validate refcount update intents during recovery
> f281914d5bc3   xfs: validate refcount update done items during recovery
> 6bdd8d8b39ae   xfs: validate bmap update intents during recovery
> 89f9f006ca26   xfs: validate bmap update done items during recovery
> b9237a533bb1   xfs: validate mapping exchange intents during recovery
> 371b3d5b8955   xfs: validate mapping exchange done items during recovery
> 2def519ac4b5   xfs: validate dquot items during recovery
> 905a22386578   xfs: validate attr done items during recovery
> d6446ad17c86   xfs: validate attr intents during recovery
> e83627742991   xfs: convert inode items to host format during recovery
> 88ad40085e34   xfs: allow xfs_imap() to map without an inode btree lookup
> c5e34f4114f2   xfs: validate the inode item format header during recovery
> 99fdd487b959   xfs: validate the logged inode core during recovery
> a4e13d066360   xfs: validate the logged inode forks during recovery
> c911386a0470   xfs: validate logged local fork contents during recovery
> 0a931c845ded   xfs: validate logged extent fork contents during recovery
> f5a8d1d9ddf3   xfs: allow a long format btree root to be checked without =
a cursor
> 0a1a37173833   xfs: validate logged btree fork roots during recovery
> 6a8381aee121   xfs: validate logged metadata btree fork roots during reco=
very
> 391dd3bf9056   xfs: check logged btree fork roots fit in the inode fork d=
uring recovery
> 0caea84f2127   xfs: validate buffer item region count during recovery
> 93759056d8d4   xfs: validate buffer item regions during recovery
> dec0ab7ab4f5   xfs: validate the whole buffer item during recovery
> 70209b185ac5   xfs: remove redundant buffer checks from recovery replay
> 99549fb7954f   xfs: fail recovery on a buffer type mismatch
> 0d3a450a0106   xfs: validate logged dquot buffers during recovery
>
> Diffstat:
>  Documentation/filesystems/xfs/index.rst                              |  =
  1 +-
>  Documentation/filesystems/xfs/xfs-log-recovery-validation-design.rst |  =
672 ++++-
>  fs/xfs/libxfs/xfs_bmap.c                                             |  =
 96 +-
>  fs/xfs/libxfs/xfs_bmap.h                                             |  =
 10 +-
>  fs/xfs/libxfs/xfs_bmap_btree.c                                       |  =
  2 +-
>  fs/xfs/libxfs/xfs_btree.c                                            |  =
 50 +-
>  fs/xfs/libxfs/xfs_btree.h                                            |  =
  4 +-
>  fs/xfs/libxfs/xfs_dquot_buf.c                                        |  =
 64 +-
>  fs/xfs/libxfs/xfs_format.h                                           |  =
  8 +-
>  fs/xfs/libxfs/xfs_group.c                                            |  =
  9 +-
>  fs/xfs/libxfs/xfs_ialloc.c                                           |  =
  7 +-
>  fs/xfs/libxfs/xfs_inode_buf.c                                        |  =
 19 +-
>  fs/xfs/libxfs/xfs_inode_buf.h                                        |  =
  2 +-
>  fs/xfs/libxfs/xfs_inode_fork.c                                       |  =
 27 +-
>  fs/xfs/libxfs/xfs_log_format.h                                       |  =
  8 +-
>  fs/xfs/libxfs/xfs_log_recover.h                                      |  =
 64 +-
>  fs/xfs/libxfs/xfs_log_rlimit.c                                       |  =
111 +-
>  fs/xfs/libxfs/xfs_quota_defs.h                                       |  =
  2 +-
>  fs/xfs/libxfs/xfs_rtrefcount_btree.c                                 |  =
 27 +-
>  fs/xfs/libxfs/xfs_rtrmap_btree.c                                     |  =
 29 +-
>  fs/xfs/libxfs/xfs_shared.h                                           |  =
  1 +-
>  fs/xfs/libxfs/xfs_trans_resv.c                                       |  =
 72 +-
>  fs/xfs/libxfs/xfs_trans_resv.h                                       |  =
  1 +-
>  fs/xfs/scrub/inode_repair.c                                          |  =
 44 +-
>  fs/xfs/scrub/quota_repair.c                                          |  =
  7 +-
>  fs/xfs/xfs_attr_item.c                                               |  =
283 +-
>  fs/xfs/xfs_bmap_item.c                                               |  =
109 +-
>  fs/xfs/xfs_buf_item_recover.c                                        |  =
422 ++-
>  fs/xfs/xfs_dquot_item_recover.c                                      |  =
157 +-
>  fs/xfs/xfs_exchmaps_item.c                                           |  =
 96 +-
>  fs/xfs/xfs_extfree_item.c                                            |  =
367 +-
>  fs/xfs/xfs_fsops.c                                                   |  =
  7 +-
>  fs/xfs/xfs_icache.h                                                  |  =
  2 +-
>  fs/xfs/xfs_icreate_item.c                                            |  =
 18 +-
>  fs/xfs/xfs_inode.h                                                   |  =
 43 +-
>  fs/xfs/xfs_inode_item_recover.c                                      | 1=
089 ++++++-
>  fs/xfs/xfs_log.c                                                     |  =
 16 +-
>  fs/xfs/xfs_log_recover.c                                             |  =
857 ++++--
>  fs/xfs/xfs_mount.c                                                   |  =
139 +-
>  fs/xfs/xfs_mount.h                                                   |  =
  9 +-
>  fs/xfs/xfs_refcount_item.c                                           |  =
163 +-
>  fs/xfs/xfs_rmap_item.c                                               |  =
163 +-
>  fs/xfs/xfs_rtalloc.c                                                 |  =
 15 +-
>  fs/xfs/xfs_trace.h                                                   |  =
 34 +-
>  44 files changed, 4340 insertions(+), 986 deletions(-)
>
