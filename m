Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401906;
	b=msqzBqN5zqKizhek59UN0Ly/+GneXvADSabfVKmhSA6Enm6nF9LDZDe4AzfZIo1aJj+Z
	 JVzfekUhIJqfrnDjxmxN5b/Tx3HPrk6HZJsbRrLWn3Km9VvA0Qz+ykM6uDpFO/nNlwEyW
	 fcDs4K65TTBPrHtePQe8yTmdXEIh9DF7NQSKnh/XlLyx34N5I9ljbW85ll5BslhKMVOum
	 n2ysG9F4WGtT3R5+28huX0E5m7a8KrECTaii+g1te9sIX/5fqjiyWtFQiA0XOdoOLSF43
	 YRtpuRhFi82ingFANHr04AQnLFpGGnNb5xF+Cjnnxy5hrUsfb6E4HUEZzMpbOpoSlrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401906;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=B2+jJgM5yVFrA23eCrkO9n/heR2os9JbvpT4M+ELf9U=;
	b=UwZLiENo3d1SgavDyngSRk92iMbHce7ELIfQKB5cv5ZFc1Y52b+oPG2zQq6X5LPa3dNa
	 P8IKBGlLcGvudkana+of7tY7ThE6h3SZszel7htfVWfL9M038P1hro6OGsSV15G5t241q
	 r6jLw0zoYjazgaRUjv7gdEDih//HMfWqVQIickeHtgom+JUAwDD6s6A7gcrXgjqaGT906
	 CAYSi2/4jPEJN5QZvvRlv3mObC5VFpGZ2iPuUNTguj+gcsVUQHJ98SBo4jxp8vjwjwljE
	 gTK+Mxz8n5b35PLtAHZN93tvRHdDKP5GbFfhhgceys5ArJYY12EM1OdpRWhf5oOpOaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=172hzBpf;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C88C606A31D;
	Wed, 16 Dec 2026 06:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C88C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=172hzBpf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=B2+jJgM5yVFrA23eCrkO9n/heR2os9JbvpT4M+ELf9U=; b=172hzBpffjwMrOQzXTEwzkiE21
	wHy6RwVzBErWhKeKqrOyDhGfJeorbMo6vzLjg6IHDpOkxD3TCkVg5270xK96/HgeFoCvwZCP8Zi1+
	l6K1EGbma7U0dCReGAq28BCQhFobErg53IQ0cTL/FBcdn9K3wx/hAReszVFHBBmY2qmAimVcvmM4+
	+iyD1G1mDcVpG5nPDXRCu5p9MzcT9aT6FIDPDTUzqR0VrkHOk5cKpogFKFF4oR8zRZ+Eg7GHwIkmX
	pzRm+gwHWJcLrH+TrKUpW56atteSMKkmvDqc49H/AuLhftu1pu4B0ZFMgOx3DgCg4fefbSJYwf8Wd
	173S3q3Q==;
Received: from [2a02:8108:9781:7300:7c08:be4b:c4cc:c822] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiLH-0000000ChAB-2UAZ;
	Wed, 16 Dec 2026 06:18:23 +0000
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: always initialize ioends in the core iomap code v3
Date: Wed, 16 Dec 2026 07:18:12 +0100
Message-ID: <20261216061820.783762-1-hch@lst.de>
X-Mailer: git-send-email 2.53.0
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Hi all,

this series moves initialization of optional ioends from file systems
code (currently only XFS) into the core iomap code.  This prepares
for supporting file data checksums in iomap which will be implemented
in XFS soon, but I think it also generally improves the architecture
by having a more clear layering.

Changes since v2:
 - trivial rebase to vfs iomap-7.5

Changes since v1:
 - send out based on linux-next as both mainline and the vfs iomap-7.5
   branch miss critical dependencies

Diffstat:
 fs/iomap/bio.c         |    3 +--
 fs/iomap/buffered-io.c |   19 +++++++++++++++----
 fs/iomap/direct-io.c   |   13 ++++++++++---
 fs/iomap/internal.h    |    5 +++++
 fs/iomap/ioend.c       |    1 -
 fs/xfs/xfs_aops.c      |    5 ++---
 fs/xfs/xfs_file.c      |   10 ++++------
 fs/xfs/xfs_ioend.c     |   14 +++++---------
 fs/xfs/xfs_ioend.h     |    3 +--
 include/linux/iomap.h  |   22 ++++++++++++++++++++--
 10 files changed, 63 insertions(+), 32 deletions(-)
