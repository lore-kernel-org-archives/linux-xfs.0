Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504982;
	b=F1tGdFTJgX3icirc8QSbkY8IyHHLaH3tdC0pIR4D4y3Vt/hbNavC2soMIuNZP+dOalbA
	 KX0OSBDE0eIdRbQACPYKcVXedn6NAf79wUH5eBRI1lBGpRdHnMdfBOmY2bBVAjcG8IzIb
	 tI+jKWGyfoFx0FDbF9ChFfN3rL0AnETi/I5e7ew21H2YLQZsQx3ULcgpGAqWiqxNcLwiI
	 YAGJyNHAt0+rfP7I6JMLOERdzYL79CldwBrEFYZOG96ESCvgU2aFD2y22cL2CTxK01Vsa
	 jiy69+dD4fLOaIBVaNHQxGg2ou6TIY2VDT/5PVfADF24XJIf0BDn/YLjieXRp6P4l8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504982;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=DUHZaZQPhefmxaZkgKAbaopT/9+64fNq5qVcdJbJJQk=;
	b=tsMiQCG9Nc3vuof1ahroduMlYOmLz44RLc9xiYC50y0guQwidL/maKJwgUIhkCTTqdbX
	 JlRL7PZGSZRL+X9Zhol2ZKmGfmQb9GsYzVAiFsdtQCUltSjZfBL9DkMrK0P5swr2pqFS2
	 2zq5KkH2ssLm25yVwcBpUdGpkQrwSPveIB9rZT+NtHK1L2TpkjN2BaQX4AJUDskp3QZQy
	 DzEzo5/uKBt+iEtzE6dG5kdhlV1IsC3qA9P4KuIf03+tEflK4ik/1maaylhn7aZJDRqq5
	 FS5Zcorwe5IvjT/e+JKeaiDDVEYjotdFSSoJRFDnACX50O74zIq62UP9Kyr2nF+gx2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jLzDokBw;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tuW7O4vo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6AF606A32C
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 10:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jLzDokBw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tuW7O4vo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797504980;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DUHZaZQPhefmxaZkgKAbaopT/9+64fNq5qVcdJbJJQk=;
	b=jLzDokBwnbMxisdNrLZkbL+mim4uudCyIb04/hawk1iPiulzPN9kbhY2W4dH6D2XtLw8xi
	e0Egx7GeGvDoOJywol9pbgZDYjmSFoaIecQakU2JAGcuhgOqpHc9PlASIwTgvVc42jSTmd
	oE9vVrw/pOl7MbpG4wejzjQVh/EZA5o=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-554--fKOFNbbO6qDRpRk3ezI3w-1; Thu, 17 Dec 2026 10:56:18 +0000
X-MC-Unique: -fKOFNbbO6qDRpRk3ezI3w-1
X-Mimecast-MFC-AGG-ID: -fKOFNbbO6qDRpRk3ezI3w_1797504977
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c556c467cd2so65085066b.3
        for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 02:56:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797504977; cv=none;
        d=google.com; s=arc-20260327;
        b=RrjbB+v+zuPUbTdrT9Oynhdn6AmmAF9MNlXrYitODJSqQ1YwJXSIvFa/julsQ6WINm
         RH71hKbukWUD+NAcBqpY8mDfPNqUqfuNBq0Ha+hgM9vvE5t+fVu9QwR3hezwebcslK11
         FSdutUBYbOZYiA/VBJ7Qem++xE/UT3w90kzJgLxtvmIQ8HSwe+cAJyClUZOC3Hor6wS8
         gC+xlKJtL09u0ERxSqCzgePKrOZCn6PfALqK3/FNwGvigOkROVC8URBh6odUOC4jb3RS
         5aEpHc5VJpjQtEmfaoiOymShoWjFY3yGbdt5sXrSbxSjm/boCVpTD7GtWY8OQvDyYGug
         sZwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DUHZaZQPhefmxaZkgKAbaopT/9+64fNq5qVcdJbJJQk=;
        fh=3HCPGF7ySt31hsLXMIkGfXLcUiwazIWtJJh/57wYVnM=;
        b=adcJFsC+dcaTbVP6/UsFoTY99XpxnMQgwrbQoELNm3lmeENyubrb3DSRjr06/wxKHS
         tHYgyvORZT1kpCp7cUhNmgywIP7eNNi5elI+/zhPhJj84KHMA+0TKGiuvdAvm8WI1TYG
         oaUxCNVY0SR9B7RCprCkd/+aX084auLwz0lA5AC5xcIAABa1pk2rKK+pb8lFqqawhcYf
         zc45kf8atIdtMVkapmZr5KFG5LjMvGM8UpQmBgun1QeWRoFvpmkxijan2+2KJjd5SbOo
         8Sn2vV2+c62OaDVuK3ElkxH4gc0Z8ZIMjWgiJ7o9L585do6e5dR86kL8CRrHcedyHe8d
         Xq9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797504977; x=1798109777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DUHZaZQPhefmxaZkgKAbaopT/9+64fNq5qVcdJbJJQk=;
        b=tuW7O4voZqjb+owVQhD1UmL7Y+bMF/lBlQXCfL2/Gkfi35XwA7ROA/GDNi1iktPEMZ
         iM7C9XrmYpTlErYpSIj/TFdRwkhieLyif/K3qh4++dvQvjg3L+6HkDWE2bHBC6Cg/S7J
         8iYdQy2bbWDIdB8Fyoqks4zoBzwejF3eQvSW8cy2rI0hvhght3iRJWkuA/NmaRrAY/3/
         hSL3t6UOOkEq7o/zZh9tN5uPdjmjmXkgwFhSPFBp7iAvXUT8/u1AOuVsyhLQBIBjVrYd
         vWn5Pn5mO5v9bVWp9dnTqu4o6E+BgucwD9UWF8DOxY4oxtstSPfQLCHbSeSetxlp++Y4
         Y5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504977; x=1798109777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUHZaZQPhefmxaZkgKAbaopT/9+64fNq5qVcdJbJJQk=;
        b=J8c/9ghleSyS/u2SjSkMnsTWxV26Zj+E+zhnihjqOLGFc9rS+2/rTKQ+3P5U8hXMXG
         FhRsVzd3Ut3LyUn2HSO6toX3X/lvWIFam6Abis3ALAxtEZEQmnC2WtDPrCUALeepIzAg
         QUjR4D4O94SXtFHuiBUIZVqLM/hyxHv7qJCdQrx1na3cgJAAbUNtUKGFK37tYwORBRjK
         yhoGbvUBcadM29515X2CVhviVBpEM5ttQz0MmgrTtWqjfN1+jiKSuaDd+MOFDWSD7PVh
         dJfqFYOf+9AZ8Y/cNEsPviXPoJPNeXl+rqyAszsVxAkcTpUzp/1/Y/MBCtKd3L70zcR+
         MKvg==
X-Gm-Message-State: AB4q+uHWa1+xCIEf7jccTWSEcwcwwJVMMOngGAXVguB6GdNbBIIHxgZ2
	ArKIsTyvgWcO0oUTjvtcBM6cFboBDXs5K8G2nzzh+IGtRr1h96rYP3c78t3/HS/lVMPKaXQOl0W
	IMVPT0MnMZhQ5+R8sZr0iLMVDCoyDk7c61YxQ1y4LqJk0AG4lh3UdbVvODKaWFcUcEFMgog3OCn
	Ej+seXn0SxeU9k1BsSg08k0mmmulMus3OL2vLt
X-Gm-Gg: AZFdTZdJXLmKyIe0CJOYfIhs6OBqcYP3L6Aq8BxtAElprQN9+G9wi1XP4V7dQZvw6Tc
	35DPIFYDCbgsTNf8Kq3VaEsX567XaFnKOvfcR2r6kad7wbxYi2cYWuI8K6DPKW46gCu6tKeFGjj
	qpTdUp21hz8E2cLar4id5DalIJHv3NDAGvq07IA2Jqk+j8pyAABWiD4d/VMhs10YvT8V/3rPTrX
	IIU4Od1DXd+x6Y8VMUg1OdyB9j6D41v7MfCbvpddoLQFFiXeZWPWAfB1PZglrXQsFoh9K/ZA328
	u1ol86ZnQw==
X-Received: by 2002:a17:907:3da1:b0:c55:cda5:69d5 with SMTP id a640c23a62f3a-c56a3701665mr104122266b.34.1797504977268;
        Thu, 17 Dec 2026 02:56:17 -0800 (PST)
X-Received: by 2002:a17:907:3da1:b0:c55:cda5:69d5 with SMTP id
 a640c23a62f3a-c56a3701665mr104120566b.34.1797504976747; Thu, 17 Dec 2026
 02:56:16 -0800 (PST)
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
In-Reply-To: <20261116231707.3625263-25-dgc@kernel.org>
From: Ravi Singh <ravising@redhat.com>
Date: Thu, 17 Dec 2026 16:26:05 +0530
X-Gm-Features: Aa3M54r7YMdx-vPGkE5Poe7ZjoWD658Vkl04qREwPg8moWAgWYtEeA4_irXv6_E
Message-ID: <CAF-d4OsUzAaSTGhaM2WpEm4ULZ6W++wua-WiZp47q+9tJtex2Q@mail.gmail.com>
Subject: Re: [PATCH 24/59] xfs: validate the unmount record during recovery
To: Dave Chinner <dgc@kernel.org>
Cc: linux-xfs@vger.kernel.org, cem@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 4:47=E2=80=AFAM Dave Chinner <dgc@kernel.org> wrote=
:
>
> The unmount record is the only record the log writes itself rather than
> through a transaction. The log item processing loop skips it, so its cont=
ents
> were never validated on recovery. A clean unmount is detected by inspecti=
ng it
> during the head and tail scan, which trusted the operation header flags
> without validating the header first.
>
> Add xlog_recover_validate_unmount_record() to check the record is written=
 by
> the log, is the expected length, and carries the expected magic and zeroe=
d
> padding. Call it from the operation header validation.
>
> The head and tail scan now validates the operation header before trusting=
 its
> flags. That scan runs before torn writes have been trimmed from the head =
of the
> log, so an invalid record there is not treated as corruption. The log is =
only
> considered clean if the record is a valid unmount record. Otherwise the l=
og is
> treated as dirty, and head verification and recovery deal with the record=
. The

I may be misreading this, but I have a case where that last part does
not appear to hold - the log seems to be declared clean and nothing
deals with the record. Please correct me if I've got the flow wrong.

A single corrupted field (h_len or h_size) in the FIRST log record after an
unmount record causes mount to declare the log CLEAN and silently discard
ALL records written since the last clean unmount =E2=80=94 including record=
s that
are fully valid. Mount succeeds, no error is returned, and after unmount
the loss is permanent and invisible to xfs_repair.

Root Cause:
-----------------
1. xlog_find_head() walks backwards looking for a record whose
   (hblks + BTOBB(h_len)) lands exactly on the head candidate. A record
   whose h_len/h_size is inconsistent is skipped WITHOUT any CRC
   verification, and the head is silently moved back to the end of the
   last structurally consistent record =E2=80=94 which after any clean unmo=
unt
   is the unmount record.

2. xlog_find_tail() runs xlog_check_unmount_rec() a SECOND time after
   torn-write truncation moves the head. If the last good record is the
   unmount record and the truncated head coincides with its end (the
   normal case for the first record of a session), the log is declared
   clean: recovery is skipped and tail=3D=3Dhead, so everything between the
   unmount record and the original head is discarded.

Steps to reproduce:
--------------------------
Corrupting h_len in the first checkpoint record after an
unmount record is enough to reproduce this:

1.  fallocate -l 2g demo-dirty.img
     mkfs.xfs -f -l size=3D64m demo-dirty.img
     LOOP=3D$(losetup -f --show demo-dirty.img)
     mount -t xfs "$LOOP" /mnt/x
      mkdir /mnt/x/session
     for i in $(seq 1 50); do echo "data $i" > /mnt/x/session/f$i;
done
     xfs_io -x -c "shutdown -f" /mnt/x
     LOGSTART=3D$(xfs_db -r -c "sb 0" -c "print logstart" "$LOOP" | awk
'{print $NF}')
     umount /mnt/x
     losetup -d "$LOOP"

 2. cp demo-dirty.img demo-control.img
     cp demo-dirty.img demo-mut.img

 3. Mount copy one (without h_len correuption):
     LOOP=3D$(losetup -f --show demo-control.img)
     mount -t xfs "$LOOP" /mnt/x
     ls /mnt/x/session | wc -l        #50, dmesg shows
"Starting/Ending recovery"
     umount /mnt/x && losetup -d "$LOOP"

 4. Induce the corruption in copy two: change h_len (the 4-byte payload
    length field at offset 12 of the record header) - halve it - in the
    first record whose h_num_logops > 1; that is the checkpoint, the
    preceding unmount record has nops =3D=3D 1. Leave the CRC stale (do not
    recompute it). Exactly one byte of the image changes.

LOOP=3D$(losetup -f --show demo-mut.img)
LOGSTART=3D$(xfs_db -r -c "sb 0" -c "print logstart" "$LOOP" | awk '{print =
$NF}')

python3 - "$LOGSTART" "$LOOP" <<'EOF'
import struct, sys
base =3D (int(sys.argv[1]) - 1) * 4096
f =3D open(sys.argv[2], 'r+b')
f.seek(base); data =3D f.read(65536)
off =3D None
for blk in range(0, len(data)-512, 512):
    if struct.unpack_from(">I", data, blk)[0] =3D=3D 0xFEEDBABE:
        nops, =3D struct.unpack_from(">I", data, blk+40)
        if nops > 1:
            off =3D blk; break
old, =3D struct.unpack_from(">I", data, off+12)
f.seek(base + off + 12)
f.write(struct.pack(">I", old // 2))
print(f"h_len {old} -> {old//2}")
> EOF

 5. Mount copy two:
     LOOP=3D$(losetup -f --show demo-mut.img)
     mount -t xfs "$LOOP" /mnt/x; echo "rc=3D$?" #all 50 files are gone

 6. xfs_repair -n: clean. The loss appears permanent and invisible.

I've reproduced this identically on vanilla 7.4-rc2 and with the series
applied, so I believe it is pre-existing upstream rather than something
the series introduced - I'm flagging it here because it seems to sit in
the seam this patch is closing, and because the new comment states an
invariant that (as far as I can tell) doesn't hold.

I might be wrong about the fix,
but before declaring the log clean on a moved or truncated head, verify the
records being skipped: either CRC-check them, require that no record
headers exist between the unmount record and the original head, or check
cycle-stamp coverage (a record whose claimed range is fully stamped with
its own cycle was completely written, so a length/CRC inconsistency is
corruption, not a torn write)-  though there may be history here I'm not
aware of.

Thanks,
Ravi

> scan validates quietly, as a record that is not an unmount record is expe=
cted
> there.
>
> A clean log can be mounted on a host of either endianness. The unmount re=
cord
> magic is written in host byte order, so both byte orders are accepted.
>
> The unmount record length was incorrectly written as zero for a period of=
 time.
> A zero length record has no payload to check, so accept it with a warning=
 so
> that filesystems written by those kernels still recover.
>
> Assisted-by: LLM
> Signed-off-by: Dave Chinner <dgc@kernel.org>
> ---
>  fs/xfs/xfs_log_recover.c | 144 +++++++++++++++++++++++++++++++++------
>  1 file changed, 123 insertions(+), 21 deletions(-)
>
> diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> index bb3e23c20069..0c7788345cd3 100644
> --- a/fs/xfs/xfs_log_recover.c
> +++ b/fs/xfs/xfs_log_recover.c
> @@ -42,6 +42,8 @@ xlog_clear_stale_blocks(
>  STATIC int
>  xlog_do_recovery_pass(
>          struct xlog *, xfs_daddr_t, xfs_daddr_t, int, xfs_daddr_t *);
> +STATIC struct xlog_op_header *
> +xlog_recover_validate_ophdr(struct xlog *log, char *dp, char *end, bool =
quiet);
>
>  /*
>   * Sector aligned buffer routines for buffer create/read/write/access
> @@ -1169,8 +1171,18 @@ xlog_check_unmount_rec(
>                 if (error)
>                         return error;
>
> -               op_head =3D (struct xlog_op_header *)offset;
> -               if (op_head->oh_flags & XLOG_UNMOUNT_TRANS) {
> +               /*
> +                * The log has not been checked for torn writes yet, so t=
his
> +                * record cannot be trusted until its ophdr has been vali=
dated.
> +                * Only a valid unmount record makes the log clean. Anyth=
ing else
> +                * is not an error here: the log is treated as dirty, and=
 head
> +                * verification and recovery deal with the record.
> +                */
> +               op_head =3D xlog_recover_validate_ophdr(log, offset,
> +                               offset + BBSIZE, true);
> +               if (IS_ERR(op_head))
> +                       return 0;
> +               if (op_head->oh_flags =3D=3D XLOG_UNMOUNT_TRANS) {
>                         /*
>                          * Set tail and last sync so that newly written l=
og
>                          * records will point recovery to after the curre=
nt
> @@ -2583,9 +2595,11 @@ xlog_recovery_process_trans(
>
>         /* unexpected flag values */
>         case XLOG_UNMOUNT_TRANS:
> -               /* just skip trans */
> -               xfs_warn(log->l_mp, "%s: Unmount LR", __func__);
> -               freeit =3D true;
> +               /* An unmount record never belongs to a checkpoint. */
> +               xfs_warn(log->l_mp,
> +                       "%s: unmount record in transaction 0x%x",
> +                       __func__, trans->r_log_tid);
> +               error =3D -EFSCORRUPTED;
>                 break;
>         case XLOG_START_TRANS:
>         default:
> @@ -2649,6 +2663,72 @@ xlog_recover_ophdr_to_trans(
>         return NULL;
>  }
>
> +/*
> + * Validate an unmount record. The unmount record is the only record wri=
tten by
> + * the log itself rather than by a transaction, and the log item process=
ing loop
> + * skips it, so it can only be validated here. It is a single fixed size=
 region,
> + * written by the log with the XFS_LOG clientid, containing an unmount f=
ormat
> + * structure with a known magic number and zeroed padding.
> + *
> + * The ophdr has already been validated, so oh_len is known to be within=
 the
> + * record. The unmount format length was incorrectly written for a perio=
d of
> + * time as zero rather than the region length. Such a record has no payl=
oad to
> + * read, so accept it with a warning and stop, so that filesystems writt=
en by
> + * those kernels still recover. That warning is always emitted, as the r=
ecord
> + * is accepted. @quiet suppresses only the warnings for a rejected recor=
d.
> + */
> +STATIC int
> +xlog_recover_validate_unmount_record(
> +       struct xlog                     *log,
> +       struct xlog_op_header           *ohead,
> +       bool                            quiet)
> +{
> +       struct xfs_unmount_log_format   *ulf;
> +       unsigned int                    len =3D be32_to_cpu(ohead->oh_len=
);
> +
> +       if (ohead->oh_clientid !=3D XFS_LOG) {
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: bad unmount clientid 0x%=
x",
> +                               __func__, ohead->oh_clientid);
> +               return -EFSCORRUPTED;
> +       }
> +
> +       if (len =3D=3D 0) {
> +               xfs_warn(log->l_mp,
> +                       "%s: zero length unmount record recovered.", __fu=
nc__);
> +               return 0;
> +       }
> +
> +       if (len !=3D sizeof(*ulf)) {
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: bad unmount record lengt=
h 0x%x",
> +                               __func__, len);
> +               return -EFSCORRUPTED;
> +       }
> +
> +       /*
> +        * The magic number is written in host byte order, and a clean lo=
g can be
> +        * mounted on a host of either endianness, so accept both byte or=
ders.
> +        */
> +       ulf =3D (struct xfs_unmount_log_format *)(ohead + 1);
> +       if (ulf->magic !=3D XLOG_UNMOUNT_TYPE &&
> +           ulf->magic !=3D swab16(XLOG_UNMOUNT_TYPE)) {
> +               if (!quiet)
> +                       xfs_warn(log->l_mp,
> +                               "%s: bad unmount magic 0x%x, expected 0x%=
x",
> +                               __func__, ulf->magic, XLOG_UNMOUNT_TYPE);
> +               return -EFSCORRUPTED;
> +       }
> +
> +       if (ulf->pad1 !=3D 0 || ulf->pad2 !=3D 0) {
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: bad unmount padding", __=
func__);
> +               return -EFSCORRUPTED;
> +       }
> +
> +       return 0;
> +}
> +
>  /*
>   * Decode and validate an operation header from the journal. dp points a=
t the
>   * ophdr within the log record and end is the end of the record data. Th=
e ophdr
> @@ -2656,16 +2736,21 @@ xlog_recover_ophdr_to_trans(
>   * so decode the header in place and check its fields for known values a=
nd
>   * obvious corruption here, in one place, before anything acts on them.
>   *
> + * A caller probing for a record that may legitimately not be there sets=
 @quiet
> + * to suppress the warnings for an ophdr that fails validation.
> + *
>   * Returns the validated ophdr, or an ERR_PTR() on corruption.
>   */
>  STATIC struct xlog_op_header *
>  xlog_recover_validate_ophdr(
>         struct xlog             *log,
>         char                    *dp,
> -       char                    *end)
> +       char                    *end,
> +       bool                    quiet)
>  {
>         struct xlog_op_header   *ohead;
>         unsigned int            len;
> +       int                     error;
>
>         /*
>          * All log regions are 32 bit aligned, so the ophdr must be too. =
A
> @@ -2673,13 +2758,15 @@ xlog_recover_validate_ophdr(
>          * the on-disk layout.
>          */
>         if (dp !=3D PTR_ALIGN(dp, sizeof(uint32_t))) {
> -               xfs_warn(log->l_mp, "%s: unaligned op header", __func__);
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: unaligned op header", __=
func__);
>                 return ERR_PTR(-EFSCORRUPTED);
>         }
>
>         /* The ophdr itself must fit within the record. */
>         if (dp + sizeof(*ohead) > end) {
> -               xfs_warn(log->l_mp, "%s: op header overrun", __func__);
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: op header overrun", __fu=
nc__);
>                 return ERR_PTR(-EFSCORRUPTED);
>         }
>
> @@ -2689,7 +2776,9 @@ xlog_recover_validate_ophdr(
>
>         /* Check the ophdr contains all the data it is supposed to contai=
n. */
>         if (dp + len > end) {
> -               xfs_warn(log->l_mp, "%s: bad length 0x%x", __func__, len)=
;
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: bad length 0x%x", __func=
__,
> +                               len);
>                 return ERR_PTR(-EFSCORRUPTED);
>         }
>
> @@ -2698,7 +2787,9 @@ xlog_recover_validate_ophdr(
>          * misaligned length desyncs the walk over the ophdrs in the reco=
rd.
>          */
>         if (!IS_ALIGNED(len, sizeof(uint32_t))) {
> -               xfs_warn(log->l_mp, "%s: unaligned length 0x%x", __func__=
, len);
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: unaligned length 0x%x",
> +                               __func__, len);
>                 return ERR_PTR(-EFSCORRUPTED);
>         }
>
> @@ -2711,22 +2802,26 @@ xlog_recover_validate_ophdr(
>          */
>         BUILD_BUG_ON(XFS_XATTR_SIZE_MAX > XFS_MAX_BLOCKSIZE);
>         if (len > XFS_MAX_BLOCKSIZE) {
> -               xfs_warn(log->l_mp, "%s: length 0x%x too large", __func__=
, len);
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: length 0x%x too large",
> +                               __func__, len);
>                 return ERR_PTR(-EFSCORRUPTED);
>         }
>
>         /* Do we understand who wrote this op? */
>         if (ohead->oh_clientid !=3D XFS_TRANSACTION &&
>             ohead->oh_clientid !=3D XFS_LOG) {
> -               xfs_warn(log->l_mp, "%s: bad clientid 0x%x",
> -                       __func__, ohead->oh_clientid);
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: bad clientid 0x%x",
> +                               __func__, ohead->oh_clientid);
>                 return ERR_PTR(-EFSCORRUPTED);
>         }
>
>         /* The padding is always written as zero. */
>         if (ohead->oh_res2 !=3D 0) {
> -               xfs_warn(log->l_mp, "%s: bad padding 0x%x",
> -                       __func__, ohead->oh_res2);
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: bad padding 0x%x",
> +                               __func__, ohead->oh_res2);
>                 return ERR_PTR(-EFSCORRUPTED);
>         }
>
> @@ -2744,20 +2839,27 @@ xlog_recover_validate_ophdr(
>                  * no data of their own.
>                  */
>                 if (len !=3D 0) {
> -                       xfs_warn(log->l_mp, "%s: bad control record lengt=
h 0x%x",
> -                               __func__, len);
> +                       if (!quiet)
> +                               xfs_warn(log->l_mp,
> +                                       "%s: bad control record length 0x=
%x",
> +                                       __func__, len);
>                         return ERR_PTR(-EFSCORRUPTED);
>                 }
>                 break;
> +       case XLOG_UNMOUNT_TRANS:
> +               error =3D xlog_recover_validate_unmount_record(log, ohead=
, quiet);
> +               if (error)
> +                       return ERR_PTR(error);
> +               break;
>         case 0:
>         case XLOG_CONTINUE_TRANS:
>         case XLOG_WAS_CONT_TRANS | XLOG_CONTINUE_TRANS:
>         case XLOG_WAS_CONT_TRANS | XLOG_END_TRANS:
> -       case XLOG_UNMOUNT_TRANS:
>                 break;
>         default:
> -               xfs_warn(log->l_mp, "%s: bad flags 0x%x",
> -                       __func__, ohead->oh_flags);
> +               if (!quiet)
> +                       xfs_warn(log->l_mp, "%s: bad flags 0x%x",
> +                               __func__, ohead->oh_flags);
>                 return ERR_PTR(-EFSCORRUPTED);
>         }
>
> @@ -2779,7 +2881,7 @@ xlog_recover_process_ophdr(
>         unsigned int            len;
>         int                     error;
>
> -       ohead =3D xlog_recover_validate_ophdr(log, dp, end);
> +       ohead =3D xlog_recover_validate_ophdr(log, dp, end, false);
>         if (IS_ERR(ohead))
>                 return PTR_ERR(ohead);
>
> --
> 2.55.0
>
>
