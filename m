Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517749;
	b=OabEr2gd/J6XMD0kU8VfAOeYU3DeR9iDF5H5gRvOzrzdT/oG6LCv5CW6fBv/FNa7x5/g
	 kZ0YLMI5Z7V3ijhEjgJpwVDQzwpxi/gXS7LQ+DSYAIHgdWLlmWUfPrWedcw/uuNWVBvo5
	 Bb7BIQFOtnYNON4cQEinXOWAMqlp9L6/dkuLbrEax5qPEdvl/ChmpNaxn55b9/fcYy/XD
	 V5OKcIVurWHop5w3W2eLZUUc/Jro0JlbW2dCe+Kv2y36hO1H8R2ydBDVgwVWPLY7iSsOQ
	 RmvNNI5X3Qmpr1oaLWf2cycvDKY/suYyiK8J019oABTVceBu3j0053SXXeEK/N5FcSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517749;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Scanned-By;
	bh=PiuLTLQhjwomoKUXC1WT77ME50xFgeq3oEXhRXRsVNM=;
	b=jELcQ7BAf27+dJjkT7xoYvo8NFYTT93LPnm/naJsW+l1+SMdX+3V35XYcolDWJq5fB0b
	 fCXFn3WAQ09x2kEAOvEl+TJcdGGbef3V9WKHa89NHgrAXsysQlWnB5AOcexQcpPDY20Ni
	 L5orMxBPMt7k43LQ+6Y9oGnnCn1fbykIrux1j8DG5RJCtwSI/2YyOugcYgQI7M4cq1uiw
	 zW9sR+kDFHdi677qLYxJUJLXLlaVAvIAjXBRapE/MQd6A5kgbkgHh2CJqsGC0KVJE0d89
	 quS88owoP80HEej6GjbqTQGKzZNqFrSthkgyjaQRWwvcEMyztszDkHbAif1gZGRHcig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VQ0RMC2N;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1CC606A31D
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 14:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VQ0RMC2N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797517747;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PiuLTLQhjwomoKUXC1WT77ME50xFgeq3oEXhRXRsVNM=;
	b=VQ0RMC2NzabFkrDeTUQyptgaIbMzjbk7wESfzrVQhWUyXvQIt+/UIxUyU6j2ce7O2YVTp7
	MtKuqOguVMQ0S79i+nVfK9yUZIA3UfthG8BJavzN5Sc9R+HJ4dE7Q5qnDV6tCk08oi1tuv
	xJywDOSqO5hisW5wQJwhy9sPS6Fplws=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-592-MGck45LqPcKgMjksTtrfJQ-1; Thu,
 17 Dec 2026 14:29:03 +0000
X-MC-Unique: MGck45LqPcKgMjksTtrfJQ-1
X-Mimecast-MFC-AGG-ID: MGck45LqPcKgMjksTtrfJQ_1797517742
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CD12C180047B;
	Thu, 17 Dec 2026 14:29:02 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E93D53001449;
	Thu, 17 Dec 2026 14:29:01 +0000 (UTC)
Date: Thu, 17 Dec 2026 09:28:59 -0500
From: Brian Foster <bfoster@redhat.com>
To: Ravi Singh <ravising@redhat.com>
Cc: Dave Chinner <dgc@kernel.org>, linux-xfs@vger.kernel.org,
	cem@kernel.org
Subject: Re: [PATCH 24/59] xfs: validate the unmount record during recovery
Message-ID: <ayPxqxMPIxFqAwrQ@bfoster>
References: <20261116231707.3625263-1-dgc@kernel.org>
 <20261116231707.3625263-25-dgc@kernel.org>
 <CAF-d4OsUzAaSTGhaM2WpEm4ULZ6W++wua-WiZp47q+9tJtex2Q@mail.gmail.com>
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
In-Reply-To: <CAF-d4OsUzAaSTGhaM2WpEm4ULZ6W++wua-WiZp47q+9tJtex2Q@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On Thu, Dec 17, 2026 at 04:26:05PM +0530, Ravi Singh wrote:
> On Tue, Nov 17, 2026 at 4:47 AM Dave Chinner <dgc@kernel.org> wrote:
> >
> > The unmount record is the only record the log writes itself rather than
> > through a transaction. The log item processing loop skips it, so its contents
> > were never validated on recovery. A clean unmount is detected by inspecting it
> > during the head and tail scan, which trusted the operation header flags
> > without validating the header first.
> >
> > Add xlog_recover_validate_unmount_record() to check the record is written by
> > the log, is the expected length, and carries the expected magic and zeroed
> > padding. Call it from the operation header validation.
> >
> > The head and tail scan now validates the operation header before trusting its
> > flags. That scan runs before torn writes have been trimmed from the head of the
> > log, so an invalid record there is not treated as corruption. The log is only
> > considered clean if the record is a valid unmount record. Otherwise the log is
> > treated as dirty, and head verification and recovery deal with the record. The
> 
> I may be misreading this, but I have a case where that last part does
> not appear to hold - the log seems to be declared clean and nothing
> deals with the record. Please correct me if I've got the flow wrong.
> 
> A single corrupted field (h_len or h_size) in the FIRST log record after an
> unmount record causes mount to declare the log CLEAN and silently discard
> ALL records written since the last clean unmount — including records that
> are fully valid. Mount succeeds, no error is returned, and after unmount
> the loss is permanent and invisible to xfs_repair.
> 

I haven't had a chance to dig into this series yet, so apologies if I'm
missing context, but reading this made me curious if this applies to
mainline as well..

> Root Cause:
> -----------------
> 1. xlog_find_head() walks backwards looking for a record whose
>    (hblks + BTOBB(h_len)) lands exactly on the head candidate. A record
>    whose h_len/h_size is inconsistent is skipped WITHOUT any CRC
>    verification, and the head is silently moved back to the end of the
>    last structurally consistent record — which after any clean unmount
>    is the unmount record.
> 
> 2. xlog_find_tail() runs xlog_check_unmount_rec() a SECOND time after
>    torn-write truncation moves the head. If the last good record is the
>    unmount record and the truncated head coincides with its end (the
>    normal case for the first record of a session), the log is declared
>    clean: recovery is skipped and tail==head, so everything between the
>    unmount record and the original head is discarded.
> 
> Steps to reproduce:
> --------------------------
> Corrupting h_len in the first checkpoint record after an
> unmount record is enough to reproduce this:
> 
> 1.  fallocate -l 2g demo-dirty.img
>      mkfs.xfs -f -l size=64m demo-dirty.img
>      LOOP=$(losetup -f --show demo-dirty.img)
>      mount -t xfs "$LOOP" /mnt/x
>       mkdir /mnt/x/session
>      for i in $(seq 1 50); do echo "data $i" > /mnt/x/session/f$i;
> done
>      xfs_io -x -c "shutdown -f" /mnt/x
>      LOGSTART=$(xfs_db -r -c "sb 0" -c "print logstart" "$LOOP" | awk
> '{print $NF}')
>      umount /mnt/x
>      losetup -d "$LOOP"
> 
>  2. cp demo-dirty.img demo-control.img
>      cp demo-dirty.img demo-mut.img
> 
>  3. Mount copy one (without h_len correuption):
>      LOOP=$(losetup -f --show demo-control.img)
>      mount -t xfs "$LOOP" /mnt/x
>      ls /mnt/x/session | wc -l        #50, dmesg shows
> "Starting/Ending recovery"
>      umount /mnt/x && losetup -d "$LOOP"
> 
>  4. Induce the corruption in copy two: change h_len (the 4-byte payload
>     length field at offset 12 of the record header) - halve it - in the
>     first record whose h_num_logops > 1; that is the checkpoint, the
>     preceding unmount record has nops == 1. Leave the CRC stale (do not
>     recompute it). Exactly one byte of the image changes.
> 
> LOOP=$(losetup -f --show demo-mut.img)
> LOGSTART=$(xfs_db -r -c "sb 0" -c "print logstart" "$LOOP" | awk '{print $NF}')
> 
> python3 - "$LOGSTART" "$LOOP" <<'EOF'
> import struct, sys
> base = (int(sys.argv[1]) - 1) * 4096
> f = open(sys.argv[2], 'r+b')
> f.seek(base); data = f.read(65536)
> off = None
> for blk in range(0, len(data)-512, 512):
>     if struct.unpack_from(">I", data, blk)[0] == 0xFEEDBABE:
>         nops, = struct.unpack_from(">I", data, blk+40)
>         if nops > 1:
>             off = blk; break
> old, = struct.unpack_from(">I", data, off+12)
> f.seek(base + off + 12)
> f.write(struct.pack(">I", old // 2))
> print(f"h_len {old} -> {old//2}")
> > EOF
> 
>  5. Mount copy two:
>      LOOP=$(losetup -f --show demo-mut.img)
>      mount -t xfs "$LOOP" /mnt/x; echo "rc=$?" #all 50 files are gone
> 
>  6. xfs_repair -n: clean. The loss appears permanent and invisible.
> 
> I've reproduced this identically on vanilla 7.4-rc2 and with the series
> applied, so I believe it is pre-existing upstream rather than something
> the series introduced - I'm flagging it here because it seems to sit in
> the seam this patch is closing, and because the new comment states an
> invariant that (as far as I can tell) doesn't hold.
> 

... which apparently it does. The reason I ask is because this kinda
sorta sounds like expected behavior. I.e. if we mount a clean fs, start
logging and then crash and burn before writing out a full checkpoint,
then the next log recovery really has nothing to do. In theory the
filesystem should be coherent because nothing can write back until the
log items are unpinned by log completion.

I'm also curious if this is something explicitly reproduced by our log
crc error injection mechanism that was added for the crc checking bits
(i.e. xfs/141)..? For example, is it roughly equivalent to if we inject
a bad log record right off the bat. If not, it might be worth seeing if
we can enhance that test coverage.

But finally, can you clarify the problem being described here? Is it
just that the log is treated as "clean" when technically the prior mount
had an non-clean unmount, and that is setting off alarm bells? Or is
there a functional problem somewhere in terms of mount/recovery or
corruption? Or perhaps are you saying that this series takes something
that would have resulted in a torn write crc error (but not a mount
failure due to existing at the head of the log) and presented it as a
clean log/mount?

Brian

> I might be wrong about the fix,
> but before declaring the log clean on a moved or truncated head, verify the
> records being skipped: either CRC-check them, require that no record
> headers exist between the unmount record and the original head, or check
> cycle-stamp coverage (a record whose claimed range is fully stamped with
> its own cycle was completely written, so a length/CRC inconsistency is
> corruption, not a torn write)-  though there may be history here I'm not
> aware of.
> 
> Thanks,
> Ravi
> 
> > scan validates quietly, as a record that is not an unmount record is expected
> > there.
> >
> > A clean log can be mounted on a host of either endianness. The unmount record
> > magic is written in host byte order, so both byte orders are accepted.
> >
> > The unmount record length was incorrectly written as zero for a period of time.
> > A zero length record has no payload to check, so accept it with a warning so
> > that filesystems written by those kernels still recover.
> >
> > Assisted-by: LLM
> > Signed-off-by: Dave Chinner <dgc@kernel.org>
> > ---
> >  fs/xfs/xfs_log_recover.c | 144 +++++++++++++++++++++++++++++++++------
> >  1 file changed, 123 insertions(+), 21 deletions(-)
> >
> > diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> > index bb3e23c20069..0c7788345cd3 100644
> > --- a/fs/xfs/xfs_log_recover.c
> > +++ b/fs/xfs/xfs_log_recover.c
> > @@ -42,6 +42,8 @@ xlog_clear_stale_blocks(
> >  STATIC int
> >  xlog_do_recovery_pass(
> >          struct xlog *, xfs_daddr_t, xfs_daddr_t, int, xfs_daddr_t *);
> > +STATIC struct xlog_op_header *
> > +xlog_recover_validate_ophdr(struct xlog *log, char *dp, char *end, bool quiet);
> >
> >  /*
> >   * Sector aligned buffer routines for buffer create/read/write/access
> > @@ -1169,8 +1171,18 @@ xlog_check_unmount_rec(
> >                 if (error)
> >                         return error;
> >
> > -               op_head = (struct xlog_op_header *)offset;
> > -               if (op_head->oh_flags & XLOG_UNMOUNT_TRANS) {
> > +               /*
> > +                * The log has not been checked for torn writes yet, so this
> > +                * record cannot be trusted until its ophdr has been validated.
> > +                * Only a valid unmount record makes the log clean. Anything else
> > +                * is not an error here: the log is treated as dirty, and head
> > +                * verification and recovery deal with the record.
> > +                */
> > +               op_head = xlog_recover_validate_ophdr(log, offset,
> > +                               offset + BBSIZE, true);
> > +               if (IS_ERR(op_head))
> > +                       return 0;
> > +               if (op_head->oh_flags == XLOG_UNMOUNT_TRANS) {
> >                         /*
> >                          * Set tail and last sync so that newly written log
> >                          * records will point recovery to after the current
> > @@ -2583,9 +2595,11 @@ xlog_recovery_process_trans(
> >
> >         /* unexpected flag values */
> >         case XLOG_UNMOUNT_TRANS:
> > -               /* just skip trans */
> > -               xfs_warn(log->l_mp, "%s: Unmount LR", __func__);
> > -               freeit = true;
> > +               /* An unmount record never belongs to a checkpoint. */
> > +               xfs_warn(log->l_mp,
> > +                       "%s: unmount record in transaction 0x%x",
> > +                       __func__, trans->r_log_tid);
> > +               error = -EFSCORRUPTED;
> >                 break;
> >         case XLOG_START_TRANS:
> >         default:
> > @@ -2649,6 +2663,72 @@ xlog_recover_ophdr_to_trans(
> >         return NULL;
> >  }
> >
> > +/*
> > + * Validate an unmount record. The unmount record is the only record written by
> > + * the log itself rather than by a transaction, and the log item processing loop
> > + * skips it, so it can only be validated here. It is a single fixed size region,
> > + * written by the log with the XFS_LOG clientid, containing an unmount format
> > + * structure with a known magic number and zeroed padding.
> > + *
> > + * The ophdr has already been validated, so oh_len is known to be within the
> > + * record. The unmount format length was incorrectly written for a period of
> > + * time as zero rather than the region length. Such a record has no payload to
> > + * read, so accept it with a warning and stop, so that filesystems written by
> > + * those kernels still recover. That warning is always emitted, as the record
> > + * is accepted. @quiet suppresses only the warnings for a rejected record.
> > + */
> > +STATIC int
> > +xlog_recover_validate_unmount_record(
> > +       struct xlog                     *log,
> > +       struct xlog_op_header           *ohead,
> > +       bool                            quiet)
> > +{
> > +       struct xfs_unmount_log_format   *ulf;
> > +       unsigned int                    len = be32_to_cpu(ohead->oh_len);
> > +
> > +       if (ohead->oh_clientid != XFS_LOG) {
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: bad unmount clientid 0x%x",
> > +                               __func__, ohead->oh_clientid);
> > +               return -EFSCORRUPTED;
> > +       }
> > +
> > +       if (len == 0) {
> > +               xfs_warn(log->l_mp,
> > +                       "%s: zero length unmount record recovered.", __func__);
> > +               return 0;
> > +       }
> > +
> > +       if (len != sizeof(*ulf)) {
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: bad unmount record length 0x%x",
> > +                               __func__, len);
> > +               return -EFSCORRUPTED;
> > +       }
> > +
> > +       /*
> > +        * The magic number is written in host byte order, and a clean log can be
> > +        * mounted on a host of either endianness, so accept both byte orders.
> > +        */
> > +       ulf = (struct xfs_unmount_log_format *)(ohead + 1);
> > +       if (ulf->magic != XLOG_UNMOUNT_TYPE &&
> > +           ulf->magic != swab16(XLOG_UNMOUNT_TYPE)) {
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp,
> > +                               "%s: bad unmount magic 0x%x, expected 0x%x",
> > +                               __func__, ulf->magic, XLOG_UNMOUNT_TYPE);
> > +               return -EFSCORRUPTED;
> > +       }
> > +
> > +       if (ulf->pad1 != 0 || ulf->pad2 != 0) {
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: bad unmount padding", __func__);
> > +               return -EFSCORRUPTED;
> > +       }
> > +
> > +       return 0;
> > +}
> > +
> >  /*
> >   * Decode and validate an operation header from the journal. dp points at the
> >   * ophdr within the log record and end is the end of the record data. The ophdr
> > @@ -2656,16 +2736,21 @@ xlog_recover_ophdr_to_trans(
> >   * so decode the header in place and check its fields for known values and
> >   * obvious corruption here, in one place, before anything acts on them.
> >   *
> > + * A caller probing for a record that may legitimately not be there sets @quiet
> > + * to suppress the warnings for an ophdr that fails validation.
> > + *
> >   * Returns the validated ophdr, or an ERR_PTR() on corruption.
> >   */
> >  STATIC struct xlog_op_header *
> >  xlog_recover_validate_ophdr(
> >         struct xlog             *log,
> >         char                    *dp,
> > -       char                    *end)
> > +       char                    *end,
> > +       bool                    quiet)
> >  {
> >         struct xlog_op_header   *ohead;
> >         unsigned int            len;
> > +       int                     error;
> >
> >         /*
> >          * All log regions are 32 bit aligned, so the ophdr must be too. A
> > @@ -2673,13 +2758,15 @@ xlog_recover_validate_ophdr(
> >          * the on-disk layout.
> >          */
> >         if (dp != PTR_ALIGN(dp, sizeof(uint32_t))) {
> > -               xfs_warn(log->l_mp, "%s: unaligned op header", __func__);
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: unaligned op header", __func__);
> >                 return ERR_PTR(-EFSCORRUPTED);
> >         }
> >
> >         /* The ophdr itself must fit within the record. */
> >         if (dp + sizeof(*ohead) > end) {
> > -               xfs_warn(log->l_mp, "%s: op header overrun", __func__);
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: op header overrun", __func__);
> >                 return ERR_PTR(-EFSCORRUPTED);
> >         }
> >
> > @@ -2689,7 +2776,9 @@ xlog_recover_validate_ophdr(
> >
> >         /* Check the ophdr contains all the data it is supposed to contain. */
> >         if (dp + len > end) {
> > -               xfs_warn(log->l_mp, "%s: bad length 0x%x", __func__, len);
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: bad length 0x%x", __func__,
> > +                               len);
> >                 return ERR_PTR(-EFSCORRUPTED);
> >         }
> >
> > @@ -2698,7 +2787,9 @@ xlog_recover_validate_ophdr(
> >          * misaligned length desyncs the walk over the ophdrs in the record.
> >          */
> >         if (!IS_ALIGNED(len, sizeof(uint32_t))) {
> > -               xfs_warn(log->l_mp, "%s: unaligned length 0x%x", __func__, len);
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: unaligned length 0x%x",
> > +                               __func__, len);
> >                 return ERR_PTR(-EFSCORRUPTED);
> >         }
> >
> > @@ -2711,22 +2802,26 @@ xlog_recover_validate_ophdr(
> >          */
> >         BUILD_BUG_ON(XFS_XATTR_SIZE_MAX > XFS_MAX_BLOCKSIZE);
> >         if (len > XFS_MAX_BLOCKSIZE) {
> > -               xfs_warn(log->l_mp, "%s: length 0x%x too large", __func__, len);
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: length 0x%x too large",
> > +                               __func__, len);
> >                 return ERR_PTR(-EFSCORRUPTED);
> >         }
> >
> >         /* Do we understand who wrote this op? */
> >         if (ohead->oh_clientid != XFS_TRANSACTION &&
> >             ohead->oh_clientid != XFS_LOG) {
> > -               xfs_warn(log->l_mp, "%s: bad clientid 0x%x",
> > -                       __func__, ohead->oh_clientid);
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: bad clientid 0x%x",
> > +                               __func__, ohead->oh_clientid);
> >                 return ERR_PTR(-EFSCORRUPTED);
> >         }
> >
> >         /* The padding is always written as zero. */
> >         if (ohead->oh_res2 != 0) {
> > -               xfs_warn(log->l_mp, "%s: bad padding 0x%x",
> > -                       __func__, ohead->oh_res2);
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: bad padding 0x%x",
> > +                               __func__, ohead->oh_res2);
> >                 return ERR_PTR(-EFSCORRUPTED);
> >         }
> >
> > @@ -2744,20 +2839,27 @@ xlog_recover_validate_ophdr(
> >                  * no data of their own.
> >                  */
> >                 if (len != 0) {
> > -                       xfs_warn(log->l_mp, "%s: bad control record length 0x%x",
> > -                               __func__, len);
> > +                       if (!quiet)
> > +                               xfs_warn(log->l_mp,
> > +                                       "%s: bad control record length 0x%x",
> > +                                       __func__, len);
> >                         return ERR_PTR(-EFSCORRUPTED);
> >                 }
> >                 break;
> > +       case XLOG_UNMOUNT_TRANS:
> > +               error = xlog_recover_validate_unmount_record(log, ohead, quiet);
> > +               if (error)
> > +                       return ERR_PTR(error);
> > +               break;
> >         case 0:
> >         case XLOG_CONTINUE_TRANS:
> >         case XLOG_WAS_CONT_TRANS | XLOG_CONTINUE_TRANS:
> >         case XLOG_WAS_CONT_TRANS | XLOG_END_TRANS:
> > -       case XLOG_UNMOUNT_TRANS:
> >                 break;
> >         default:
> > -               xfs_warn(log->l_mp, "%s: bad flags 0x%x",
> > -                       __func__, ohead->oh_flags);
> > +               if (!quiet)
> > +                       xfs_warn(log->l_mp, "%s: bad flags 0x%x",
> > +                               __func__, ohead->oh_flags);
> >                 return ERR_PTR(-EFSCORRUPTED);
> >         }
> >
> > @@ -2779,7 +2881,7 @@ xlog_recover_process_ophdr(
> >         unsigned int            len;
> >         int                     error;
> >
> > -       ohead = xlog_recover_validate_ophdr(log, dp, end);
> > +       ohead = xlog_recover_validate_ophdr(log, dp, end, false);
> >         if (IS_ERR(ohead))
> >                 return PTR_ERR(ohead);
> >
> > --
> > 2.55.0
> >
> >
> 

