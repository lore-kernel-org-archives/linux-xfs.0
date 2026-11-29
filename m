Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958630;
	b=JG05yqac3cpJA3Kx1dyjD/34j6WpshsLNUh+FAVmbGtgEsCETNMgyQPj6tZ7EurD5ckp
	 yODb8+8iCjjNZ31YtZzP+HSaIKnnPAmQEtKkIkuCLq2vdhAqCNUERTQo3FHHo/abBJG+B
	 ajsBD7XupTxy+mxvKlRLK1D65hZLuoCtg6GfYaMz+nFcJ9VQ0G1uZ0q925GCoTvlz7T3f
	 VntRUOdtyv2gfjPqPaOpAnD7jUEEuk8aYpNDaDKmFIZyLhAQv8w3PF+kgggeyID9yjoJU
	 iAy8a5W+noao2NiUZ7jHDk8jkeAVWNdNHjgpdIKUMU9u/Q7D2j23VXjHOGKoGaTZy3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=UYyubKbkGKqhzIw6voszTOYbdoDf2fzW+U0HJ6tVmJE=;
	b=uEHVuQXNfhJNZyvplFD+72gwtS0yVDyE9qQf3+zK8JkTUL9fSech6W9jROdGZC6HlLc+
	 sowN6vR0Rt4pjHLH83g9D3GAFIdz3/bc0x+6+tEkNWmx0fjw2g9MSusPR7thveyJgUKPc
	 yW+HN5ObSi2tUsHK7a7gLYiS90EA0uW/7l+61AojyZNPPiq5xySN2r1cGrtWjf6zeeKow
	 yVCaA0rSbZj6ExjUuybBysMEhPilw8zT/OXSveQC+CtSyvauQP5muYdHIRUauNMdp2ImW
	 UnpMgzKQsL1C+fIAXcxaJCEuztaMNrk8208bNFkHDavVU2taFeYvRtBpmbFOGDwXNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01GDs+ZT;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664AC606A325
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 13:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01GDs+ZT
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4347205f8f.1
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 05:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958629; x=1796563429; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UYyubKbkGKqhzIw6voszTOYbdoDf2fzW+U0HJ6tVmJE=;
        b=01GDs+ZTc3kDIrASsSG0zGqq6bC9w64t6d9euqyTBW0C/1CB5F+b/DIe00M3Ajfcm/
         7us4WUCsqQOZfXJHgRQMgCod5J8V8f2EHSaBbcUTVqc0CVxZSQ/wOTHQRN/TC5v9czXJ
         XGRpXEra/VkrYaS3fdk75qeECT1q1PJViNX/8JgNIYjmD/Btcsoj+is8JVr4MSXXITcI
         gOhp5jxFAVVpqlf24Wd6k0fpC5SGvGXbmsA/F2pWnQA5GO0b2J3N6xd9QVcu7fqxY6pQ
         qvZyMBKfTZmUWsCZXGL42km96SjmkO7WuQdyJjkP1mnuSB94ieKwuPA1/PdyImyxBu3M
         j2dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958629; x=1796563429;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UYyubKbkGKqhzIw6voszTOYbdoDf2fzW+U0HJ6tVmJE=;
        b=OTGCw86puax+2p4YFTvcxLUb0G7clTltmRqnkBKamR6X0va2fi1BSIZh/eQupaBWon
         U34LxqME6yskwR8PcjfJBGhhP8EbeIirMCQFuLkUzyrXB0rgZ8f5JVW7iQVvf2QFVArl
         p+6IZN4u8Nk7cZngJ3QuqiDnHKZD3MUOG1pbic3kcPoKAsiziTifXc+sstEBY4qynxf0
         6gMXw9QpCWeXyh7ktQ8oOtpmC8P8vO00cWLCbXage77bUBauc44BJSCwMNbekY3Bsgt+
         gJflmyOYSr7JQV3irlkHSOKJergeVwW8tIkoHXbV+GoW8uD1kerOeY5FAHBYmcYRILwF
         BmfA==
X-Forwarded-Encrypted: i=1; AL+hErH9tVeKURP/2r+SJiTsjZqKrOiHI2G+Nuqxs73OeiqOVXKCq7R3jDV7eaUlYjwkQhV+MxgWO1SWDHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AN7sm+sST4HIeD6e95SDWPhvxVPnrUa3PoYuTnvvHGpnRhpGp
	r/aJDiYNr4UUJfcwPgurQB8dc+TKB2mYdMoZvMh0HQbgq9AUQh54hCZX
X-Gm-Gg: AZFdTZfZFeOBC5SPs5SiDUgZecQOpb+Fto+a+RjZ5z/G37KVhOhbL+xQq/k9/piPl9r
	Cmz20BYELuzPIDZSH2oloIZshwv2iujHsVcxk9FWdnic7k+MdHlQ6g2CPCbx6eiHXu251Qr+SB7
	VMfB7OPRHSpvxvbL1i6aAg0wINoXrlNRWnjeeirp3O1Uu8P5hDj5PKXv5Vvnd+P2QwgG5cXrbFo
	phUrAVvKcagQqXjsc7XQy3zoybuRdpo/5UKeBuzeWs5DIFzqg9LjrzSTVdsIhwgjddN0PEYMWX9
	vgcr52HvCwkxpAgkkzXhK7bF7r3KEshpE4bHtHeiKlnYr2jEbuKCNlPPV2bSDeNO3DVrSMmze4x
	sxNvDBFVDtPGbgf4lJChbYjAAHhYbCIXvSWQD6wrqGsUPZG1b8i/WF1H3sxp43yASPD+M2IR1NP
	ctfYGvsHBjz6aCkQlJ3Sr3eltwOeD02J2n4j6XEzZroKhLtPov92ctDNCwVif7u6C6Zl2V0/z0i
	6ik+1t5Y0ji5MCPCZhK4CeFI1cMBzerjynQvvBHHjGzIl25wqR0pVj9PCA7cQATrYWSbcPEXRh5
	irIDV1m8DYQmb77DHb9VJ4ImcA==
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr52894425f8f.46.1795958628541;
        Sun, 29 Nov 2026 05:23:48 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm64290957f8f.59.2026.11.29.05.23.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:23:47 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 14:23:46 +0100
Message-Id: <DN7Q76TPTKBC.1P3H8EP9407PO@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-2-koray.fra@gmail.com>
 <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
In-Reply-To: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>

--43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 10:32 AM CET, Amir Goldstein wrote:
> On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
>> in the main body of vfs_fileattr_set().
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks.

> A note about RVB/S-o-b order.
> This is not a rule and not universally followed practice, but for me
> S-o-b is signing the entire contact of the commit body and commit
> message above the S-o-b which includes the RVB collected by you.
>
> If this was a standalone patch and Christian would be picking it up
> to vfs tree based on our RVB, the history records will show
> S-o-b: koraynilay
> RVB: aalbersh
> RVB: amir73il
> S-o-b: brauner
>
> But if you posted v4 first and Christian would pick the series later
> history records would show
>
> RVB: aalbersh
> RVB: amir73il
> S-o-b: koraynilay
> S-o-b: brauner
>
> I think this is a more accurate representation of the change record.

That makes sense, I was indeed unsure on how to order them.

> This is definitely not critical at all, but since you are developing your
> developer SKILLs, I thought this was worth mentioning.
>
> And also if it was not clear:
> - You never need to post another revision of a patch set if all that
>   changed in RVBs. This is something that the maintainers pick up when
>   applying the patch set
> - Please take care to carry RVBs yourself in following revisions, as
>   a sign for reviewers that nothing has changed since their last review
(Added yours now on my tree so I don't forget ahah)
> - Please do NOT remove RVB for minor changes!
>   This rule requires judgement and common sense and the definition of
>   "minor changes" may very well depend on the reviewer, so if unsure
>   you can ask, or better yet remove RVB and write in notes after ---
>   what changed since vX, so the re-review becomes less of a burden

Thanks.

koraynilay

> Thanks,
> Amir.
>
>> ---
>>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>>  1 file changed, 23 insertions(+), 22 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 833e03810b24..40d6518f1d8e 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>>
>>         inode_lock(inode);
>>         err =3D vfs_fileattr_get(dentry, &old_ma);
>> -       if (!err) {
>> -               /* initialize missing bits from old_ma */
>> -               if (fa->flags_valid) {
>> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLA=
G_COMMON;
>> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
>> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
>> -                       fa->fsx_projid =3D old_ma.fsx_projid;
>> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> -               } else {
>> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>> -               }
>> -
>> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
>> -               if (err)
>> -                       goto out;
>> -               err =3D security_inode_file_setattr(dentry, fa);
>> -               if (err)
>> -                       goto out;
>> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
>> -               if (err)
>> -                       goto out;
>> -               fsnotify_xattr(dentry);
>> +       if (err)
>> +               goto out;
>> +
>> +       /* initialize missing bits from old_ma */
>> +       if (fa->flags_valid) {
>> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON=
;
>> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
>> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
>> +               fa->fsx_projid =3D old_ma.fsx_projid;
>> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> +       } else {
>> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>>         }
>>
>> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
>> +       if (err)
>> +               goto out;
>> +       err =3D security_inode_file_setattr(dentry, fa);
>> +       if (err)
>> +               goto out;
>> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
>> +       if (err)
>> +               goto out;
>> +       fsnotify_xattr(dentry);
>> +
>>  out:
>>         inode_unlock(inode);
>>         return err;
>> --
>> 2.56.0
>>



--43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawwnYgAKCRDmj22qf5IG
XC2lAQC8sjO2+3RVrVwxqXBqYPDycPhJJOs76ftrtj8C7kYhOgD+N22fSHi8SL/+
/WVxi1icq8/+B1DM2RWVmn9v6Ryzlgw=
=wsyt
-----END PGP SIGNATURE-----

--43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2--
