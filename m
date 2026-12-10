Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920221;
	b=K0KMqwHwalMSunxqcMmR+820rTbjlxtyiYEVggrvWcYNubbquwjaLUdpEOi5H/7VWWb1
	 zxDcTuOtimMEAGnffQRx4gdULnZUCQKBwKbzuTWon0JVOHhYzUFeNUCN05O/yp+iVEVlO
	 Y30QfzfopJRlnhRaKKVrPZhkGOZxY1I/T6Q3CXVCHAFib6Z9nQ4OlJsFIHG0FJjb0Ai3p
	 oG0Hc4JnpKCFpFEm5PT9NDGnUmtOYFuvoEdtGGluP2MPtmJ0neH5V8hoTMgkyu9op5HZ9
	 Qqthwi+5ZDQRyi33BiWUAbAeS4fBa43e2mEcS27mITyMMBoV9DZXmxAV7oqsUY5cmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920221;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=kuIDwhhFYI3N+BHAg1gzpK/qhjyMdikSkHuDEWe1rvs=;
	b=wzE4lgPCy+9rxZDMXsw29qZyCVaczo04TTX6hvXiZBLsSuk1v/waD3sl2UfUYGa9WJKP
	 YWukevH9rPicIgnsEDQ53BcpZQ9ACqH3VDpOZ0jesKosuBuMlz9hhGtrWphy8j7kJdg2t
	 FYkiNAfCCq1tv9m6zMTEr1BTG0IxXwIIy952qDLDIGFwZDKBXmYrjVZUSR7c01ZGQd0Hy
	 Jr8PcCw3Sc4o4fcrFdYltvj4dMixFjG8mEX1aP0DK8Jz1/1Ta4jjJIxUQmQazF5362XXW
	 tpoSgNJqOnq3bqSBIihqxO4MNNJyE81tVp4sDUoSViJmE6AKJ4aQc48r1+JEuJbuG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I20HI4s6;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423BA606A329;
	Thu, 10 Dec 2026 16:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 423BA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I20HI4s6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=kuIDwhhFYI3N+BHAg1gzpK/qhjyMdikSkHuDEWe1rvs=; b=I20HI4s6pnlI/9yQmCll6c/2O6
	Z6I7a2nr8BdklWBvlKCbvEcl0SuH4tiagOMavFUPjwZNlQGFFPUt07A/JHc0jAoN2qK+g9G869GUG
	rhQTjICts5gIKz2pPd61SpokqcL+40mKO89rSyCkSM4VJtDhvUGq05wjCz7/VQZpqn+YWliccn3AQ
	A3eIGAK4oCQR7uZBXpdAV0otPkdpOyMkPxNJyKdqlVE/U7q2PcdDlB4dyDzxIKFesb1PUUAQaJZtz
	VRR799bA8Gs3Ptgp8Uo+VljjhnU30cxTpyh8d0RaPJS4aoQtorNF7ZpyHCcLEndFdTAop/1yxF1lD
	xznNc5KQ==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbh2B-0000000FylT-1r3K;
	Thu, 10 Dec 2026 16:30:19 +0000
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: always initialize ioends in the core iomap code v2
Date: Thu, 10 Dec 2026 17:30:08 +0100
Message-ID: <20261210163016.3875630-1-hch@lst.de>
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
