Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798378737;
	b=SssLZNdLePu+7kdcaH9Gs8dAfUoBGYOyOA8nnJ4ji4rAf+4FfXlEpvz7eBCWYUApxDPQ
	 iEu3DYOQQuA18jaRzSq5QzdqJE0hFlXPAjLiMuijH+Ee1qUV7RsCePLRajSnr6OSX9u7O
	 C23ex6b54k7NVZ6LmuykumIiyTSjchypTr1c15I6VZhkhIso4AR3AWZ2+jnkskr2ewtZ3
	 I1206jy06XxiTCbznagpXPmcUG4mmHFHM4fNTR5urjuK2qF+DtZalZ4R+sWPmyXLs5TYJ
	 Yw5eviFvIPgUb68SQGszCSJ7LhCAfASAMY6Z9+mqeJjmykPNJ/3pT4yn7oQzGqche0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=7uyALKfNf3oi4rv2dGPFKPGhgQnJ/Zf4DnvgNMtuYso=;
	b=KZpZzGXaKDtRVwPW2uyjIauZMMUXw+6jtoPVvZzSNGNqS5r/A4qTrFBYeCRbFMA8dnF5
	 G3Ebs4FsDPHxkw2JyhzjYZ32t3pdTmF5886cH3MJKqhZYoSvYCXqP9QdLSRLM6ZrzIUym
	 BuuQ80EBAeOyYYBYLUjl1UXK4hxQn1lzLgd9T0Fesvv+Y9tmhAn02MauBsKlYThMh+Ncm
	 nAAi/kAePqcXWbEFk96BfT8vr9uktRJAZLEJ/oGPCBOvYxyM0bi5I+UAUspY6U0KVUHhi
	 2jKCMX1hF8oROg9G2DFsX01/6OUaAixQDRK6wi0SdS39/zXE0O9gq605FBfWeSTXL0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUvbmYLn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D37E606A323
	for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 13:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D37E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUvbmYLn
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68093fbb824so2966469d50.3
        for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 05:38:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798378736; cv=none;
        d=google.com; s=arc-20260327;
        b=Q6WjoxJ0ucOdr6wUdfLmDm1CCxUt/EXcRlGS9H+P37kQNioFTO0/r48cYNGzpFPjvf
         DqlfCpRyoVcexbMX74S2xnjoKqr46whtcjptMr5q9DSM912kq6cesCmpFNNjKWX8vFFy
         kXGYShFPOtUFo/Orz88RDVRE6nhB4bjM+kEFzm6UHx3vmxf2FUf+AJUInkL6LH3KPCyi
         EmZn5tPoUHvQq2B1vhzdg7d30jFRy1K6iYL9lkhnqsJ1Ia3xevxP9czVQ3wkIJMPiq3a
         hOSHVxWPsv6mAZcim7Qw3fHpgzumVXDF93SbxbtrQC/4JoUP2Mm0kLq6ZVoNO5ZFrASU
         Dl9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7uyALKfNf3oi4rv2dGPFKPGhgQnJ/Zf4DnvgNMtuYso=;
        fh=of+zS5lA6hGxoia6u8j0wFohHqsYLQGOey9QElyQcuo=;
        b=o8q5j190ZW6F4ZqTwKVnCWJ0SViLaQt/ogcicR9ootbc8dFXRxOayQfn93lltxjKoM
         LXr9afSRyrDA5yPGPVR4bBlm8KsLndClqaO9DJOBSjBt4PnGIqURhMS6ErbXDkBpmWYG
         9gRaEFa3oarbXYF06gT6Mqafxm/nVgeUMoz1nO0DUqWCOj1HehJDJj99rPpZ2PLc88AI
         Q9fglSaEfK/OM+Xr56qdBhjSOfXUtfn1OyVRLluZaqooRPbmoRwq5lPFOUl0aEm0sumC
         L9tkkDm50zFb1BGVeYMlR/nn1T7zIEisOnut4gc9jmAhRnHisckYdu5KHU5ahonBZnah
         imMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798378736; x=1798983536; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7uyALKfNf3oi4rv2dGPFKPGhgQnJ/Zf4DnvgNMtuYso=;
        b=RUvbmYLnCOZgdY3N4HlOmf1Zo0C6s1U6j1iNc3UozaM0Xy3IEMoa5i/MkKBi6wLWIc
         8gLUE3geSPyoJ2NaZ+y9mBEA4ZDgE/OHKe+15WL/bYbLgUZJpyXL4Uqy4UFoDzVXpiE1
         t/Wu+Tj8/tQM0hMm9BPAPexXFet+S3NTJFDMbRq4oetKFAr+mznicCghcSPJlVVe9Csz
         5AUU16FNHOt+ukFxIYAoXPnIIJhlVwNuZwRqP1YLHmzyRU+BKmGcW31j+5gsou2cmu9d
         ainGRFa0Kn3qBHTOvxD/PAbyayt9h259aG4MUstn8eOpMMe1p2hjhm1qBVsHA8SwB2eI
         iBiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798378736; x=1798983536;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7uyALKfNf3oi4rv2dGPFKPGhgQnJ/Zf4DnvgNMtuYso=;
        b=mhY+rmbY3zdpFkcROsToT9mYHGXULodo5STtzfgALlmXAWwdRd6wTTwCMCsFpEd+MM
         jyMFukSkEFTnqTs+Nks6NsZaG3ZcP7R9QilX8ZApKTZ/9aMyYIJTLJA4pobtH7dNw3H9
         ZnaG66uljVs6nsDnwiSNKZjSnhL0F621DloYziQachQGNucNAPHe1qM/DpneE8n0Hi5y
         i8o3IUEvy7Y41UBIUQUnGrP33S2EkWM3b7wBzILmTpNp5vvYtPYgxzTquhTyYGhJSnat
         9QJiteUFEZPvH2eLMopY8ytjgwbyINQp/Lmnh9WijNK1VMyUd8bQ4Ztv6TVEl40zjO1E
         FD/A==
X-Gm-Message-State: AB4q+uE1NITxBloItNHYzM8lnIbsUsIClXg6ovwrcyi2UhOSfuB8bxiZ
	/R4+huc6i16I95xUCks5XClxVIdkmi9BJAqIvKq2vZ31alXkcDAk53Fl+BX5odLZyuEPtf/ttOn
	FZP1gXPS1hMEz2DQ2zfR2LrtbbboQGzE=
X-Gm-Gg: AZFdTZeFmWBuDCyoWPE1UCzJdGkuyGadPUrQwJClz55WBacrC1hrc0eQmVMdUds2sAN
	QTCKHHp38Pp4BIBDkMIrctNZGhAbVlms9/I0nY1Zfjeyrjzn4ejipW4Eo35DI3WdnjfEGY8MN8a
	jLntXVLZKIWxs3V8ST+txlHxJ87rx1b+GUXXcgip0a7EMD2x4puC8AZ3rR347ZTnQJXCnQ+t7we
	wnodxtG4n3ERUgAkbZRhRlxqstbg+LBM0pDv5HXf6sHKJvTcFKWXn7yRmILwArqdtv3Pb4hpD8h
	e7pAC5/isL3zgDluDll08PuKG4i26rwrX8YAJu9zG4dJUElQU8p1w7wkgJbpPEvdgkeJLEkit7n
	J9rvUu1BRnoVFl+8VDFeigLbkSP3bbxW2o5AnXXEUJUBVOpDVz3A/dfMmjp+FdqyvE1hZgPMyMB
	HtQJlmYgIcVXbfCgyHpNLJkJaf/S2AzM2xFDp1Gt5uV8IdiUAsLgni21IEqy9TEV0Ugik8/myiE
	bmQuCnGX1m4trcodB2vmNsvsaTJAijhhwA=
X-Received: by 2002:a05:690e:1243:b0:682:16ce:f77e with SMTP id
 956f58d0204a3-68216cef8c8mr3785665d50.93.1798378736412; Sun, 27 Dec 2026
 05:38:56 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Valerio Ruggeri <valerio.ruggeri@gmail.com>
Date: Sun, 27 Dec 2026 14:38:20 +0100
X-Gm-Features: Aa3M54o95bObyWf86mCxM6154SYWG4UgD4Wrgwwl9AVmnB0_SNEKnbatmgFF4JE
Message-ID: <CAEhxtxZ21C6Jdaf0xioFUkvZtjXiVAH_54K8c2hxCPFF4u-HCA@mail.gmail.com>
Subject: Please backport 7e51399bf330 ("iomap: cap DIO reads at the last block
 of the file"): it also fixes a false -EIO on XFS
To: stable@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	wozizhi@huawei.com, hch@lst.de, brauner@kernel.org, cem@kernel.org, 
	djwong@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

(I am sending this again as plain text. The lists refused my first copy
because it had an HTML part. Nothing else changed.)

Please backport this mainline commit to 7.4.y, 7.3.y, 6.18.y, 6.12.y,
6.6.y and 6.1.y:

  7e51399bf330 ("iomap: cap DIO reads at the last block of the file")

It has a Fixes: tag for a6d3d49587d1 (v5.15), but no Cc: stable, and it
is in none of these branches.

The commit message speaks of extra zero-filling and of -EFAULT. On XFS
the same bug also makes a valid direct read fail with -EIO on a healthy
disk, and the error stays after an fdatasync(). No I/O overlaps in time:

  pwrite(buffered, 100 KiB at 0)
  pwrite(buffered, 28 KiB at 100 KiB)
  fallocate(FALLOC_FL_KEEP_SIZE, 4 KiB at 160 KiB)
  pread(O_DIRECT, 1 MiB at 0)      = -1 EIO     (expected: 131072)
  fdatasync()                      = 0
  pread(O_DIRECT, 1 MiB at 0)      = -1 EIO
  pread(buffered, 1 MiB at 0)      = 131072

  Direct I/O collision with buffered writes! File: ... Comm: ...

The second write leaves a speculative preallocation past EOF, as a
delalloc extent. The fallocate() splits it, and a part of it stays
delalloc after writeback. The read crosses EOF, meets that part, and
iomap_dio_iter() returns -EIO. With the commit, the read stops at the
last block of the file.

I ran the program below on vanilla kernels, in a VM (x86_64, XFS with
4 KiB blocks):

              as released    with 7e51399bf330
  7.4         -EIO           ok
  7.3.11      -EIO           ok
  6.18.71     -EIO           ok
  6.12.123    -EIO           ok
  6.6.166     -EIO (*)       ok
  6.1.196     -EIO (*)       ok

  (*) without the fallocate(), and with the free space in pieces of
      64 KiB: the "frag" argument of the program.

The commit merges cleanly into every branch but 6.1.y, where the context
is different. There I applied it with patch(1), with fuzz 2.

This was found and tested with the help of an AI assistant (Claude Code).

Thanks,
Valerio Ruggeri

---- dio-eof-delalloc.c ----

/*
 * A direct read that crosses EOF gets -EIO on XFS when a delalloc extent is
 * left past EOF.  No two calls overlap in time.
 *
 * cc -O2 -o dio-eof-delalloc dio-eof-delalloc.c
 * ./dio-eof-delalloc /path/on/xfs/testfile          (6.12.y and later)
 * ./dio-eof-delalloc /path/on/xfs/testfile frag     (6.6.y and 6.1.y; the
 *         free space must be in pieces of 64 KiB)
 *
 * "frag" leaves the fallocate() out.  Before v6.10 a fallocate() converts the
 * delalloc extent from its start, so it does not leave a part of it behind.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#define KB 1024L

static void must(long ret, long want, const char *what)
{
        if (ret != want) {
                fprintf(stderr, "%s: %ld (%s)\n", what, ret, strerror(errno));
                exit(2);
        }
}

static long show(const char *what, int fd, void *buf, size_t len)
{
        long ret = pread(fd, buf, len, 0);

        if (ret < 0)
                printf("%-34s -1 (%s)\n", what, strerror(errno));
        else
                printf("%-34s %ld\n", what, ret);
        return ret;
}

int main(int argc, char **argv)
{
        void *buf;
        long ret;
        int b, d;

        if (argc < 2 || posix_memalign(&buf, 4096, 1024 * KB))
                return 2;
        memset(buf, 'x', 1024 * KB);
        unlink(argv[1]);
        b = open(argv[1], O_RDWR | O_CREAT | O_EXCL, 0600);
        d = open(argv[1], O_RDONLY | O_DIRECT);
        if (b < 0 || d < 0) {
                perror("open");
                return 2;
        }

        /* Two appends: the second one makes the speculative preallocation. */
        must(pwrite(b, buf, 100 * KB, 0), 100 * KB, "pwrite 1");
        must(pwrite(b, buf, 28 * KB, 100 * KB), 28 * KB, "pwrite 2");
        /* Split it: writeback now leaves a part of it delalloc. */
        if (argc == 2)
                must(fallocate(b, FALLOC_FL_KEEP_SIZE, 160 * KB, 4 * KB), 0,
                     "fallocate");

        ret = show("direct read, 1 MiB at 0:", d, buf, 1024 * KB);
        must(fdatasync(b), 0, "fdatasync");
        show("the same after fdatasync:", d, buf, 1024 * KB);
        show("direct read, 128 KiB at 0:", d, buf, 128 * KB);
        show("buffered read, 1 MiB at 0:", b, buf, 1024 * KB);
        return ret != 128 * KB;
}
