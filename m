Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297421;
	b=ILU0pC53imfZUJS02Syo3SR1CzOlZsIwGnyr+XgD9LHa8aBZZcK2tjcUY5JXbFDQ1vn2
	 qoYpyqHPvGYtKLs6/FIvlZ6d6ER5gmdENmhMTA8HfelIjNzzBuIgKAk0AipM36TMX6fU2
	 MeZtAz8hOSD7oisUmjFt+j0vdTl2YjTM2hEQwTo/WotJ7j1qfTmrzOYBD6brOvKo6Goab
	 q7udzFsrsBC0ttb27Q/7cTFvLwb082sGiCQto1/bZp92ZzSk6WlFwb/La3Ee1QD+OjLhC
	 CsqVnx0HwXkf9kcFIqyb75/i3UtJV8P6ha43689+rJvUJm40Hi6xfou2BjwCObhCBDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297421;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9pyVcxQGLJMr0LoZzcNf6lhBUnzqTs2hPQR+pSz33JI=;
	b=xbOaSUwOw7Aq5R189/6fBK69xX+IJMS2OAnYFzE3cB5EUZkV8SHq/NTvhkIITuE5QCjo
	 XPWw8XPMYjHpJYGpr2U+VPSZpFAmQpbF5yOuDA1STLT1TT1YNMRKZ3LfFI4gdlFHDd/jI
	 2A4xsxZ/OkOgIeEjY9JkodIoWAow/ksaIOoxdbVmcKwAX9c5jcL/r2BqgWsH5qh1G5o7J
	 qKvrjx7lZvxsyIPr6IY0Zyv0hR5tqaKJaPURnrFTwDlowYmY/eBN1O/XTtMfHbHirW+TJ
	 qPlimha/wrCSiYzOA+wCaqJtzvbvE+fLa9Lnf7lUQuLf3FpKERMNG1XH6e7/3+/0Ggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Wle14pYd;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4DE606A324
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 01:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4DE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Wle14pYd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797297418; x=1797556618;
	bh=9pyVcxQGLJMr0LoZzcNf6lhBUnzqTs2hPQR+pSz33JI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Wle14pYdFTR4qgs/4E1OuHF+UPVwVzXku7Y5oFYpx+pcarb6AYUNdOJ+efxKwL9iP
	 d3Y1uTTFdaQcit6bDQjhaGd8aDXM5ucBQqbSf+mIkXZN827humaoTpUNQzLmHw56aF
	 LTSnZgXjms4DkuGUkT/ygfcwBdwLcZ2kpmFvsIxShBAxksWIZY5q0IF01lcCu/vLvf
	 5N48exeyscvwE2vBjAkGvpmCJxgfMAx/5o0iADwgbIi0J0B4G2tPYjEcY86wXeE3im
	 1PGjnF8wR/66hqnF6N4WSpv9+sfIa30FPe3MLgYNR4cFqDozr0gvRHur57KN1qq9xH
	 49VUYriXm1DEw==
Date: Tue, 15 Dec 2026 01:16:51 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v9 13/18] ntfs: zero a write fault's new cluster before the runlist shows it
Message-ID: <179729739995.1263229.8546643500075211404.b4-reply@b4>
In-Reply-To: <ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me> <20261211-b4-ntfs-delalloc-fixes-v9-13-989a44664d2d@proton.me> <ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 7fa0fc3f1ac26202681537b4661e181b6626f76c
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
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

I agree, and I prefer a separate patch too. I reproduced the bug with
dm-flakey. Without the patch, when every write fails while fallocate()
fills a hole of 896 KiB, fallocate() returns EIO, and the whole hole
then reads back data from a deleted file, even after a remount.

The patch passes zero_new =3D true and drops the later
ntfs_dio_zero_range(), as you suggested. The zeroing now runs under
mrec_lock and the runlist lock, so the patch fills a large hole in steps
of at most 16 MiB, the limit writeback uses for one mapping. I sent
it on top of v10 with your Reported-by tag:

https://lore.kernel.org/all/20261215-ntfs-fallocate-zero-v1-1-6f331bc982b8@=
proton.me/

Thanks,
Ernest

