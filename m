Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840027;
	b=fGKdVL5lmt4ve8HWIVr7AXqt3pp4mO8HSWTTlnkR84jPIQ3fNxudJ1VH6BD4Hvmbk44V
	 r6TLAxws5hv9ihaMhxNRBSpFWXfagkKrgn8ASWi+BC0/hniYt2jEB6frVS9KrhwxB5Rdy
	 lRElOOMESlAJOQWXHEMYFSxwF0AZhSPrHZmZJOhgwMQS1jEXoG9QSbyQw2T5uK1e04gJ2
	 OQIWKlnBh2SKiqe92JkNBtcLfwZyOkOV9U+hbqIaxBR1ZT0/0WCo2BeOfuQWRapdxQ/M8
	 C1TJjeBOnZe0oDNSPrV8xOGD8V9zonCJSCSqFP1xfVtasuV3SaR2VWcg+cP9lqNLk1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840027;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
	b=gysslauHyVmYGXiASN2QR/rNTvtXQX1mq9cjufzA4zunwNyIeYH6BfOXKequWG/ffHVu
	 OJK/diznm1Gs73nGzAwUudHYRoQrqXlKhyV8NUaxdczRh1W9vqgc90MSge7NSdpK98+cO
	 Erp6yBj8kOj+4z2nyt3ed9cIFg+ZPooypu2aa0SRko00sTri6H6Rf2ZXsrATdu7ByKXjR
	 omGrYtwpGkCnLN9FvG9kxQqH3gEfc2mUdFO+t9WGckkGZhKiokpVDavvACCRmJzp/Xhqg
	 5vVsL0V44vfxGeKrMPZi57sh9Z2mdXpQv9RWIlZzLwmlHnwHAriH/heZxY5o3VKGKtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkMAfS56;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R27YqZ2e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3289E606A31A
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 08:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3289E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkMAfS56;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R27YqZ2e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797840021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
	b=CkMAfS56QBx31jaKkT1Rkv7lkap8DRVzt6lMaWoEuGcKE4Pct7cnlZAwlYEhaQSaY2JFw1
	UiodIDBWldssD+mkQn2t/SKRxYSe3DTyjRcPU2OgKgNQG/Ow6pNm1upu1I8qb/VHx5k8Na
	LS58xd+WFbHSd3D4uI4kIHwUSggzmp0=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-607-y7e4iVHoMzaA8S628tXOZg-1; Mon, 21 Dec 2026 08:00:18 +0000
X-MC-Unique: y7e4iVHoMzaA8S628tXOZg-1
X-Mimecast-MFC-AGG-ID: y7e4iVHoMzaA8S628tXOZg_1797840018
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-6804dfffdcfso6348533d50.2
        for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 00:00:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797840018; cv=none;
        d=google.com; s=arc-20260327;
        b=LP5sctSty5M5ccN9Y0+N3yrswhTW1DzT3Sw/wgpaHDO/zTyGY4ykiGoC1ba9RxZy8V
         FhEYfJfWBXqAiKEGWuBLxlzK2PB74jBFQ4gUQJakxeipmMrt0msv18oGG3s8PC91FO6t
         DbPXaF/T+m/JDN7JCoKyUVSecbTbmvkbvE5YDEpsBsIBjaYBL3u2OBySilXw46Lntonp
         1iIeP5NYkuXsukEptmyBzwy5wIxNEz8LPjN92JmyzzhwzkPzmqrhfnIiC4Use0LAcHv/
         g/gjWHu2yNCVo2IhWORDvLn3N3g0nEwuxDJd9dNs9+mPjqoli46BPUeK56ednsXQoqrK
         VfVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        fh=LoeWwcF25uJRHlmrBpbg7gGfDcW8Vpc+IZvynT4FAjc=;
        b=BHsb3oVmFSzRv2K68DUItSBDNQcruC3JqwHxC8B8xG/OvHEDW7HqDCEep1cjfH/ryg
         bft+Jlwb2iwVjFI5woBnjXyNtl5Uwe1aAZ7GfvaBV7acQNinal2/9YQlmMsKKsazOFeL
         QFEtiiYrS3NvLiV/+bO0mNFwIEnAQlj6m8Br/UupODy+BAUasMVTjj8W1rh7boMAmRni
         cebY65xaG005neHaXY3ePBW80B6fQ5xLgDm4hoC+LmSfZWgE6m2m6+5dbI0oU/fmIYvx
         GqnK03lyQsIXPKoIBR6HznA4JZgjfRTYANXRVPpqbmzvxYemkth5q++wdc58L3gqBNVC
         yVcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797840018; x=1798444818; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        b=R27YqZ2eVFm06KWF78aKG7NpSwHjeKQsRdep1coqIw2YzO9JVDpuT/ICaG5Ii7FHV3
         43SX8A4lgULJpAy2bP61hgMttxftfKMAsea09vwclrpQ24uTZcksCBeQdurHDMJsSdM5
         cPVifSi8sl1U5woHZREztLIwqk2sMatcukZCalCFeoZapdYj2LG3Z0Bfr/PCBhMhOi+r
         tEp9fXYZetvq3K9WgBuxbOPbK2S4dmCK6JRnRemUwHp81RwywSzJhXaowy6Fv++kZjR1
         SFb4b4Kpi5gGWmqtR+zG+fY7QoHCXPXbLSGNQdd6ERJr27JDuAHcWYuoGAPSxuqqz9wj
         uyUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840018; x=1798444818;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        b=m8q1rSl0QuXrqK839vRINR/91iHfJNm4NsxsW72BdejPCoadAYXlvuikgbpf6bQ76X
         37Hxju7DaPoiKx5hoSChJuPtNws8Ez1Yi/5G05NWl2xS4ESogVrO37zbstqaKbLhF4E/
         UnsaDA8x/hJQNHOvlQt5JEwi0SRu6wjSjX09FZ0+7bqo+kd5Blm6O4+4S1vDMfAB4TLb
         6OEsCvP0xf3/m4Vm1/zmJN+E8Qig2BtVF9Rh6SR0Xzyu+XZj4TyaIEB+uMmXLY0p2Zur
         6x2tIzL9AcXU9EQyhuw/vTMHKj4DFWvn0Oqmwt6jueUuZWYFtLmkbg5WCeuXNtsSq3Ul
         iclA==
X-Forwarded-Encrypted: i=1; AL+hErGNlUHbjySAg4VvpuXaafHqIjso8APXd36iNGoJTYw82AGDvCoLm4FaHnPzXKiw4ANtxd/zRVuTYx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFw5zKK6u7NimEfB6dKLNyvWx12JuDaA+axjlUmfzO6vkx/+rU
	a0SRVbf5nVykV4vaDm1IpO95cj2neLzNt9zAAKKkae6Xr6pbU87Ky3tdyv0zj6RTIp/uhp4Kido
	CFUo2P536m81NiRz4MDJ/NsUb1Gr0zywo3vDzhBmkWwsOW74QRisWIc7R5/irv87LZHcJmcFtSc
	hTZ1xCIh7XjKs4C2IgcvyCCi8dXcueTfonzw0d
X-Gm-Gg: AZFdTZdnZm94348jLN/Dv4oisM/JwpN6bNinqaoCGAi2feFCdCWMJzE0AgSLlDxugRr
	r2aXczj0xv9leO/9FksocV1FbPRLeb+x9qsBYLVvL4gH2XmjicqDFMpg23xDKN0HJMTs5vGirUz
	mt/+foj7+BDcapv+5mmoQCN6fMyYLNk8ixanIuo0IgDsNNsfPaGPcY9I1vfghUAcuVUUWiCR93H
	mvsTMZxDOQS4JXd9SzvBQn4DnxvD+swgvQWcFGXTJ/san6MrkEZWJ4su/DXuT0vXX+dWh2OOLES
	DlRmhFDofPznlfeZ
X-Received: by 2002:a05:690e:4882:20b0:67e:599:a710 with SMTP id 956f58d0204a3-681d97263bamr1429838d50.10.1797840017975;
        Mon, 21 Dec 2026 00:00:17 -0800 (PST)
X-Received: by 2002:a05:690e:4882:20b0:67e:599:a710 with SMTP id
 956f58d0204a3-681d97263bamr1429834d50.10.1797840017412; Mon, 21 Dec 2026
 00:00:17 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-3-yi.zhang@huaweicloud.com> <ayjMBh8kQxruweoW@infradead.org>
In-Reply-To: <ayjMBh8kQxruweoW@infradead.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 21 Dec 2026 09:00:06 +0100
X-Gm-Features: Aa3M54p7u-KFEogWSewpdTrV66lFHJKW366YQiikAbOn1U7-hLUh9pyQwO1NtCE
Message-ID: <CAHc6FU5tRze4srinrTqqqQM1426ae7Dk5n91g7G6LB-mdt=5UA@mail.gmail.com>
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
To: Christoph Hellwig <hch@infradead.org>
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, brauner@kernel.org, yi.zhang@huawei.com, 
	yizhang089@gmail.com, chengzhihao1@huawei.com, yangerkun@huawei.com, 
	yukuai@fnnas.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 07:49, Christoph Hellwig <hch@infradead.org> wrote:
> On Wed, Dec 16, 2026 at 06:39:10PM +0800, Zhang Yi wrote:
> > From: Zhang Yi <yi.zhang@huawei.com>
> >
> > iomap can now materialize the ifs when partially invalidating a dirty
> > folio, but a folio without private data is skipped by
> > truncate_inode_partial_folio() before ->invalidate_folio() is called.
> >
> > Set AS_RELEASE_ALWAYS on mappings that use the iomap buffered I/O path
> > so that iomap_invalidate_folio() is invoked and can clear the invalidated
> > range. Clear the flag in ext4_disable_buffered_iomap() when the inode
> > leaves the iomap path.

gfs2 will need pretty much the same change.

> Should we do this for all iomap users and have a clearly documented
> helper for that?

I guess xfs doesn't really need this, so it may not want to pay the
extra overhead.

A helper would be nice; it would allow us to document this corner case
in one place.

> (or even better do it implicitly, but I can't think of a good place for that)

I don't see how, and without implicit clearing, we would be left with
some awkward code.

> > dirty and calls ifs_free() otherwise. One side effect is that a dirty
> > folio without an ifs can therefore no longer be split, though this is
> > also consistent with the traditional buffer_head path, so it should not
> > be much of a problem.
>
> This is a bit annoying.  Where in the MM is this encoded?  Can we come
> up with a way to not prevent this?

Thanks,
Andreas
