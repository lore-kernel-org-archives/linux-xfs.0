Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995637;
	b=z2x7krcvUmE+2XPPVD/op7FQnVdlNDoJjP5U4nsEn3GR5qjmOcOr2+gCckmaxRESFUul
	 6AAFOUkx+xGI01/vUsryc541lqT7uy2QsjFi8yZ7EHEenLiOIYsG+dmrBQ8l8Zi2Syoat
	 9bfXa+lym1dHOaVAp1uvQFrTd7D1upsuM7qBGirr//XBNEgfrF0003R4QEfgDbbUUMe73
	 uuwILFgCVdXU9bLWcTQMs1vBj11Rx5z6gbQAmIvBM1tcOGc1QV3QmLG6vcJZM6EbvYiKp
	 UpNPMY7dztHxB8uIXTOmmVorwzwqOxNZseAGid+5lCK7vjkTwWEfsDyzHm0Ecom8jCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqzE7Y913xR9GmGFa+xbXXt1JDr4HtBm31hIMHtaeUc=;
	b=kdrLejLFz2TnFTNATL+Mm7h4DwHntiB3ZVMqW3K5XIKoeMUiSFp6BYvVU+IhulauT7FR
	 bQOlLG8ejKxko4k8aphdAfSRx2VkgACngOHElmWFk9GDLgaAKjBa4seHAXhe+OhkjqcEn
	 mjN6PXZTVXEp2FCc5/9iVZDEfOpmgQoe1oYgPiOHQYyVaD1WjBQ2AekjUKYhHvLr+ohwD
	 UbjaqKCYBkyl8ePq/eFR5o97fDcE5kioGBUaMZips4YpztYZ2EifnUtpql9hEltwQFhgg
	 2howBMeMEM77QFhpa88jXFkDyazDi3rDcKeJaeuxTZKGSN09Q4KcSU3SDnGTBJrhrLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anqc9Noy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66547606A33B
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 13:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anqc9Noy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49F41F0092B;
	Fri, 11 Dec 2026 13:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995637;
	bh=gqzE7Y913xR9GmGFa+xbXXt1JDr4HtBm31hIMHtaeUc=;
	h=From:To:Cc:Subject:Date;
	b=anqc9NoyaNHuz7GLk67kScZ4WXCsxrrCV8dwJ3dW9xAUBOQ10wFLBPGeLq9KB9+5h
	 dyeiv96K9mvjZfSfvIt9c5kDlMdbnAR1DeG55r/DDFkDbcvg8EAD2nsAkMcdN1NnBh
	 L7giBM4Rfpg3WmnW+0r1mgnhtIa5zCbeRlAL4tAFEYUeVtqki5HTO4fCXKdkjM7ESI
	 ya0yzzexYpuTD9RBCIAPOUMJUd3vdnqkMBbed/ATRTyT5CYC7f6rxz/l2pBz3dSB9b
	 17BMjhYJJHm0wL2/LBGylYPN3NtTUPKCSaXbbgGvTVPsseNvlL5iL0Dqgd4+UX4Kbm
	 bxs6ZnIe9qY9w==
From: cem@kernel.org
To: cem@kernel.org
Cc: hch@lst.de,
	hans.holmberg@wdc.com,
	dlemoal@kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v3 0/3] xfs: a few tracepoint updates
Date: Fri, 11 Dec 2026 14:25:10 +0100
Message-ID: <20261211132703.430929-1-cem@kernel.org>
X-Mailer: git-send-email 2.56.1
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

From: Carlos Maiolino <cem@kernel.org>

Hi,

This is a new version of this series, changes are only applied to the
patch implementing the xfs_zone_gc_chunk_class. The other two patches
are exactly the same.

I reordered the patches for this version, so that the only patch under
discussion is the top most one, making it easy to apply the other two in
case we decide to not go with the patch 3.

Detailed changes are in the patch.

Christoph, how do you feel about creating a private header for the GC
definitions, perhaps xfs_zone_gc_priv.h? We spoke before about not being
a good idea to move them to xfs_zone_priv.h and I agree, so I thought
moving it to its own header so it could be used by the trace and reduce
the amount of arguments passed?
Just an idea, feel free to ignore it :)

Carlos Maiolino (3):
  xfs: add a tracepoint to track records in a zoned GC victim
  xfs: constify xfs_refcount_extent_class record argument
  xfs: define a new xfs_zone_gc_chunk_class

 fs/xfs/xfs_trace.h   | 48 ++++++++++++++++++++++++++++++++++++++++++--
 fs/xfs/xfs_zone_gc.c | 18 +++++++++++++++++
 2 files changed, 64 insertions(+), 2 deletions(-)

-- 
2.56.1

