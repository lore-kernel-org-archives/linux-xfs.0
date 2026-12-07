Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635178;
	b=ckAI15+eLJHeQLxRCgd/VXmcILTbUoZdSgU9ID4MgUAxYT7JwYAQT8a4PBZgQ60hidFb
	 ZuS6C/ZLOLsqPRlNrAi9Tu8UT5M/jHczNJ9/L6pYzqUCKO+2R93PbDG+oGy7+vYF0oQQV
	 mIS7INcNIO9G1FaiRbyU9jo/1ickNHhnREZ/frBZUcSMKSBbLfEICfWpYqSvBR5hSOpYt
	 zsMVXQGX5rajiEqAyvK3b3mFyiHncQrfJPe+gG0PC+Yd/DmNUG04zrZ2kxK5n70TLTrL4
	 Lk9xdcZv4KdyooDO0zwL+8S/dKLvx9Z+rnFTYMdf3Ek7pYrSK59XDiSfxGoShoCQFxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=IMHBmCrsEEc3lDOULsRWrZKf0jkleqkmSZOIEm/jZZ8=;
	b=WcdUW2zJ0a8qaneBDxtMTG+EjZ7kpooSKlIE1grqeEynj5Ye+gHTuU7fdRx+SKVHNog7
	 lfOCNBW09yBhkRoavHrI9h5k5z7juEVubSRCapW83LYtfCXCnZUWDAzwrpu/8C+6qVan3
	 k4vRIdSFBSo7MXiG3EROuniJfkuSgilWK/1pI+eP6aMWMlXiKZ9PhIRO1rABbVSYapsep
	 Zp8ocfVM4K0mTyowJiqsw4Q+F9AE0iLUJtNJW59uOPoc3Mx46J9vLAGRM8AhYxBuxdlyM
	 SKg5o7wVdHdZAnQhuM79OxXu51G2n0b3KPAuMS25janCIxRrjSLcYCcAZlfqACO0QDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzAWn0Pw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD3F606A31F
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 09:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzAWn0Pw
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2000755f8f.0
        for <linux-xfs@vger.kernel.org>; Mon, 07 Dec 2026 01:19:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796635176; cv=none;
        d=google.com; s=arc-20260327;
        b=DVu1JKgLefvWmqQia1U9t2ZzS1Q2yET0z1/OK+/9kCZtBZYH34jcp3xALonEs9fgUc
         lWbqHdDWIOtvWyPgOE0UxaA69GZLNov605zJ7EVTiHp1MkRGv0NvuNVxVb3PLEutvpRc
         unxzSJV2hrTAkJ/mw/cfBuJ+2HUHT6nzsWnbsubO4d13mLaEvXb14QUdQuU2sVIUpbsV
         AWwYZpGO9cqC2x3SYfImCnsf+X3y29NO7L0AaPbS/VpNBT6ha3FK0UwnaluFFge1L95J
         atXWSjyhgrYkT+ykUn9iSIF/19tguXmtTcZrYrC9J79GoX2gf9PPF28M5PAEqwM3urm5
         icbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=IMHBmCrsEEc3lDOULsRWrZKf0jkleqkmSZOIEm/jZZ8=;
        fh=jkWJSxuVhb53glP4x/xpfsdDzhMCl9raU+s3/Z6grbY=;
        b=Te/hNmwNQzLu1OvrlnYU4lonZLdPG9sWrGjTgp8guuAdjufR+h5+KCN0VySkgWvFAQ
         PsJ+M02BD2efrYTa6We7r1uSUyUq+8d5N2v0cXu8s23Y3Yhqe+KfSH6/Iq2eCPKRxNqs
         istZR1CYsxr1sv5HS6ywBG/EQGI/vWleeOqJkuFHq85sPcaYLHP2uSyGDrUDRYJa9zKL
         +Yi+gzvjkTBSsw7m97663QM0F3Qvi1I8TddA2FEge5vk8AxVs/10udQV+Oyr3gx3lBso
         bbgWYMnGXAOucVVn/xA1/rG0bj02rR2/TyxKceTMVcFf3MC3uINu8jkXJ43Fb16N+0B9
         N5qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796635176; x=1797239976; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMHBmCrsEEc3lDOULsRWrZKf0jkleqkmSZOIEm/jZZ8=;
        b=GzAWn0PwkCMC7YFnFJ3SfcIWr0SjphZ8HovuhnZZU/bpQ9kEylyJoiPq9FRv1myY5E
         rOwi6N4uNC1f+yeZz2SULNFjCQh1bPCx9otRAb1kG4mn0eZCNuE+iCVqtY3IILzQExOz
         oNff54iYIcJ/pCIlqcqFjPVEUr54DAILM8c7S83UK3qoXrmiDuYVsEKjb6oVCLMpHIvA
         45B5DDoZ8+uORxjGDj5TlMcMX/lC+gzrW05gP4s0oXhx3xm2nEYKW7SqKMBtumOtuqRE
         ODh8XaXTtvJA0iyggQER5mf15KAv8dyz/1Qm7SD6CjJS/rDDOCnrUTe3Y/WQIZyxOPv2
         vm7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635176; x=1797239976;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMHBmCrsEEc3lDOULsRWrZKf0jkleqkmSZOIEm/jZZ8=;
        b=nYsafelQHu62ex88mhqDL4v+SzC9Li/sx4k+mhYOiL61Lj6T3bb5KKgqlya8yBMXdl
         4N5HbWZ4d/agt/RkQe5Ht/VDUZ/0siSK7lUbjntIyXV0rHAl0Pc7HD2w8nTKlYNsCBPB
         wVFp+9IOt7ncDTEROchChwDX2FTFjLlN7FG8q+cNhbOfLykLWTTzUUNrtT+8aiiyiTuB
         7E7mXfb4g7QeiljwdykHb76f0xS7TiQB6fb3L36a0n2q1/IZL5Tz2gf5Kl83a5tcaSVz
         p4xXEGoTFRDf+eS595kNHJtnWWjSIfp18l/aUtCjDIN7SF2zktTJ++dROjR6G1Y5QxSY
         RT0w==
X-Forwarded-Encrypted: i=1; AL+hErH3VyJl03ShLcfTdXiSOOVtsqkUX5TGZ1JyD8YFhpg97rl2VR6IMmdfrc03Fe3sOA/ifYZr1lFBF/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5TidNXgLxfWEaAw25WiWlEpvka0/WqMQVJHnYUedSPxfNcEQK
	+6cCUicYOd+CPIemaxoAfXaZpLeLouipOlKsqpiuBDv6jvTXtAcDA6KEm5YhR0M5f5MpLO3x8BD
	AUnSNl0j8iZh0b6FjRJBVE7XEXUj5Ot71TOPnPZN1Zw==
X-Gm-Gg: AZFdTZd2CX9otIZz5Lp6r+v/JpCgQAw10k+AqSoYFwjvPRFkv3xwWyUH/A95MtMSUCb
	9CTtI5y6mWkYgdblKQzTVu8dzitNFURDyqAzu0Tda0FgDshcNGcMMj3pyQ+v8O+q5PrZCBO0UTI
	C276aL9aROLlig3f1fwOKU+vy2FxzZga3vIFTY7jMpScgg+NFpZpUXOQtO65lMrsR9fFKUZQVxS
	/j4DzywBiALKpP4Buq3LIaYBwkICB93t2Hfjh+9tV7w7KGObVJk84OKv8N8mIcbj7YimfYNWZPZ
	x9bVgQLN9EfIK/rT3/WLGz/1oTfByBcdfvijqWc8B8iT3Y4WpIdtxJ/z6v8SiqjmtHmXqGvECzy
	NVTWyzqVF2jCaPoExtmT5Bi0mUuZ4f8hjzY+G
X-Received: by 2002:a05:6000:3c8:b0:48f:bf71:2ad9 with SMTP id
 ffacd0b85a97d-4d1ea4b3ad2mr18108073f8f.41.1796635176306; Mon, 07 Dec 2026
 01:19:36 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 04:19:35 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 04:19:25 -0500
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 04:19:13 -0500
From: pdaejun@gmail.com
In-Reply-To: <cdc337c8-c9d2-4a58-a8bd-641d3ba3c4a9@linux.dev>
References: <20261112-xfs-hw-atomic-align-v2-1-c90394805e7b@samsung.com>
 <b1fba95d-97c8-44ae-a5be-6d2fba7e7e78@linux.dev> <b34aac03-0d43-4ed1-9561-cb6e0e9c582f@linux.dev>
 <20261113025544epcms2p575490538b97c26387515f8b5fc90c321@epcms2p5>
 <20261116073903epcms2p13ca5bac24c591ae487f0b30dc45b87f8@epcms2p1>
 <96330e94-d3c0-447c-aef0-7c56b24e122b@linux.dev> <fa86388b-0b47-4454-a7e9-82437d17c43c@linux.dev>
 <179660664425.4484.6406670266454183624@gmail.com> <cdc337c8-c9d2-4a58-a8bd-641d3ba3c4a9@linux.dev>
Date: Mon, 7 Dec 2026 04:19:35 -0500
X-Gm-Features: Aa3M54rTyOV-2kuCQBb3y2HF58yYYIU9TM1jcttnHXLzc_5kJycs7e92FckQzsY
Message-ID: <CAGMCw4w8E23k91P1yT1n6j2NS4WGeDfe57AtuTVRe80WHJphYQ@mail.gmail.com>
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic writes
To: John Garry <john.garry@linux.dev>
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, 
	Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>, Pankaj Raghav <pankaj.raghav@linux.dev>, 
	"Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, Dave Chinner <david@fromorbit.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 07:54:49AM +0000, John Garry wrote:
> So would that be for atomic writes whose length exceed the max
> power-of-2 of the the AG size and also less or equal to HW atomic write
> unit max?

Yes, only those. In my test that factor was 8 KiB (262142-block AGs)
and the HW max was 64 KiB. A 64 KiB write in AG 0 went to HW with v2
and would go to COW with the limit.

mkfs.xfs 6.16 and later align the AG size to the atomic write max, so
these writes don't exist there.

Best regards,
Daejun
