Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067884;
	b=gPM9NiZbOm3fJWHHm6JVb7ZXt0emFd/J9BP/6d1X1gOZyvSISUDAkvbY1+ikgd0SnLXG
	 PD0baYLL93FOgKLvwqVDA7BEYV4XTZFxxt57Q+kwQ66elupfztNCPikLglb1Hr0XqKmpr
	 0dAzw/H14jl3kYR8RvdpP8F+UFCUfQewlrDOZZEIHtuFzIVwtbt5VVoAqdV0B8aFqe7nE
	 4CeAvHezgcmUv4OlmhHYsCH4njdk9mG9eOcXyhHAQ/8oCxziNvTypxQALcqpzX+Y4VfgA
	 eoMM7yG2awYDm4TeMiveDtwFNEDO107Ou1nPdHxm+HKaHB+cpSFFCenOXxaBBFAdNEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
	b=TThwJRf4qJDpBv/mPxZjHZ3GvvKlQbBIGJZrR8G684d+iHylJzlEBwEZGbSOoInNiO8b
	 Y5HgOZKG+kz9j6p1irRn3zZcAocfCiZUhLxxtA6AI/QSKDa8HU5ruVf0XINskBzVry2pf
	 Bcu/6FhK8XldQtBXe3am+I8eGtP/gGffOSFaEFrdSVSSnvtF7lxHYKI0PTsPWNp9esOLi
	 EQFRuZeOSo3gh1fwNda3eE+SDpXhPBQsk8bG9TS1fDEjv1wvjTMqPNaJIle9cg21YMeRv
	 v5z3+SH6xXawb0klLtRsa9BKx0eorTu2tvuHuBHm25zSQT+gDaQwr7LGf6pzvOMxXxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/ex7EjK";
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5B8606A336
	for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF5B8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/ex7EjK
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ab4354db11so107558211fa.1
        for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 11:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067882; x=1796672682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=u/ex7EjKM7C1tp695lQ0hQqEx717PbIy4FwKfZp2plMIWCC1x/+klMCtUlSWFC9kuO
         EiBGUTbHrUmAilPLFX54YvvqbAWtxsFBJEPdRNOW8ZZZKHH/q8HpbO6gyqoq5wzbAuUm
         6El3/AmazS5PDFg1n176/BUwRLk2AqN2rLXzOI61gbVOf8YpjPIyVABPQLs9OsDl68m/
         4UaioNJSJ4luxtKzx2e5mw2FrxTttImI72cBx715BXIgt4AOonYOWYa532kvEkMNpEXj
         7yqzsyMfk/9XUZecxzF3tjO8de+M65k62LL0L2VNj+PbWBaqxOspiz41wwTW0pnot1vS
         g98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067882; x=1796672682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=09EMf24UUtssiRmH+G86dLRMjMzpvUxCLostUDzDKzwSimZ8ann7D2kWm0VE7joySz
         dBBSrpLJv5lPLg64KL2eRd21MVU70ncQnwO3476NdRpKZeHerg4sXowLYd+vCrYrrwRm
         SmyE6z09In7qBFA90fj/znqQrPs2qcOaOuesxI9vhq4oa+TLaZc66iBTmmj8LX20JOSC
         QOU9cL5RN+k5xXceatCWgLpqdoBdWl/9mdJo22oEx3VRwk2YLAEd42qzijLE9/HVAiOv
         f23VXeeFbgocbCrrbGPbAYbXsFDiub2puxS8mFKFsGPaNZUqWUvUxCFfEd0uq3a9sGkm
         53DQ==
X-Forwarded-Encrypted: i=1; AL+hErHua3GkXEj4HUMTAmE/XZk9/3fB+01I4niVA6hsUnXx+stI8z/aRfTHFOB4zx0D4nrXvfR+9T4N84Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5FaWVExjBjaz2y04SGHZYFXRw5ohOK0ACu/7cn2HafQ3tl88j
	sPkMtsnSoarIf7nn6PYybJ+P3z8Abk3PxJEWFJB7X1mS1DdrjnoY9QIO
X-Gm-Gg: AZFdTZf2kOUhTJiJ6gooNgTht4N2rFVSpfb0Xz9tLG3IMCh/kedGhyyZ3+o0zq7Abdi
	drg2xTYnjqT+S4On+kz8IhM5fHkG+7C5AkJKjZOmZH8S1tVid8lxO6h9ODsGFtBo0AG5QiVxNSQ
	Xuk5uS35bk2f7Xv/JOe2kTPrIhuPNeWtVwCa4O4ba0DnZmTIH7+hxQXvacBiS2FnSbPNduXOUPR
	HA7coTD7hO+4uyEx3rr9V/bPAVcEyuqe1rIsdyylk9EdO65g+nzOhqaO07Avh51PT2y7h2GSy7N
	sHmLCwLnSWm/NH87PvigzXAjTGRHG/tTzqT0PWItS5E836vhWBmKp5mFlIQ/keiPGABoq4Lf32+
	twWn4sGJQ9fEFUBg5fboIzH39QAURg+ghqVh/bUIi6lHzjYotV8mKFi+gDZPm3Bd29CfqllA6kY
	T+KBr8rjw7Imwfzpnj8BlDs1Wt0p9nT0l70i9+hUd2PUz0i4wRgNfyNlf68ME7t2WDZ7GYJedc2
	vTSGZWIXd8ezRuZJ8eJ3AyC7KEMYO/qUBnXdd5IHog9+MkgR+jnB3XphnFr4W3KLnEIwI1aGneM
	60aTgDd2KUn5To/zDYsY77tDSXKzFhRl04F+Yv4p/YpTu9ZSLHeRCibglTjHsvD/pVz/qO6ezCl
	ORke/B7dFtNLfMl/6911+KGDsFav2NgbiueHtkvaqoaFKeyTLt8aqxO4TIVw=
X-Received: by 2002:a2e:a805:0:b0:3aa:f8c7:d10f with SMTP id 38308e7fff4ca-3ae7f8d52a9mr93907481fa.3.1796067881691;
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegc87delgtevwp-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9c18:5f1f:cf38:e609])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afa4fd8fe9sm40821241fa.2.2026.11.30.11.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Mon, 30 Nov 2026 21:44:35 +0200
Message-ID: <20261130194435.61572-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
> Hi, can you try with this diff and setting both get_only_masks and
> has_masks to true in ocfs2's code?

Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
flags again, so the may-share series can drop its VFS patch.

One case broke: on a reflinked ocfs2 file, file_setattr() with
AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
old_ma->fsx_xflags, which then include the read-only may-share bit. That
bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
where fileattr_has_fsx() rejects the request.

Could you fold something like this into v4?

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
 	/* RMW filesystems expect to not have any globally read-only flag. */
 	new_xflags &= ~FS_XFLAG_RDONLY_MASK;
+	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
+	new_xflags &= FS_XFLAGS_MASK | FS_XFLAG_PROJID;
 
 	new_flags = xflags_to_flags(new_xflags);

PROJID stays because the code below reads it before stripping it.

With that line added, all my checks pass on xfs, ocfs2, overlayfs
metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
rw_mask returning -EINVAL as in your tree), the may-share series
without its VFS patch; x86_64 under QEMU.

Thanks,
Lauri
