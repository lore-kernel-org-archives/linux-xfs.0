Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514238;
	b=FKqvNb9yz9bPF7tbp9L6McAAZ6jI+yMAjDe9hB8Lss4MhFB3MbSi/4Geu8iqj1yVh1xF
	 vzbIgvYTUmfmO8Y0gVXDlIx4WMmXO7Mj6UUKEjNjO/y6WwHvWwKEGdM4lTACUuC4PeIIE
	 QB6NiQHDszn8igbVoqevvolkam/y+maQIVopy78bJgB8Yw7BNQo8a+aru1MWpOcs+UshO
	 Wc/oRdln29Fj8B6PFJvrs+DrfcTJPtcQwiMadD0nbtgLpaRCN3JTRVtvDujK0r0HWtqZC
	 zToE/E+O/U5IxfGuanyAPLs6owxXWDdS/L2C600TstP1JMM2gC2FyawROc9za+TDqwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
	b=VyJJ37euVJcWkqGbTzxg5of45r5XxtCQ/NYoiAsWI0IUmjQ8G/r2jIih5pTO5Wzl+18A
	 3K2GSJEAs//avJojKOns1/6+Xev4As7UKjF2KZGUqWkf6XtyDzPu+w11OWolkjXeXMmFx
	 Q3o+jh9DDQiIG0zh2x8m7o5KiCo6+1HkgHGnZzDGtcGt285+E2CayFarXDlYES1pes5yi
	 pK10cj0Lozwwme40ws4x3uzfpt6pzk4dOW71j1fSCNxIJcjQIJaCOcBGeKHtYsZ018jht
	 SYKecONSE36adqul1GD5PRQxxUuK0L7QWwJR6xcwZ+5oWbCseX7jL1HwN37DTAx5ykA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/iFSt5D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DA8606A31D
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 13:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65DA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/iFSt5D
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so1066572a12.1
        for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 05:30:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514236; cv=none;
        d=google.com; s=arc-20260327;
        b=bEgIg8KbTBUlJcN01eka6SNFMAVpT5K1nupIBWEoY7Kh0T4TFZnvCPuDY0K3wWYUAW
         pKxT9FmHFSiGwaIaZofB4vzUQB1iGTZ7gaTFCkUPHxZOo0h1Z9ZAYnfBBZb4KfVaTSuj
         Io85fYBfejEaBa2+4Ul6VwRO3V243MIuAU2Xa57B/YovaoQPgWkGt0COiUEwi52ZYWLp
         GRf91lxR6+fqRIp9/25jS8YtcOujMqR2LeuD5iMcKyqfvyCG3PhesN4t+7NDKF6yQYPn
         INX8800uebTcbgmWNeVc6eG8qD90Dn5v1ug+XygZhgkbUWiQoFFA8JB0BBLW45l03Okd
         AyHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        fh=g7Rtee/xdgS6coJ5lgAb9QVSnGq9vypq9GAsxlSKnGA=;
        b=GL/QyXZHEROpGnz6xY/8rKIgfKjk8ZTLDXfokPeYNGdK0+FKo8AR3tai0yG1M49mnl
         2IobiYS7/5los3kXrFJolpzj0SOFlsDICndfxK9oQEEnnRovFnEAfpMsGiYqpR8jgkRS
         w+c6m26u3cJqIKknmS4gQqwKkleAMRQntI9CFTQg95hNTyBXnsnCDcAaBQL5uxBkKGWD
         EtJtqGQGF/yVUXRzg5Pci4+aMgnzEuQkq5bSinuo3CQrNaRx1Vu+Xafj7XksmRtHcN4Y
         Ll17kDucCek4Q/mSFRwTrLf3vn22FKE7wbS/mJVG2RlUu8L3o9e85JYamN+JPQDZlXLZ
         Qg/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514236; x=1798119036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        b=J/iFSt5DoTOIBMEiHw4kAMG9Tk+A8zlyfFeVI8C/o7ItBbDfPkZc7V3Dj4HVz+LwNR
         Xyc5B6SiRAZpcomU7FKD3KSP/ZkAiM2a9VavYrGVgj2teuXnRTv5gg+UpGWLsGV+zzgd
         fBQcR0qOwGqwPXqtSdlQDMZwqZo35jGke/hoFdBuFtXt/r9ydEckWwzVzpYAwHc/baQ3
         LAhd+/Nn+Szcz7rKq3MJRoZ1Y37CrIL+XTfB3N8Jk6tItf2X+YAGwYnFHd6EdNYT2LiT
         JjG1IUTVaWEjy/ttg0ztl6123ozGOik9/+YLXfsbhnrZFL7faQdHpxbhIoeavxQwm2Qz
         u7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514236; x=1798119036;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        b=D7htV2HewNG11w1OvnipQnQmKW8Cb3pU9d409KIHxcQRj8ntzqN0FUZ1MXRctMhekb
         RSI2EXuWRhjndFayon2Fscygw3mgMHQ1V6JHu2t5D7WmyURVQXh3grxaB1Q2vUDbb15c
         Fn4yuQEepCl2sIudvqvIsv1EnSEYs+rnyn6ZyTtU1i9PmICwPLINz1+il+8wjJ+IZ/Bl
         151Bf4dh0k7oJWjFh/3noapMN0llTORrTNsVzRLrHabCrPgujjtvxfIFUCYlse0f36xL
         QUubHkxoEcIKQ9TeuR8GwvTKJsrN7p50oLqi7R/wiUqj7voDGmFwmjeJglvLCZnC4WmW
         wDpw==
X-Forwarded-Encrypted: i=1; AL+hErFEeMOgT3oAI2dFMZLDEsDwF0ed6Uwstu80DZetY//G1TdrUmwSv4B2R6Ij7mYr6XLDmFuxec8VaUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT7ZWbr7rs2OCe1bX10Tfh90WmWWMCauXlMHSJKJyx6TtobxC+
	4J5EHd/r44rPzB8wEZ06mKDBvhKLBGJPy0Buw7HlLUkmNBcSXpLqswH+CuD2wA3J9cRkENLENx5
	4ryLrQX5buVdykdum6HTAAyn8UJ+CcBg=
X-Gm-Gg: AZFdTZfkZx37ltXcusRMMIcKMiU989zbU+yRJMPjlKNxiYq34XmDo+eCUUNF0aDj9V2
	/TnsHCATJQnKw9ieqjVh3vlomthLUM9cBXmgYLhYLMexmHkLsJIGgn2WezdWhvc5XdC6CthyHsF
	OpyXuRi++3NjcVZOGin4ETPcm1FMYIBrscV7/vjXeOV1CmGnh7P9nvqB+MMl2+vOWdDR6y0jQlP
	S9v8qB81heWFwNNo52yWodXpnOcbpiXdZ5AWFLvqKuBQh9x3OaKV9cRPylUN5pJD6S447iLGGtM
	6nMzOCwOFdg9ICQ1MN8Xzm+0khyKduCYf2gJKOtD+tOSNdjSzR16i0ZlTpldsmNh3cU0tchH16Y
	v88VAKvpqif4pztKwrSQY3Ymc+KSqzjrTmHv9gXKi7CPVxlUIlBnKWodT9lj8vvz9PudF9R3eFF
	lWU+cSZmGXkiDZjEs=
X-Received: by 2002:a05:6402:2489:b0:6ba:12e2:46f2 with SMTP id
 4fb4d7f45d1cf-6cb339213aamr1276558a12.8.1797514235263; Thu, 17 Dec 2026
 05:30:35 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214052929.3854084-0-zlang@kernel.org> <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
 <ayPKWRLsooCE3HGs@zlang-mailbox>
In-Reply-To: <ayPKWRLsooCE3HGs@zlang-mailbox>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 14:30:23 +0100
X-Gm-Features: Aa3M54oyXVZga5Q65Jy79gw7OkY64_kKBsAXNU0ZjtFr2qukCFfWJUW0cvSRG2Q
Message-ID: <CAOQ4uxgpWSEmBS=VTg+psVLowv9oXuc-=A9mByGBnoSR1_G-Rg@mail.gmail.com>
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
To: Amir Goldstein <amir73il@gmail.com>, fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org
Cc: Theodore Tso <tytso@mit.edu>, Luis Chamberlain <mcgrof@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:04=E2=80=AFPM Zorro Lang <zlang@kernel.org> wrote=
:
>
> On Wed, Dec 16, 2026 at 07:50:17PM +0100, Amir Goldstein wrote:
> > On Sun, Dec 13, 2026 at 10:29=E2=80=AFPM Zorro Lang <zlang@kernel.org> =
wrote:
> > >
> > > fstests currently supports managing an underlying base fs only for
> > > overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> > > FSTYP=3Doverlay checks.  This patchset upgrades that overlayfs-only
> > > mechanism into a generic upper/base fs architecture and uses it to
> > > add managed nfs support ('check --fs nfs').
> >
> > Zorro,
> >
> > I like this very much.
> > The generalization is so much nicer than all the scattered if overlay
> > conditions.
> >
> > I won't really be able to review the patches one by one, but I skimmed
> > over the diffs of each patch set and they look very nice.
> >
> > I also ran a quick overlay run and found no regressions compared
> > to the baseline, so feel free to add Test-by and/or Acked-by for the
> > overlayfs parts.
>
> Hi Amir,
>
> Thanks a lot! Generalizing the base fstype is something I've been wanting=
 to
> do for a while. Initially, I planned to fully abstract out the base fstyp=
e
> layer with BASE_FSTYP, BASE_*_OPTIONS, and corresponding helpers, complet=
ely
> symmetrical to FSTYP, *_OPTIONS, etc. However, during development, I real=
ized
> that approach was overly complex, had too wide of a blast radius, and wou=
ld
> break a lot of existing usage.
>
> So for now, I'm trying to preserve existing behavior as much as possible =
and
> keep the changes manageable, and we can revisit further refactoring later=
.
> Since overlay is the most affected by this change (followed by tmpfs), ge=
tting
> your confirmation is a huge help.
>
> I'll wait a bit to see if there are any review points from the NFS side o=
r
> others, and if not, I'll look into merging this into mainline with your
> "Acked-by".
>

One thing to note about the blast radius.

This change also affects test runners which are built around fstest,
such as Ted's fstests-bld.

I had to apply this minor patch below to fix it.

I imagine other test runners such as kdevops might need minor adjustments,
but this is worth it.

FWIW, both fstests-bld and kdevops already have their own support
for testing with local nfs server and AFAIK the nfsd maintainers are using
kdevops for CI nowadays.

Thanks,
Amir.

commit 0a2d0d6045949399aa39739df9893f126ed9370e
Author: Amir Goldstein <amir73il@gmail.com>
Date:   Wed Dec 16 19:03:47 2026 +0100

    test-appliance: export BASE_FSTYP for overlay

    fstests is generalizing the overlay base fs config into a generic
    upper/base fs model and renames OVL_BASE_* to BASE_*, without
    transitional aliases. Such fstests ignores OVL_BASE_FSTYP and only
    finds the base fs type by probing TEST_DEV with blkid.

    Export BASE_FSTYP as well, so the base fs type stays explicit with
    the new fstests. Keep exporting OVL_BASE_FSTYP for older fstests,
    which never read a plain BASE_FSTYP.

diff --git a/test-appliance/files/root/fs/overlay/config
b/test-appliance/files/root/fs/overlay/config
index f252a70..422f78e 100644
--- a/test-appliance/files/root/fs/overlay/config
+++ b/test-appliance/files/root/fs/overlay/config
@@ -100,6 +100,7 @@ function setup_mount_opts()
     fi
     export OVERLAY=3Dtrue
     export OVL_BASE_FSTYP=3D$BASE_FSTYPE
+    export BASE_FSTYP=3D$BASE_FSTYPE
 }

 function get_mkfs_opts()
@@ -136,4 +137,5 @@ function reset_vars()
     unset OVL_BASE_SCRATCH_MNT
     unset OVL_BASE_TEST_DEV
     unset OVL_BASE_TEST_DIR
+    unset BASE_FSTYP
 }
