Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321417;
	b=TNyT0ltFo0BoC3gDaBoI0LiFZrVUx8roF5GXwtvyUYFUhZyIg+sTBLzqPwvaCRyCCdY1
	 8/Gq9yWZ+YAKxVZAVIY+WkgKjPxA5J7HO4UJ7xvrn8iOTHBH0wtZcDnLzhnF1Uv0sKOnq
	 0mKzW7PXstF2GxzNOssoOz+10aDA0KTNA0JHNBXvggvK74GIK/sVXBer35M6bIXf+pDwm
	 n0XIO8QxWJpM0VwrZT3jsmLq76nb3zff7JLkPtM96b/XRRSbvtTHLLvHRxSKyDqyYAQJY
	 +l8nzNjic2Mf+seWAxnLoXxOjPGzol89btvn/r0zEWdJ/B38P0IgvjoHMFmxNzi39zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
	b=CP7XhPlkTIj0fEpSl3hW1//UUT0DvVXnY9dv2sGDkd5MRnR2GOwrsiHkb83SjqH4WNCG
	 ydq7c9wfh2RhRU0sj0T6Ls+nN/H8wytLS5YQt+NmEEsRc6cTeUhFtNpB6hrqH0d9c/FEb
	 3FdCm4GgvosXXo7GWrrrqMvPtMXs3MjhiJgL+RXMlVLsyIP1vIyQY59YeU+/qzrjzE0Vo
	 pTf58UH/5dWau/D/BjMAtQZkgNpLo/fkQ56r+ZeHk8KsVNYy0I2uen+S7pRswIOV5xqED
	 R74h2Q5BMfdyUoFMgNoJ+6ZvYUceATURGOFYupOqV3dxTVc6TqbvbtqOr9Fcvsjdg8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51CB606A332
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C51CB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so75687a12.0
        for <linux-xfs@vger.kernel.org>; Thu, 03 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321415; cv=none;
        d=google.com; s=arc-20260327;
        b=QoEsHfiikzaWexnI4VPrKBc5PMKeWxWSS0b8SWRGXHMR1Gwcnh4t+ZZaPDbXGaBRlx
         jr505R7fDJdS8y68FvGq104jqtMqd4qAjwopi0jaGrYKo+lKYrIwljI3ohKowCaEfGA2
         SAHRHG3fIKYUTFXFWnlHGSLtqRLTUHjmXcZHgIVPlk3tezgFXnXT6wfTa6g0lvy45mvM
         s7Zye+QMcGCB1Ijd9RUyqGaQFy84GjKRLa1FDc6vgaB5AuTmGTxiV/Hh55PvBtVlWDJu
         L2I1Nym3HRSwXg/D2XArtPnEN5mrPuaWiSgcGtPqC8ecQU7QZRGVZ/rddvZwzGxl6tI6
         4Heg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        fh=Z2UBHHyU+yE6xi2VSLemSG4g2X0ztSSrkJ7q7gJrYZ8=;
        b=fExpCBj9msfgUWQinogWjM7YnLxF+pEeU4pdRVHYzGHAHiLr67yi9OJj/NF6yFt+E2
         Ruygz2qrZD9OE1d4a2DLoyBN0kwIuC5uCV7EgWwRpXhOWdETdD8suAiMPX2km17nTSG+
         o8jDynJHFkyv0N7M09lGNwp1utNNTJ2UOxrWWA8wAoZiO3QDXNN03EzAvCEEb56gpoga
         43tqo4sZXi+QoyEhLPVp3J1lbMqbzxyUs8ntrm9PA0Ej8eT/8o8q34Gysl41jrIlHruM
         ATwo29sEa1Bmzzzdq1ls/Gyjz/BZecTWFAKNWukQv6fTownX32z56PUUZIK5A/eXmL21
         WjHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321415; x=1796926215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=vOCpkKQkj2e9H65CMmN5shnG6hX9vXLXnkjIZGIK08wtcg64PQVYQJuoTO207tcyu5
         SmMo+F7IC1wWSqqo3UeIqJnelvPFGz/WI3Mex/YQt15THMgvvW+2lUkfKVPfyfWWqEEa
         rL4gKGoYyEdJqtlzSuj3mShPwy0HR8GL7zaW//31Gbrwkg3/ebN0jqFEpUXs0bSr1NTF
         27VAPBXDH/tdu8rxXvowqnx4eIqySUiAT+M1NVP6exIMFkn3NxsryPeyV9TVeC+VRPy6
         l6tkVe7xvdg2rQEmfum6QhdSyt7KNYW7B9nOw1GxxR2b5aWq/9QSmblkZWHe8QfA+fCG
         Fv+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321415; x=1796926215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=DJMa1lq0icAN3BIik1taC2nkuR/aq5mvUI/ZqYE5OVRWxXvft2aA9ajbwaJjMs3+LX
         t0j7X0tDJzD3eYo0jg1GTMW73HxW+p7DDUGzCBTzpwxkAHhNjgODZOz8xxx92LDVVHxw
         A3hDWVC2DCGTzwMzPz3KVlp7y+tXq0C8qJwyXURuSGZwfuGQfsbBZcWHZGdo2BmkfSIe
         VU8p7NXWnrjFApM6lUAyVqlCN2LXCL5YGcEN80qJ74JqsRzeuXV9fe6JpX8sQX/u67BM
         NCJ4upNT68ixVowxXjuIIIFdDXUa+2X8yjY2HrzoCzMhPcBMawgSiw/WGZOvF+q3mK0C
         unPg==
X-Forwarded-Encrypted: i=1; AL+hErFx6XCW1eEW1jMqb9paWiQUHH7BzUlu6a9LvVfrAD1oBicOQJA1R+fe0GjEDMYmXewAZxxyCzkcLrk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/EZzYJWNPCjhITtU+UjrkoH7QBnhV7JNOdKLGub1B3Iz2SN32
	u4x7DYajY5djZPogMN1d1hiDwW3Vqw5lvilR74YBRe9twpq/K+WxSZqWEfOQjibtWD1Ic8F0uW1
	kPhaFPHdu3utMTMO6hV6ms74dh4+EsbI=
X-Gm-Gg: AZFdTZdLpgnWRUEfNc0o+31VxNlTDgPzmjjPV4Pq5ok1NBOPMOQbRXROk6+A/znk+jH
	0QObpfuNrpFe+HzHJqRD3dwhsSrpDYQE9wy1ARYU0gR7TzlOT/VUi3maCgFED6O1XHTWlFJnB+A
	1jGaym6QuTJZ9Wid50joi37Kv2lbRnI3bw+MJ4OzqzKXuzheiMOqTgzX86iWTTm7w12rNUsOci0
	9sy/dzZ3odFxsO7lGIuJloxf3SSjndpvWMd8D4ePeWQBEXlUsDk67q2yD8v7L8nDJOSYxw+2Mvs
	r2L01tjcfCriaZRrPNOQpXJJ+5nNiMZjE7XhF7b4WRY5qH7DYRQwRZybz18BTqfqvt+QCi7GpVR
	egLKY5XFIsbEzGH+v+rtzD1NzHkGYKPZAB/dKmQPfQ416qblJHEr4bNar9+k8fj7B5Zm8OQ==
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr23500040a12.5.1796321415012; Thu, 03 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 19:10:03 +0100
X-Gm-Features: Aa3M54ozDn8vu2sXnJS7W6n20Qa7H0eQO_K_34X8igxOncSWvpJqSEHvkF-YoRM
Message-ID: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.
>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
> A few of them can be fixed with the robot-proposed simple diff at [10],
> but I haven't investigated much why it works (as I also don't really
> understand well how overlayfs works yet).

You can ask me ;)

These bugs are real. ovl_fileattr_get() reports the real layer's masks
as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
treats fa->flags as the full set of flags. For example, chattr +d on an
append-only file would clear the append-only flag.

This robot fix [10] is correct: overlayfs does not support masks on set.
Please post it as an overlayfs patch in this series, before converting
ntfs of course.

Thanks,
Amir.
