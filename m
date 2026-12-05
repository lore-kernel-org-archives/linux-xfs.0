Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796475523;
	b=EMiCD0CQPP0G9JRuEZCEw0Ku8+MW3ZgMGNxQvb7nkkuZmW/9cZYjjibzQB53Czq26bEE
	 3Jl3zVkpu6L4B5WSyTQYn+0+ru+z01uYr3Ljeu/x7b5bFQ/TZwm64tBt6h41RKtALZxDZ
	 22hbEyXzyYpNJWl6XeYE/+IiQn9Bt0fbK5IRoABH4j9amLuN8tc0Ge0OIoC9MTV7dwooX
	 eQHsj8vMthVt8WjDBmz6YuuJCFZhmVDcIakFxjAb5Diiov3yEIWFP1o96Jn03ovy0+vEf
	 goNNHj3W93HSTKXeq8jx4AFrqXCUi3RTOWDDBD7o3J0t7iCR9wgZ/TdVM9bk5P+sv2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vEqcil6MzdFzpffb7MvyRtgfwNqyzJZb3K7ES7Tv0uE=;
	b=xTduRhVsUn85FdmqeQy4vrz0FXFJM/NSbAssw0GQFj/+ulRmBH6fZN7jXJbIOuBFoCOV
	 dqCs54+vINsvQirSeQO4w94ijElzXyzAJPVp27BEyhaTk3OhHL+h3XGSJj0Dvo9E+ohvj
	 Uvj4BUArSU4aiy+pQGu2HeaX/MYnPfgjLy5ggeaS/db1S1tIjkXhdns0Ch93FJAYV27Bu
	 uV0ngrd+1FUXkQhJqX5uOLVljpxlk/wPjFAtYtgrgyOshTJWB6yEOQXFeNMZ6iv/DO2fo
	 VQquuNbfZHhfsy+g7A9rEhVhcpDdIeRlcY4m1AnJfwnbi2uESVoyunw7CY4WkGBg80g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXhi1fn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FFD606A322
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 12:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXhi1fn1
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3130820c88.1
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 04:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796475522; cv=none;
        d=google.com; s=arc-20260327;
        b=CHU/5B5eALB9iY+E7zxHZXLf+33M+apn9y4Xwri6MjT7kgVGIg4O17ZCZZg4o37tKs
         ujzOdEMwn2LxgN5yYwvcakvLM96yoQ36kzxxc6VKO/spmLz1IFpmPzCL1odi1s/jK3JB
         YAZ190hoglulX26XUdIYPQnvybUsExomSOfYyDr6xRWB/urxDddPehzm7R2WzHmOwbNK
         r4GUWie0E4eENtgJmOd3KahlsP9XAGsXjKO69ZdAZ2nl4whZ5NEolZ1B2WOT/bs2Hrzs
         zhD5SsepL8tcIf4kY/xHuliG7F06URTZ9yrjvqKb1bj2jxKhTRE08RdTfc4HZEcZ/97E
         LCfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vEqcil6MzdFzpffb7MvyRtgfwNqyzJZb3K7ES7Tv0uE=;
        fh=DKJ8mu8978zZnKcxwd936NfdQy87dpUbJpe/9SiuLYU=;
        b=mVBUoWRULK0U2jInzJdeofu3fqoWAlEzpwbZwdGOHbktaiQvfuiyLBnbVfwff2wsKe
         BZLyee0Q/qLT6Q++KvakM61uf+JZieVGQyjl4+RsLzZ8UM1nCDNNFhcv/u/zqzNR4VYE
         tjgYzXp6WvKheo7cO4VfHhCvkQTzk1FBvuYMFMRkc4+fIyuivNqWoSo7K5rzWt6XYfuj
         ux18kzNFi27xdeKwH3NXZBe4ZJ+1OqKLDmIhRyShtUzpOn1ybdKJphPgTRS+uDDQNkN0
         ptr8h26rzwpAXvXc9uJtcZYDcSAKijrqRjNjiMNLfqgc/QnFSaU0g94gKQpF6bMeN89+
         VhIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796475522; x=1797080322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vEqcil6MzdFzpffb7MvyRtgfwNqyzJZb3K7ES7Tv0uE=;
        b=tXhi1fn1A7wwATIMkYl24La8eJm+WZpTk9UvuhL9qKXk/NR/JRUYgc+GTtEskgBoul
         2bnLkv6RAmhhM36M583r/cz+/FsKNS5HflD5/QeLRK5MfIN4palt47Gws8AAH8iCg54g
         LkhA/rLp9ZjDtSPv/Nl0Q/UqiLL5sZn74BVLMaFx8fKa0dl3eF0RcZNbRxAHDQ6AS9Bz
         wVuw7N4BVYbgDGTUyegW72A07gmM/CaE7tguza1/H8+f2MfwMnsMId9h30ZhBnQCoAsv
         C0G61VkQOSi+QW9dnv90vjxc26AWxMga2D3ctrg+YiUPOyZtpiQQRudMWRmyPtGZtHgh
         AdNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475522; x=1797080322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vEqcil6MzdFzpffb7MvyRtgfwNqyzJZb3K7ES7Tv0uE=;
        b=g7v9gNZqRtVXLcxdiMtXpS7ep5hy7c3GmDEuXm0I6sys8FR0tshQWmCqfWpToCB99N
         8E/QyfOqQJauSTuI+uf85vkbCjWs7ZwHgWxirEYlOT9DWpINliGMZLtWhxJ9eTZNtddc
         0OV4PNAMYLeKZodjPgoMb/cHRmEbXRpsxx58wZgiIMYG79TPq1zHey0Dr4whOV+GOsvY
         Xw/AQRg3S/2Di5K0oZnCdq34/zElbEeaMQfqFYuP6rqllQeYWkFcrzFLas6q4hT9kmdz
         w9bkXPX4HwlG+mVM2BNm+QnpUU7pcSL2Ru2o+kNEdaM3g5BsrCSxgJhCH+cpLyfx8bc1
         QKuw==
X-Forwarded-Encrypted: i=1; AL+hErGWVqfCS7vF4kUbl+Oe2Winbk0LhfMDUGXeyoCfCVI10318IJOMoBsQwhWBQ2pxVi04XYomhIx8pKE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pIQ3ew0C2y+O7escdNlUCWShCvpBHcTbnYpFB8judLfW9cW34
	D7oCvXJUqf6P3f07A4jj2lyuXCK4ChFZxZzYYK4mLl71uKJeXRY+xbQBVRmlkGnEb4qfoR8F4g2
	sl7QRQrteiMAy4RIeg4F6WmK7kQ/Otf0=
X-Gm-Gg: AZFdTZcX0rt+3O8yPSbJz1qFPg4bfd/6pz8gz+6XRyvAKd2ZOl2SMB3qaDFlFXeRPj7
	vfmM03Kkwww/+eQnlZO6mMYJp6m9mAcldnXEUR5fwLEGq76XkN8NayhGCGmqpVAj8Phv70svIMO
	+S6Ad9GWkT4VlVAbOGOgwq3XoM/mSSxa4RFlqkUbxxHhbFNhtAEAF6gmDp6J0fzbz7HrTsSy5JU
	C3WSdx/3mZ+8shqOLYRmAhK5WgAhYPmnC6Rt26nCzS4c6SkrhVEWxitx9oXPk+6KOvdjLoaNhV7
	1PBfR7RQbHGSWSZByZWBDVNBUbSV4TBdMkD4g1JfKjLRWXq/5UVvNNaoV9hnn6t4eEdGZU1CAB0
	OwCGaywZKyFt9gfjWCTckkGPjgxTcpbS3IUVlR9U=
X-Received: by 2002:a05:701b:4213:20b0:1b5:888a:a1a4 with SMTP id
 a92af1059eb24-1b5d70e42b3mr4946726c88.19.1796475521981; Sat, 05 Dec 2026
 04:58:41 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179630412330.565.9260762935217160800@gmail.com>
 <axKAfM1uEnYL5x_n@infradead.org> <179644866020.268.4885883217145755379@gmail.com>
 <axO3TkMoDOKFxWDm@cronus.toxiclabs.cc>
In-Reply-To: <axO3TkMoDOKFxWDm@cronus.toxiclabs.cc>
From: Zheng Shuhao <viennaoffh@gmail.com>
Date: Sat, 5 Dec 2026 20:58:32 +0800
X-Gm-Features: Aa3M54qy3e4LWxZnSY_DChAtn-nONjpjhScLcZyYgy8NeFzB98ZkOaxi4-PMScw
Message-ID: <CAK5gB1hZGSrmErgVwMVFTiQ9JfEmDGv-JUJgTZjPHOUG5-bjnw@mail.gmail.com>
Subject: Re: [PATCH v3] xfs: fix slab-use-after-free in xrep_newbt_free()
To: Carlos Maiolino <cem@kernel.org>
Cc: hch@infradead.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	djwong@kernel.org, hemanth.selam@gmail.com, shinsj4653@gmail.com, 
	syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry...It was my fault.
I will be careful.

Carlos Maiolino <cem@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=885=E6=97=
=A5=E5=91=A8=E5=85=AD 15:03=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat, Dec 05, 2026 at 01:31:00PM +0800, Zheng Shuhao wrote:
> > > The email format is a bit odd.  It obviously is a reply continuing
> > > the previous discussion, but it breaks threading and adds a new subje=
ct.
> >
> > I was told that new versions of a patch should be posted in a new threa=
d to avoid mess. Sorry :)
>
> This is not related to what Christoph is saying. You've got things upside
> down.
>
> Your "patch" obviously contains a reply to another thread, it is not an
> expected format.
>
> Whatever MUA you use, look at how it ends up being viewed:
>
> https://lore.kernel.org/linux-xfs/179644866020.268.4885883217145755379@gm=
ail.com/T/#t
>
> To quote a small piece of your patch:
>
> "
> On Wed, Dec 2, 2026 at 07:28:34AM +0000, Christoph Hellwig wrote:
> > Using the control flow instead of global state is usually preferable.
> > I.e. check which path can free the autoreap information and treat them
> "
>
> ^ This is obvious a reply which very likely should not be in the commit
> message. This has nothing to do with sending new patch versions as
> individual threads. Whatever you did, you got the tooling wrong.
>
> Not sending patches in the same thread basically means using
> git-send-email without filling the In-Reply-To fields.
>
> If you're having trouble with the tooling I'm happy to help, but it has
> nothing to do what I told you, i.e. to not send patch versions in reply
> to old versions.
>
>
> >
> > > So xfs_alloc_commit_autoreap won't have any effect and we can just
> > > remove it entirely.
> >
> > I've gone through the code carefully.It seems that removing this call i=
n
> > junkit really doesn't seem to have any noticeable side effects overall.=
..
> >
> > If the filesystem is already shut down, the remaining deferred items st=
ay
> > attached to the transaction until the repair unwinds and the transactio=
n is
> > canceled. If an EFI was already committed without an EFD, log recovery =
will
> > handle it.
> >
> > If xfs_defer_finish_noroll() fails, it cancels the paused items before
> > returning, so the autoreap pointer can already be stale and must not be
> > unpaused. If the final transaction roll fails after xfs_defer_finish_no=
roll()
> > succeeds, the paused items remain attached to the new transaction; tear=
down
> > cancels them regardless of whether they are paused. In the successful c=
ase,
> > the reservations have already been removed from the list before executi=
on
> > falls through to junkit, so its cleanup loop has no autoreap items to u=
npause.
> >
> > I also found another route to junkit: xrep_newbt_free_extent() can retu=
rn an
> > error. The reservation that returned the error has already been removed=
 from
> > the list; any remaining deferred items are canceled when the transactio=
n is
> > torn down.
> >
> > I also ran some tests after removing this call. It looks like it hasn't
> > introduced any obvious problems, and the results are consistent with th=
e
> > baseline. I reran the ten tests that had failed in the previous run usi=
ng
> > fresh disk overlays and a fresh log device. xfs/310 passed after enabli=
ng
> > CONFIG_DM_SNAPSHOT and CONFIG_DM_DELAY. The other nine failures were al=
so
> > present in the baseline and list-empty results: four network-dependent =
generic
> > tests, generic/794's EOF-gap mismatch, three xfsprogs manpage-output
> > mismatches, and the same reproducible-image mismatch in xfs/841. There =
were
> > no unexpected writeback or no-space errors.
> >
> > The focused reproducer also completed without a KASAN/use-after-free re=
port,
> > and xfs_repair -n exited successfully. The trace recorded one defer-fin=
ish
> > error and one transaction-roll error. This was a rerun of the ten faile=
d
> > tests, not a new full -g auto run.
> >
> > But is it appropriate to do so? It does change the original semantics t=
o some degree =E2=80=94 is this the kind of change I shouldn't be the one s=
ubmitting?
