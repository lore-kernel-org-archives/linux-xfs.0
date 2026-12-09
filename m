Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845589;
	b=SxOlyqy9AIY2lvouy8Or+vU2TGvEE2Sp7ZHNC+9c+TWtvtvYL6Fv16oa/RDy80wM9mlx
	 V5CEpDe0utjUjxKI1mrKDxZRI43ik4xtXF6w1Qyjo+6NQwwAYDoxOG35I9v3+x0tipTy/
	 /YF4NJhRO23jmtM8uKCP5ElEhDIEqeVEVnFfhVCmFqAx0C7erCDOLfy2nzlSCLvACNT0R
	 6zGG2cHoV5m/O6fbajfkdBHHjrKQLzvDl1DVEFazQvRsiTPIgAUmSP0MsLv8k+SSSHq0X
	 lob85vWN0emij5lSSKygnC/dPmomYyQcezGOszql1Rg7ezVTQYX7Apb1np492DMVuqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845589;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1RN8bKIrZ3RpNFwkRXwnBuBFV1b6u2uEOrmIY4RzpG4=;
	b=Yj7LgQs6ysQb6hFsIphByVxOraM+g96pIy/8wSgUiOIxVvCmNodNs0xrCIAuqHOiFW01
	 wtbPylhRVOhV+tpaq76hi8IaRy7mNvOIPdiOcVj02hMGX7CxAyp9fjp3sGC+/oihqQcqR
	 wyd4E6R8CRvH8GGAFKgOL3wfF8Q0ZMc8Tq1iZ7WAGYDQLMBpYCWzskuTIiGQ5XSUWunWm
	 1wlkZ9dGu1C0kBG12yk7AkoJA/mzUPAe9tO5IM6nKc7K8zTAwhJsays5Wotspdo8238At
	 IFsySxyFIrPWG1279E5iIAuYHOu8N9e0z0kDFDZf5ISS4ACbPPC+BZ1TT8YDsXNK32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UOI8VDjT;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F80C606A323
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 19:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F80C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UOI8VDjT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796845577; x=1797104777;
	bh=1RN8bKIrZ3RpNFwkRXwnBuBFV1b6u2uEOrmIY4RzpG4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=UOI8VDjTMqFtRZ1FfpUlAo2LX2j6fLTsXDgaXkLJ4J8npuuHrgDSun1vQLQidlfrT
	 2GaLzEfQ0IUZNFZ3cglSNsbsU54XrzQ2BnXb21mn3lUNgS+dgIgaft/6R1MIbpHUAF
	 QJR1C4Aa31DIQGcwDVQKY7nWtWCrsnXZZkHbdFufINyHA1THOl5J7X/g3SD7qP7SHz
	 OFPj5nqKzN6Nu+nQ5mfxqoHCbH1n0E0Wx8sS8ebamtjHMPlitVdaJcXE8SzRMq7F3m
	 zNAFI+7KkjCU/6b/c1Td69WSNkPkyczsLoG1CIBhr021Vb52zTVa+ACSEds8a2HVS5
	 kTuj5BjD/edug==
Date: Wed, 09 Dec 2026 19:46:11 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v7 04/17] ntfs: do not consume delalloc reservations when filling holes
Message-ID: <179684556256.270457.3022257297714866613.b4-reply@b4>
In-Reply-To: <d9e5e344-a073-4c1b-b73d-2f2aaecf4066@163.com>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me> <20261208-b4-ntfs-delalloc-fixes-v7-4-10746df5a0fa@proton.me> <d9e5e344-a073-4c1b-b73d-2f2aaecf4066@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: a68c13823b18008ff7ec7fcdc103779974d800cb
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

Thanks, you are right. The race was there before this series. With
8 processes, half writing and half calling fallocate(), on a volume with
32 free clusters, they got 33 clusters within 25 rounds, and fsync()
of one file then failed with ENOSPC.

I did not take lcnbmp_lock for the reservation, because fsync() holds
it while it writes $Bitmap, and buffered writes into holes would wait
for that. Instead, a new spinlock covers every change of free_clusters
and dirty_clusters, and ntfs_reserve_clusters() checks and reserves
under it, before the runlist changes. Allocations outside delayed
allocation, in ntfs_cluster_alloc() and in the mft bitmap extension,
reserve their clusters the same way. The delalloc check
in ntfs_cluster_alloc() now reads free_clusters after taking
lcnbmp_lock, which every allocation holds.

This will be patch 18 of v8, with your Reported-by.

Thanks,
Ernest

