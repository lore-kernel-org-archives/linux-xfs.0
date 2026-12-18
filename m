Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593373;
	b=2rTidc6DAuxRBS9XoXmqpEzSRe2Ohu4YUCSZ1QPq1cH8QLoEW196BuZVvGy3H+BWbubP
	 3CgYUsH74UdRN/juN8XDXV1K4qgOJ7myuunHvrgQ741VbYP/u6Ip6kw8QNfWEl86IHrYN
	 2c+ddTyGQvmMffzLRY/ExBReM+Vs7gamVIrXQdryTXC/HPb9OWaXO/nAiv2jNPhElASR6
	 qu1hkBU7jIfgy+hBE6FCuui+e1jSrQG2n3jkqrVUbbi4uUmCU9LJnalz4ZtYJSywMSI+p
	 1OY1fSrjXU3qDOvuTbdGCrmmOn6fhO2CicnfgG64ge1O4SnYda7vrJD31SohUwVQ4Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593373;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=oP/jeopXdmoQIn47iKzvNjk0ukouKOlqMqfqiZf+1Fk=;
	b=YL6YeaPBqGRTs0ioAPoitFZPU4JhC8bhyFld5OHRBo2lZ3BvN2cqV8nzzmVvdpgEL+T6
	 IdzvOy6RQCWaVOzrBg9bDncTS5SUzrtdPYND5bLcHDsH1mxrPgiizEtVREjcMUzXam5PY
	 sFpKnktisfgYp/kXr3lmE/qBDmfbPuMx5cW5STr1I/W0LX+icUgQbYDnLOOXqYRGvmQ+t
	 Fhij0KaQf5IVBuXleRty+8amNZuYQcON7sNLaGu7y1yzKYdFj/Qy9jtknVI96Wp0IQ8nZ
	 p1U0rI/jcY8PmLYwYvhDK/uz9mFyH5nrFZLzQMhuzLxhHji+ASOXC1FeR6vo73rtO7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hDc8giFo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GglNSfY1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE76606A334
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 11:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE76606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hDc8giFo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GglNSfY1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797593371;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oP/jeopXdmoQIn47iKzvNjk0ukouKOlqMqfqiZf+1Fk=;
	b=hDc8giFojAg6w6rGOdFXIEkkRYYsSCaqa0fZbKrSmV6POTpRmrDhc9U9CgSuxIYd0jDcDY
	URDA/NSGEpGXnEhytviI/YH22R0VcinriFFWdP3r+Gjq4EyK566vbkNYpkfbf/O2y8ZpIN
	Jx5DRda+PQwPnAbYaz/Ky8aYopYR/lg=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-275-gnfHZMoJMm6SVeigz8sPjg-1; Fri, 18 Dec 2026 11:29:29 +0000
X-MC-Unique: gnfHZMoJMm6SVeigz8sPjg-1
X-Mimecast-MFC-AGG-ID: gnfHZMoJMm6SVeigz8sPjg_1797593367
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c56be92aaabso55805366b.0
        for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 03:29:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593367; cv=none;
        d=google.com; s=arc-20260327;
        b=qjxEQgxNuNQaTNsuwWhrExr8mgiGsq6NESCw64dlhRdntM9WCztjL2cmPuMLwIG29Q
         Fq3cR1mQbGQxCNzhzq0OJKV8UNgV+J9KCbNCHI+7WlHemHaEb4nRqzmN2V+MRGgRDcCl
         adOsEyAinUpOp6NjP3HcujUmKoth7Se4eeWITmdz2RWA1J/QekqejY2Gf/Yz6MfoIH5c
         NzvLebcdobjxAZschXA/R5uzRqcl/2Q3G8qkc/658gN8lmthSOoZM0hKv01mssfjInb3
         KFUZIpASaQpqE7XL0K3TtLdVCaEWXr+1HXNznSF13Z0RUKROUK3+8XtHgBR37nZJuYlp
         mO3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oP/jeopXdmoQIn47iKzvNjk0ukouKOlqMqfqiZf+1Fk=;
        fh=Gi5TAmnB4UP+6D7CSrJNWYxX3c6I/kehwlHavkZNLvo=;
        b=elzo/N1JqUgjJiWa0n6TVTYCkP16+jeyU6NqUb5d6b6/8f14ldqUjk3I6CAHMsbazh
         ceXj0UUGGQ5FJUoIjM5ZR9v2XfmMP5lWN8h0yMHZ82WOXGozWvn3axRXjx1dRjwXFSXa
         PHJG2pNDuxSP4g06eJ3OBOGpYdZWpBKXThwygoUIDOo1oGjI5M/TVodLkhYjYXXJxP8o
         9Rfds24428hK216K95PPD2Sf2LBHg+RPfkGJipjqzE4aac6G83Fa/pRmzNs9DEgZWKhG
         gxciA7JG0EgnOwkhyG/xGx6CneVIzXXn272gTUyZ+wqlFrtPzNjkQ21G5Jw222VGvUOP
         LP0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797593367; x=1798198167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oP/jeopXdmoQIn47iKzvNjk0ukouKOlqMqfqiZf+1Fk=;
        b=GglNSfY1pzX0LTlYy2vHYBsMkkHld0kZ64TTZIKSJkLww9T1+I3NhSWXhwZPilBQb8
         OpGW3CscNlWe8SZDS7YJknftZpJVMk/yHZR4WnZT+iUMYcOdtAJ7W9VjbjfQwB+uRgPR
         BQlWxMEZTQ2VBfmjpQT3LAwdHoPERMQRfD9S3ljDC3TojrLaGxONkw3ndqW6AyYxTAPY
         +/taSZFjIBPN0o2/i4nviLufOcW4HNZXgSklAah0+p5ubcbvY1qCfk4vsccDesppq6/s
         SIDJbz4Ypikmw+1t9UgPfSgzTOrDt+YPpQrpjQQk0Brg00aNaHt7QbcTi/4qZqV3nOAU
         +lRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593367; x=1798198167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oP/jeopXdmoQIn47iKzvNjk0ukouKOlqMqfqiZf+1Fk=;
        b=ocZaQaMVe8wFJY9YFcdoIVV8rBP/nbs+JDX0s1PADPOM2wM98/QPUAgFTc90M1tnMK
         awv9lriDNCBUYembCnZmgNeiupUywfrjs/84mgMy6zCyEyb4WwiLVN4/pKvrp21Uclvf
         vNms4B+jFzC2EZKDDfAg73gC94aNF1TMT77VfEZr+eRFZhLCH5P44ibUlaYH8UiScjBe
         ondUn3V3h+wcgxANQp7BSP8mq0DVqecGX0l8b8fI3POulRvzBrIeZF4CzJUwkaZvoMXA
         faVMrfN69e/6YG4NwRWU/9/a2oDJj5VK5x+IGnFb0dOPvN8Yiu73vdvf5Wu2+uU7gH3d
         SWHg==
X-Forwarded-Encrypted: i=1; AL+hErEn0EM6DBVzQgzQUSFX9fXQTYgjt5+XLAGdldBZFOIQH3mcZQwrAVO61tAdDlRk7BXZHBKn59+gieM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSXbZT0MmDj4sCD8qxbKgG63BfNYUW73r2QvHxzLZt4xm9tcGD
	h6VBbcL7pVlj86NMaGuM0jamMcXmLXzPQmCOhYiHY44wwUkxENxFYaUX93c1YyBORVGaNPWvXG0
	pv42jwHNE8Ye3tE75Tmeg+iRe6M3WcgC2KqlhdJlJbG2q/YjtoFq0sBdXIuMJKgd+uNV2EzoPD/
	SRY+TkO0jTPKbwthfv33vEkemfCTuqqaKWcv16
X-Gm-Gg: AZFdTZea7INKBtAba/UVWQdR4shwwMJ0FuYrc74fWcjfQtpKQT929+OTARSWTvHwfaE
	OWGPsi13xP/4DvXUrBWHj/rveLQJGA9SG+OlKoplugO03/jHoddTopPCg163kVeiAJURDliptyp
	wVUxNziktxy0byzoEOrpC7ij+dc7AfuxOCJyk9wocebq0QmrNqh6+71ExgOFKleIhaGbsFhOL3W
	S8LfLM1DN02OSxUmtOZbHtAxH2Zc2WhQYpYUMvhMetvT0cXkLR6vC8H3P2OUQ//Y83KeUZmsGsV
	qEq79oXymg==
X-Received: by 2002:a17:907:60d0:b0:c55:678c:5cf0 with SMTP id a640c23a62f3a-c56a36dec65mr339414166b.13.1797593366433;
        Fri, 18 Dec 2026 03:29:26 -0800 (PST)
X-Received: by 2002:a17:907:60d0:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c56a36dec65mr339411366b.13.1797593365727; Fri, 18 Dec 2026
 03:29:25 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116231707.3625263-1-dgc@kernel.org> <20261116231707.3625263-25-dgc@kernel.org>
 <CAF-d4OsUzAaSTGhaM2WpEm4ULZ6W++wua-WiZp47q+9tJtex2Q@mail.gmail.com> <ayPxqxMPIxFqAwrQ@bfoster>
In-Reply-To: <ayPxqxMPIxFqAwrQ@bfoster>
From: Ravi Singh <ravising@redhat.com>
Date: Fri, 18 Dec 2026 16:59:13 +0530
X-Gm-Features: Aa3M54ql_5XgilIn7XuTrbuPU4iUiqA2gddemycCkPp6-fbhRkp0kBCLUUW5hsA
Message-ID: <CAF-d4OsNXyxkqe0ytd5tF6YFfMjAMvJuinGJncBpBqBjqAgA9Q@mail.gmail.com>
Subject: Re: [PATCH 24/59] xfs: validate the unmount record during recovery
To: Brian Foster <bfoster@redhat.com>
Cc: Dave Chinner <dgc@kernel.org>, linux-xfs@vger.kernel.org, cem@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:59=E2=80=AFPM Brian Foster <bfoster@redhat.com> w=
rote:
>
> On Thu, Dec 17, 2026 at 04:26:05PM +0530, Ravi Singh wrote:
> > On Tue, Nov 17, 2026 at 4:47=E2=80=AFAM Dave Chinner <dgc@kernel.org> w=
rote:
> > >
> > > The unmount record is the only record the log writes itself rather th=
an
> > > through a transaction. The log item processing loop skips it, so its =
contents
> > > were never validated on recovery. A clean unmount is detected by insp=
ecting it
> > > during the head and tail scan, which trusted the operation header fla=
gs
> > > without validating the header first.
> > >
> > > Add xlog_recover_validate_unmount_record() to check the record is wri=
tten by
> > > the log, is the expected length, and carries the expected magic and z=
eroed
> > > padding. Call it from the operation header validation.
> > >
> > > The head and tail scan now validates the operation header before trus=
ting its
> > > flags. That scan runs before torn writes have been trimmed from the h=
ead of the
> > > log, so an invalid record there is not treated as corruption. The log=
 is only
> > > considered clean if the record is a valid unmount record. Otherwise t=
he log is
> > > treated as dirty, and head verification and recovery deal with the re=
cord. The
> >
> > I may be misreading this, but I have a case where that last part does
> > not appear to hold - the log seems to be declared clean and nothing
> > deals with the record. Please correct me if I've got the flow wrong.
> >
> > A single corrupted field (h_len or h_size) in the FIRST log record afte=
r an
> > unmount record causes mount to declare the log CLEAN and silently disca=
rd
> > ALL records written since the last clean unmount =E2=80=94 including re=
cords that
> > are fully valid. Mount succeeds, no error is returned, and after unmoun=
t
> > the loss is permanent and invisible to xfs_repair.
> >
>
> I haven't had a chance to dig into this series yet, so apologies if I'm
> missing context, but reading this made me curious if this applies to
> mainline as well..
>
> > Root Cause:
> > -----------------
> > 1. xlog_find_head() walks backwards looking for a record whose
> >    (hblks + BTOBB(h_len)) lands exactly on the head candidate. A record
> >    whose h_len/h_size is inconsistent is skipped WITHOUT any CRC
> >    verification, and the head is silently moved back to the end of the
> >    last structurally consistent record =E2=80=94 which after any clean =
unmount
> >    is the unmount record.
> >
> > 2. xlog_find_tail() runs xlog_check_unmount_rec() a SECOND time after
> >    torn-write truncation moves the head. If the last good record is the
> >    unmount record and the truncated head coincides with its end (the
> >    normal case for the first record of a session), the log is declared
> >    clean: recovery is skipped and tail=3D=3Dhead, so everything between=
 the
> >    unmount record and the original head is discarded.
> >
> > Steps to reproduce:
> > --------------------------
> > Corrupting h_len in the first checkpoint record after an
> > unmount record is enough to reproduce this:
> >
> > 1.  fallocate -l 2g demo-dirty.img
> >      mkfs.xfs -f -l size=3D64m demo-dirty.img
> >      LOOP=3D$(losetup -f --show demo-dirty.img)
> >      mount -t xfs "$LOOP" /mnt/x
> >       mkdir /mnt/x/session
> >      for i in $(seq 1 50); do echo "data $i" > /mnt/x/session/f$i;
> > done
> >      xfs_io -x -c "shutdown -f" /mnt/x
> >      LOGSTART=3D$(xfs_db -r -c "sb 0" -c "print logstart" "$LOOP" | awk
> > '{print $NF}')
> >      umount /mnt/x
> >      losetup -d "$LOOP"
> >
> >  2. cp demo-dirty.img demo-control.img
> >      cp demo-dirty.img demo-mut.img
> >
> >  3. Mount copy one (without h_len correuption):
> >      LOOP=3D$(losetup -f --show demo-control.img)
> >      mount -t xfs "$LOOP" /mnt/x
> >      ls /mnt/x/session | wc -l        #50, dmesg shows
> > "Starting/Ending recovery"
> >      umount /mnt/x && losetup -d "$LOOP"
> >
> >  4. Induce the corruption in copy two: change h_len (the 4-byte payload
> >     length field at offset 12 of the record header) - halve it - in the
> >     first record whose h_num_logops > 1; that is the checkpoint, the
> >     preceding unmount record has nops =3D=3D 1. Leave the CRC stale (do=
 not
> >     recompute it). Exactly one byte of the image changes.
> >
> > LOOP=3D$(losetup -f --show demo-mut.img)
> > LOGSTART=3D$(xfs_db -r -c "sb 0" -c "print logstart" "$LOOP" | awk '{pr=
int $NF}')
> >
> > python3 - "$LOGSTART" "$LOOP" <<'EOF'
> > import struct, sys
> > base =3D (int(sys.argv[1]) - 1) * 4096
> > f =3D open(sys.argv[2], 'r+b')
> > f.seek(base); data =3D f.read(65536)
> > off =3D None
> > for blk in range(0, len(data)-512, 512):
> >     if struct.unpack_from(">I", data, blk)[0] =3D=3D 0xFEEDBABE:
> >         nops, =3D struct.unpack_from(">I", data, blk+40)
> >         if nops > 1:
> >             off =3D blk; break
> > old, =3D struct.unpack_from(">I", data, off+12)
> > f.seek(base + off + 12)
> > f.write(struct.pack(">I", old // 2))
> > print(f"h_len {old} -> {old//2}")
> > > EOF
> >
> >  5. Mount copy two:
> >      LOOP=3D$(losetup -f --show demo-mut.img)
> >      mount -t xfs "$LOOP" /mnt/x; echo "rc=3D$?" #all 50 files are gone
> >
> >  6. xfs_repair -n: clean. The loss appears permanent and invisible.
> >
> > I've reproduced this identically on vanilla 7.4-rc2 and with the series
> > applied, so I believe it is pre-existing upstream rather than something
> > the series introduced - I'm flagging it here because it seems to sit in
> > the seam this patch is closing, and because the new comment states an
> > invariant that (as far as I can tell) doesn't hold.
> >
>
> ... which apparently it does. The reason I ask is because this kinda
> sorta sounds like expected behavior. I.e. if we mount a clean fs, start
> logging and then crash and burn before writing out a full checkpoint,
> then the next log recovery really has nothing to do. In theory the
> filesystem should be coherent because nothing can write back until the
> log items are unpinned by log completion.
>
Agreed for a genuine torn write, and I want to be careful about what
I'm reporting,
because the torn write policy itself is not the problem. The comment above
xlog_verify_head() documents the guess - "can't always be certain that
CRC verification failure is due to a torn write vs. an unrelated
corruption... treat failures in this range as torn writes as a matter of
policy" - and guessing "torn" within the bounded window is fine. If the
crash happens before a checkpoint is fully written, dropping it is
correct and there is nothing to replay.

My scenario is different, though: the checkpoint WAS fully written before
the crash (fsync/log force completed), and the corruption is after the
fact.

  1. Single checkpoint after the unmount record, with that
     checkpoint's length field (h_len) corrupted: the head scan
     discards the record based on that field alone - no CRC is ever
     computed - and the mount reports a clean log. Is this expected?

  2. Two checkpoints after the unmount record, with only the first
     checkpoint's length field (h_len) corrupted: the corruption is
     detected and the head is truncated, but the log is then declared
     clean - recovery is skipped entirely and a clean unmount is
     recorded, even though the filesystem never had one.

Both are reproducible with a one-byte change to a dirty image, and I ran
a controlled experiment for each.

Experiment 1: no CRC verification at all.
------------------------------------------------------
  Log: [ unmount record ][ checkpoint: 50 files ]  (no unmount record
  after it, session exists only in the log) then crash

  Corrupt the checkpoint's length field(h_len) - halve it, CRC left stale -
  and mount the corrupted image:

 Log: [ unmount record ][ (CORRUPTED)checkpoint: 50 files ]

    XFS (...): Ending clean mount

  No torn write message, no error. 50 files gone, mount reports a clean
  log, xfs_repair -n clean afterwards.

  The length field is used to work out where the record ends. When the
  numbers no longer add up((start + hblks + h_len =E2=89=A0 end of log), th=
e
head scan skips the record
  silently and moves the end-of-log marker back to the unmount record. The =
clean
  check then answers yes, and the CRC pass never runs.

  I expected the log to be treated as dirty - a CRC error, at worst a
failed mount.
  What actually happens: no CRC check at all. The record is dropped on
arithmetic alone, the
  log is reported clean, and nothing is printed.

Experiment 2: corruption detected, log still declared clean.
---------------------------------------------------------------------------=
-----

  Log: [ unmount record ][ c1: file A, fsynced ][ c2: file B fsynced ]

  Crash, then corrupt only c1's length field(i.e header h_len):

   Log: [ unmount record ][ (CORRUPTED) c1: file A, fsynced ][ c2:
file B, fsynced ]

    control image mount:   recovery runs, A and B both present
    corrupted image mount: "Torn write (CRC failure) detected ... Truncatin=
g
                     head" followed by "Ending clean mount";
                     A and B both gone; xfs_repair -n clean

  Here the detection works - the bad record is found and reported. The
  head is truncated to the start of the bad record, which happens to be
  the end of the unmount record, and the clean check is re-run with the
  moved head: yes, clean. So a detected corruption ends as a clean
  mount.

  B is the part that can't be explained by the torn write policy. B's
  record was never touched, its CRC verifies, and B's fsync() returned
  before the crash. I might be wrong,but a genuine torn write cannot
lose B: a torn write
  only damages the record being written at the instant of the crash,
  and anything fsynced earlier sits below that point. The policy drops
  records on the theory that they were never finished; here the theory
  is factually false for both c1 (complete before the crash, damaged
  after) and c2 (complete, undamaged).

Reproducer for experiment 2:
----------------------------------------
cd /tmp && mkdir -p /mnt/x && losetup -D 2>/dev/null && rm -f demo*.img
fallocate -l 2g demo-dirty.img && mkfs.xfs -f -l size=3D64m
demo-dirty.img >/dev/null
LOOP=3D$(losetup -f --show demo-dirty.img) && mount -t xfs "$LOOP" /mnt/x

echo "AAA" > /mnt/x/A
xfs_io -c "fsync" /mnt/x/A        # -> checkpoint c1
echo "BBB" > /mnt/x/B
xfs_io -c "fsync" /mnt/x/B        # -> checkpoint c2
xfs_io -x -c "shutdown -f" /mnt/x

LOGSTART=3D$(xfs_db -r -c "sb 0" -c "print logstart" "$LOOP" | awk '{print =
$NF}')
umount /mnt/x && losetup -d "$LOOP"
cp demo-dirty.img demo-control.img && cp demo-dirty.img demo-mut.img
echo "=3D=3D=3D dirty image ready (LOGSTART=3D$LOGSTART) =3D=3D=3D"

# --- show record layout: expect [unmount][c1: A][c2: B] ---
LOOP=3D$(losetup -f --show demo-dirty.img)
python3 - "$LOGSTART" "$LOOP" <<'EOF'
import struct, sys
base =3D (int(sys.argv[1]) - 1) * 4096
f =3D open(sys.argv[2], "rb"); f.seek(base); buf =3D f.read(262144)
for blk in range(0, len(buf)-512, 512):
    if struct.unpack_from(">I", buf, blk)[0] =3D=3D 0xFEEDBABE:
        hlen, =3D struct.unpack_from(">I", buf, blk+12)
        nops, =3D struct.unpack_from(">I", buf, blk+40)
        if hlen:
            print(f"  rec blk {blk//512:3d}  h_len=3D{hlen:6d}  nops=3D{nop=
s}")
EOF
losetup -d "$LOOP"

# --- CONTROL: mount untouched copy ---
LOOP=3D$(losetup -f --show demo-control.img)
dmesg -C
mount -t xfs "$LOOP" /mnt/x
echo "=3D=3D=3D CONTROL: A=3D$(cat /mnt/x/A 2>/dev/null || echo LOST)  B=3D=
$(cat
/mnt/x/B 2>/dev/null || echo LOST) =3D=3D=3D"
dmesg | grep -E "recovery|clean mount" | sed 's/^/  /'
umount /mnt/x && losetup -d "$LOOP"

# --- POKE: halve h_len of the first checkpoint (c1) only ---
LOOP=3D$(losetup -f --show demo-mut.img)
python3 - "$LOGSTART" "$LOOP" <<'EOF'
import struct, sys
base =3D (int(sys.argv[1]) - 1) * 4096
f =3D open(sys.argv[2], "r+b")
f.seek(base); data =3D f.read(65536)
off =3D None
for blk in range(0, len(data)-512, 512):
    if struct.unpack_from(">I", data, blk)[0] =3D=3D 0xFEEDBABE:
        nops, =3D struct.unpack_from(">I", data, blk+40)
        if nops > 1:
            off =3D blk; break
assert off is not None, "checkpoint record not found"
old, =3D struct.unpack_from(">I", data, off+12)
f.seek(base + off + 12)
f.write(struct.pack(">I", old // 2))
print(f"=3D=3D=3D POKE: c1 (A's record) h_len {old} -> {old//2} =3D=3D=3D")
EOF
losetup -d "$LOOP"

# --- MUTATED: mount the corrupted copy ---
LOOP=3D$(losetup -f --show demo-mut.img)
dmesg -C
mount -t xfs "$LOOP" /mnt/x; echo "=3D=3D=3D MUTATED: mount rc=3D$? =3D=3D=
=3D"
echo "=3D=3D=3D MUTATED: A=3D$(cat /mnt/x/A 2>/dev/null || echo LOST)  B=3D=
$(cat
/mnt/x/B 2>/dev/null || echo LOST) =3D=3D=3D"
dmesg | grep -iE "xfs" | grep -v "Mounting V5" | sed 's/^/  /'
umount /mnt/x
xfs_repair -n "$LOOP" 2>&1 | tail -1 | sed 's/^/  repair: /'
losetup -d "$LOOP"

> I'm also curious if this is something explicitly reproduced by our log
> crc error injection mechanism that was added for the crc checking bits
> (i.e. xfs/141)..? For example, is it roughly equivalent to if we inject
> a bad log record right off the bat. If not, it might be worth seeing if
> we can enhance that test coverage.
>
Yes - for experiment 2, whose corrupted record fails its CRC check the
same way an injected bad CRC would: even then the mount reports a clean
log and all data is lost. Experiment 1 is the exception: no CRC failure
ever occurs there.

 AFAIK xfs/141 does not hit this because of its log layout. fsstress
 runs long enough that there are always earlier checkpoints between
 the injected record and the old unmount record, so when the head is
 cut back it lands on a checkpoint, the log stays dirty, and recovery
 runs. A small variant - mount a clean fs, write a little data, then
 inject the bad record - would create the same layout as my test and
 hit exactly this case.

xfs/141's layout:   [ unmount ][ c1 ][ c2 ][ c3 ][c4][ BAD record ]
- truncation lands on end of c4, not the unmount record
- log stays dirty --> recovery runs
- test passes

first record written after a fresh, clean mount:  [ unmount ][ BAD record ]=
[c2]
- truncation lands on the unmount record's end
- log declared CLEAN
- everything lost, silently-ish

Can this type of corruption happen on real system, or am I just not
doing the right thing here? If it can happen in practice, I am happy
to add the variant to xfs/141.

> But finally, can you clarify the problem being described here? Is it
> just that the log is treated as "clean" when technically the prior mount
> had an non-clean unmount, and that is setting off alarm bells? Or is
> there a functional problem somewhere in terms of mount/recovery or

  no. To me the fsync case is the functional part - an fsynced file in an
  untouched, CRC-valid record is silently lost because of corruption in
  an earlier record, and nothing afterwards can detect that it happened.

> corruption? Or perhaps are you saying that this series takes something
> that would have resulted in a torn write crc error (but not a mount
> failure due to existing at the head of the log) and presented it as a
> clean log/mount?

  the two-checkpoint experiment above is literally that - the corrupted
  record fails its CRC check, the failure is detected and reported, and
  the mount still ends with "Ending clean mount". But it is not
  something the series changed - vanilla 7.4-rc2 behaves identically in
  every variant I tested, so it is pre-existing.

   I raised it here because this series is exactly about deciding which
   records to accept or reject during recovery - and because
   I had assumed recovery would replay valid checkpoints regardless of
   where the corrupt one sat, which the fsync case above shows it does
   not. That seems the functional problem to me.

  The part I now believe is genuinely debatable is only the dropping
  itself: discarding everything after the first bad record is the
  documented policy, later records may depend on earlier ones, and
  xfs_repair -L loses the same files. What I am questioning is the
  outcome being reported as a clean log with a clean unmount recorded,
  rather than as a corruption event.

I hope this clarifies what I was trying to describe - if I have still
not framed the problem correctly, or if I am missing context on why
the current behaviour is intentional, please let me know and I will go
back and re-test.

Thanks,
Ravi

> Brian
>
> > I might be wrong about the fix,
> > but before declaring the log clean on a moved or truncated head, verify=
 the
> > records being skipped: either CRC-check them, require that no record
> > headers exist between the unmount record and the original head, or chec=
k
> > cycle-stamp coverage (a record whose claimed range is fully stamped wit=
h
> > its own cycle was completely written, so a length/CRC inconsistency is
> > corruption, not a torn write)-  though there may be history here I'm no=
t
> > aware of.
> >
> > Thanks,
> > Ravi
> >
> > > scan validates quietly, as a record that is not an unmount record is =
expected
> > > there.
> > >
> > > A clean log can be mounted on a host of either endianness. The unmoun=
t record
> > > magic is written in host byte order, so both byte orders are accepted=
.
> > >
> > > The unmount record length was incorrectly written as zero for a perio=
d of time.
> > > A zero length record has no payload to check, so accept it with a war=
ning so
> > > that filesystems written by those kernels still recover.
> > >
> > > Assisted-by: LLM
> > > Signed-off-by: Dave Chinner <dgc@kernel.org>
> > > ---
> > >  fs/xfs/xfs_log_recover.c | 144 +++++++++++++++++++++++++++++++++----=
--
> > >  1 file changed, 123 insertions(+), 21 deletions(-)
> > >
> > > diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> > > index bb3e23c20069..0c7788345cd3 100644
> > > --- a/fs/xfs/xfs_log_recover.c
> > > +++ b/fs/xfs/xfs_log_recover.c
> > > @@ -42,6 +42,8 @@ xlog_clear_stale_blocks(
> > >  STATIC int
> > >  xlog_do_recovery_pass(
> > >          struct xlog *, xfs_daddr_t, xfs_daddr_t, int, xfs_daddr_t *)=
;
> > > +STATIC struct xlog_op_header *
> > > +xlog_recover_validate_ophdr(struct xlog *log, char *dp, char *end, b=
ool quiet);
> > >
> > >  /*
> > >   * Sector aligned buffer routines for buffer create/read/write/acces=
s
> > > @@ -1169,8 +1171,18 @@ xlog_check_unmount_rec(
> > >                 if (error)
> > >                         return error;
> > >
> > > -               op_head =3D (struct xlog_op_header *)offset;
> > > -               if (op_head->oh_flags & XLOG_UNMOUNT_TRANS) {
> > > +               /*
> > > +                * The log has not been checked for torn writes yet, =
so this
> > > +                * record cannot be trusted until its ophdr has been =
validated.
> > > +                * Only a valid unmount record makes the log clean. A=
nything else
> > > +                * is not an error here: the log is treated as dirty,=
 and head
> > > +                * verification and recovery deal with the record.
> > > +                */
> > > +               op_head =3D xlog_recover_validate_ophdr(log, offset,
> > > +                               offset + BBSIZE, true);
> > > +               if (IS_ERR(op_head))
> > > +                       return 0;
> > > +               if (op_head->oh_flags =3D=3D XLOG_UNMOUNT_TRANS) {
> > >                         /*
> > >                          * Set tail and last sync so that newly writt=
en log
> > >                          * records will point recovery to after the c=
urrent
> > > @@ -2583,9 +2595,11 @@ xlog_recovery_process_trans(
> > >
> > >         /* unexpected flag values */
> > >         case XLOG_UNMOUNT_TRANS:
> > > -               /* just skip trans */
> > > -               xfs_warn(log->l_mp, "%s: Unmount LR", __func__);
> > > -               freeit =3D true;
> > > +               /* An unmount record never belongs to a checkpoint. *=
/
> > > +               xfs_warn(log->l_mp,
> > > +                       "%s: unmount record in transaction 0x%x",
> > > +                       __func__, trans->r_log_tid);
> > > +               error =3D -EFSCORRUPTED;
> > >                 break;
> > >         case XLOG_START_TRANS:
> > >         default:
> > > @@ -2649,6 +2663,72 @@ xlog_recover_ophdr_to_trans(
> > >         return NULL;
> > >  }
> > >
> > > +/*
> > > + * Validate an unmount record. The unmount record is the only record=
 written by
> > > + * the log itself rather than by a transaction, and the log item pro=
cessing loop
> > > + * skips it, so it can only be validated here. It is a single fixed =
size region,
> > > + * written by the log with the XFS_LOG clientid, containing an unmou=
nt format
> > > + * structure with a known magic number and zeroed padding.
> > > + *
> > > + * The ophdr has already been validated, so oh_len is known to be wi=
thin the
> > > + * record. The unmount format length was incorrectly written for a p=
eriod of
> > > + * time as zero rather than the region length. Such a record has no =
payload to
> > > + * read, so accept it with a warning and stop, so that filesystems w=
ritten by
> > > + * those kernels still recover. That warning is always emitted, as t=
he record
> > > + * is accepted. @quiet suppresses only the warnings for a rejected r=
ecord.
> > > + */
> > > +STATIC int
> > > +xlog_recover_validate_unmount_record(
> > > +       struct xlog                     *log,
> > > +       struct xlog_op_header           *ohead,
> > > +       bool                            quiet)
> > > +{
> > > +       struct xfs_unmount_log_format   *ulf;
> > > +       unsigned int                    len =3D be32_to_cpu(ohead->oh=
_len);
> > > +
> > > +       if (ohead->oh_clientid !=3D XFS_LOG) {
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: bad unmount clientid=
 0x%x",
> > > +                               __func__, ohead->oh_clientid);
> > > +               return -EFSCORRUPTED;
> > > +       }
> > > +
> > > +       if (len =3D=3D 0) {
> > > +               xfs_warn(log->l_mp,
> > > +                       "%s: zero length unmount record recovered.", =
__func__);
> > > +               return 0;
> > > +       }
> > > +
> > > +       if (len !=3D sizeof(*ulf)) {
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: bad unmount record l=
ength 0x%x",
> > > +                               __func__, len);
> > > +               return -EFSCORRUPTED;
> > > +       }
> > > +
> > > +       /*
> > > +        * The magic number is written in host byte order, and a clea=
n log can be
> > > +        * mounted on a host of either endianness, so accept both byt=
e orders.
> > > +        */
> > > +       ulf =3D (struct xfs_unmount_log_format *)(ohead + 1);
> > > +       if (ulf->magic !=3D XLOG_UNMOUNT_TYPE &&
> > > +           ulf->magic !=3D swab16(XLOG_UNMOUNT_TYPE)) {
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp,
> > > +                               "%s: bad unmount magic 0x%x, expected=
 0x%x",
> > > +                               __func__, ulf->magic, XLOG_UNMOUNT_TY=
PE);
> > > +               return -EFSCORRUPTED;
> > > +       }
> > > +
> > > +       if (ulf->pad1 !=3D 0 || ulf->pad2 !=3D 0) {
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: bad unmount padding"=
, __func__);
> > > +               return -EFSCORRUPTED;
> > > +       }
> > > +
> > > +       return 0;
> > > +}
> > > +
> > >  /*
> > >   * Decode and validate an operation header from the journal. dp poin=
ts at the
> > >   * ophdr within the log record and end is the end of the record data=
. The ophdr
> > > @@ -2656,16 +2736,21 @@ xlog_recover_ophdr_to_trans(
> > >   * so decode the header in place and check its fields for known valu=
es and
> > >   * obvious corruption here, in one place, before anything acts on th=
em.
> > >   *
> > > + * A caller probing for a record that may legitimately not be there =
sets @quiet
> > > + * to suppress the warnings for an ophdr that fails validation.
> > > + *
> > >   * Returns the validated ophdr, or an ERR_PTR() on corruption.
> > >   */
> > >  STATIC struct xlog_op_header *
> > >  xlog_recover_validate_ophdr(
> > >         struct xlog             *log,
> > >         char                    *dp,
> > > -       char                    *end)
> > > +       char                    *end,
> > > +       bool                    quiet)
> > >  {
> > >         struct xlog_op_header   *ohead;
> > >         unsigned int            len;
> > > +       int                     error;
> > >
> > >         /*
> > >          * All log regions are 32 bit aligned, so the ophdr must be t=
oo. A
> > > @@ -2673,13 +2758,15 @@ xlog_recover_validate_ophdr(
> > >          * the on-disk layout.
> > >          */
> > >         if (dp !=3D PTR_ALIGN(dp, sizeof(uint32_t))) {
> > > -               xfs_warn(log->l_mp, "%s: unaligned op header", __func=
__);
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: unaligned op header"=
, __func__);
> > >                 return ERR_PTR(-EFSCORRUPTED);
> > >         }
> > >
> > >         /* The ophdr itself must fit within the record. */
> > >         if (dp + sizeof(*ohead) > end) {
> > > -               xfs_warn(log->l_mp, "%s: op header overrun", __func__=
);
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: op header overrun", =
__func__);
> > >                 return ERR_PTR(-EFSCORRUPTED);
> > >         }
> > >
> > > @@ -2689,7 +2776,9 @@ xlog_recover_validate_ophdr(
> > >
> > >         /* Check the ophdr contains all the data it is supposed to co=
ntain. */
> > >         if (dp + len > end) {
> > > -               xfs_warn(log->l_mp, "%s: bad length 0x%x", __func__, =
len);
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: bad length 0x%x", __=
func__,
> > > +                               len);
> > >                 return ERR_PTR(-EFSCORRUPTED);
> > >         }
> > >
> > > @@ -2698,7 +2787,9 @@ xlog_recover_validate_ophdr(
> > >          * misaligned length desyncs the walk over the ophdrs in the =
record.
> > >          */
> > >         if (!IS_ALIGNED(len, sizeof(uint32_t))) {
> > > -               xfs_warn(log->l_mp, "%s: unaligned length 0x%x", __fu=
nc__, len);
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: unaligned length 0x%=
x",
> > > +                               __func__, len);
> > >                 return ERR_PTR(-EFSCORRUPTED);
> > >         }
> > >
> > > @@ -2711,22 +2802,26 @@ xlog_recover_validate_ophdr(
> > >          */
> > >         BUILD_BUG_ON(XFS_XATTR_SIZE_MAX > XFS_MAX_BLOCKSIZE);
> > >         if (len > XFS_MAX_BLOCKSIZE) {
> > > -               xfs_warn(log->l_mp, "%s: length 0x%x too large", __fu=
nc__, len);
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: length 0x%x too larg=
e",
> > > +                               __func__, len);
> > >                 return ERR_PTR(-EFSCORRUPTED);
> > >         }
> > >
> > >         /* Do we understand who wrote this op? */
> > >         if (ohead->oh_clientid !=3D XFS_TRANSACTION &&
> > >             ohead->oh_clientid !=3D XFS_LOG) {
> > > -               xfs_warn(log->l_mp, "%s: bad clientid 0x%x",
> > > -                       __func__, ohead->oh_clientid);
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: bad clientid 0x%x",
> > > +                               __func__, ohead->oh_clientid);
> > >                 return ERR_PTR(-EFSCORRUPTED);
> > >         }
> > >
> > >         /* The padding is always written as zero. */
> > >         if (ohead->oh_res2 !=3D 0) {
> > > -               xfs_warn(log->l_mp, "%s: bad padding 0x%x",
> > > -                       __func__, ohead->oh_res2);
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: bad padding 0x%x",
> > > +                               __func__, ohead->oh_res2);
> > >                 return ERR_PTR(-EFSCORRUPTED);
> > >         }
> > >
> > > @@ -2744,20 +2839,27 @@ xlog_recover_validate_ophdr(
> > >                  * no data of their own.
> > >                  */
> > >                 if (len !=3D 0) {
> > > -                       xfs_warn(log->l_mp, "%s: bad control record l=
ength 0x%x",
> > > -                               __func__, len);
> > > +                       if (!quiet)
> > > +                               xfs_warn(log->l_mp,
> > > +                                       "%s: bad control record lengt=
h 0x%x",
> > > +                                       __func__, len);
> > >                         return ERR_PTR(-EFSCORRUPTED);
> > >                 }
> > >                 break;
> > > +       case XLOG_UNMOUNT_TRANS:
> > > +               error =3D xlog_recover_validate_unmount_record(log, o=
head, quiet);
> > > +               if (error)
> > > +                       return ERR_PTR(error);
> > > +               break;
> > >         case 0:
> > >         case XLOG_CONTINUE_TRANS:
> > >         case XLOG_WAS_CONT_TRANS | XLOG_CONTINUE_TRANS:
> > >         case XLOG_WAS_CONT_TRANS | XLOG_END_TRANS:
> > > -       case XLOG_UNMOUNT_TRANS:
> > >                 break;
> > >         default:
> > > -               xfs_warn(log->l_mp, "%s: bad flags 0x%x",
> > > -                       __func__, ohead->oh_flags);
> > > +               if (!quiet)
> > > +                       xfs_warn(log->l_mp, "%s: bad flags 0x%x",
> > > +                               __func__, ohead->oh_flags);
> > >                 return ERR_PTR(-EFSCORRUPTED);
> > >         }
> > >
> > > @@ -2779,7 +2881,7 @@ xlog_recover_process_ophdr(
> > >         unsigned int            len;
> > >         int                     error;
> > >
> > > -       ohead =3D xlog_recover_validate_ophdr(log, dp, end);
> > > +       ohead =3D xlog_recover_validate_ophdr(log, dp, end, false);
> > >         if (IS_ERR(ohead))
> > >                 return PTR_ERR(ohead);
> > >
> > > --
> > > 2.55.0
> > >
> > >
> >
>
