Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924827;
	b=cyosBJ+NRaj36clrHuGcdyFclp9d8uHQvHr45tFg6zjgLYVKB0olQ+5Yxnwj4/tGPruw
	 /3WxgHg3b1b0KF+JhjPRjznPU4PBnSnQOP47rMAlOPltClXes1naT7sRnPyqmYvSmpXJQ
	 odVKqaJAto6kOwhM6Wg/IXfFT/AZrGZNbt2HcmrI1Brv5Cgn8CkSdMRjz//lZUvIgcTpU
	 I8WbrNFB/MYBfHNp0Hfx4NfbD09qz2iw1G8VYW+XW6Lz1Q+jBWOCtCAv9NiHj6XM+1tua
	 QLlM25Ew3KG3l1GYzUpEcqgLAyh8O+Cuxn0dHu7eQcxegqFcrDV0Ldv3bGp+Qt1SOTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924827;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=t5Xlh9pn7rhW8pKa82uGxFNmF6ryo1gcLdKpKKulLJM=;
	b=qFHS4yar8vyoDQmPKkzhPwdVMLqRYaonpBDoKKmySJCrT/HJLySd5Dxl8SulKNaKN8vg
	 oaX4ZCg2ePFM0CXz6CQJJXrmkykWMTkS2XpbxGtrIDX5rlKdJ1UslKCPCaa7QXlSXp2Ml
	 du0oN+G/Dd+W4XqpiUAmReVK+PILou61CKfpnmaAOul0k61YR7Wy5kY/VGX/0FsWedIzg
	 Vd4pdOeg4z6kFdLSUI7CPE8VcGI8V72Sax/qOIuZtS6zO8FaPtaGRg821onw19WSbH4ZC
	 teD0et/y1+6aTyzTFmPzzxpdLN8Fp36NweeMSTTRmzzCRiuIxVvoSj2kZ/c75vS7IcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qQsJzC3E;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2171606A31A;
	Tue, 22 Dec 2026 07:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2171606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qQsJzC3E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=t5Xlh9pn7rhW8pKa82uGxFNmF6ryo1gcLdKpKKulLJM=; b=qQsJzC3EAGbGxT2tCc+LaWOYXt
	LYMOl3bOVaeb/oUNs7/dbOcrJcWFPgBZ+xeUySLsgZgLS3BjVvaRikYq0lS4aCdTGiZsZb705dbnC
	sIWnkzGUYjx001R03+yn709r4VVPS3BcsvOWmkTliUgdxvLNrCbfciLO3zC8dMLOQjTDW3i1pjvQl
	VBf3VLGOm9M7aA9QJdnCg1l4YjY7zULaw9HyZSW3KgIitrOys/IfLOIims/yVnn5aRlIldvz+OmMY
	32wVS3ZZPGDmIdqR0Jdb+0a2ZleR2i3xLdae4kK7iqtJ6j5EIp8OMozidKabmpsnf05G4s+B8BK0Z
	gCDYhe/Q==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuNW-00000009xa9-0zaZ;
	Tue, 22 Dec 2026 07:33:46 +0000
Date: Mon, 21 Dec 2026 23:33:46 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org,
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Zhang Yi <yi.zhang@huawei.com>
Subject: Re: [PATCH v3] generic: kill a truncate just before it zeroes the
 EOF block
Message-ID: <ayon2kfYZOvmY_kz@infradead.org>
References: <20261221-generic-kill-zeroing-v3-1-b916184ef4cd@northecho.dev>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-generic-kill-zeroing-v3-1-b916184ef4cd@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good.  While the Sashiko comment is technically correct, I don't
see any good way how we could cater for random background writeback
to come in here.  The solution is to not run xfstests concurrently
with other page cache intensive work..

Reviewed-by: Christoph Hellwig <hch@lst.de>
