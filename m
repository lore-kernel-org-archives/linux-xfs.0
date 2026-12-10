Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917771;
	b=A0HGLk1+GCkoPnwwl5NvZN0XwJ8X8ZiOla248ADTaAWii+iOiQzZuO9VjAxXXIIpRqIP
	 GHSLhVhpBzjXWre4lZSsLN0cB3gNNntIGyNfYJltFScczyxz3F2pAZmzASl1x764exBis
	 Pnd12Jen4oWV8vyKIgs1pMhfSsqQStkshUHa/RaiD8DUfuC02HCdOPacXiXem8nowiRT2
	 dwnrk9R/jFKHQA/5jOZmckZzKRaCdag+HxJ3RAuJcaRjOODGkkZD80HQV5+xrIaxoWIV9
	 916b3mJj8W8ua1ViWcGQgQPE3VSsszljOKajJJCBp2sdjopcYqf/cktFPuSmrevMp9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917771;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=Yai77I4aj1rl/3Q9tbia5fekeRvJt2zVqJR9mlKPxzE=;
	b=u5M1UHMjNOvMCGbPTLlfw+vwOqELC9IW3A+B9xt7tE8aUGPxAOVzRMmTiNoZ12RdYwrC
	 CE6BkP3LnDis2742H2TyQwJAigjaf9g3kMd2ArzYZT/XNpBhdXfGvR89t8/8mdJ7e/sK5
	 gV4uDJlRukLBWMj1DzJlDuphZUMnnT1VKUWlXa61gR/zQ5q8JeEHEC8zwW2UBLnxi5dTR
	 +Micsc6y+6g+hEyLn1BplJHob0xvnJKMB7SmDB6c+cO8EI1ahVYI4JVDPgzvO5uMOkzC8
	 riW0gqbSEQXLjUoWsYHww79vCE47VnmIpHkGjpjZs6mKpvoWCyAeFbpWaJ7KwUldKzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ngx36Ols;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35DD606A31A;
	Thu, 10 Dec 2026 15:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ngx36Ols
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=Yai77I4aj1rl/3Q9tbia5fekeRvJt2zVqJR9mlKPxzE=; b=ngx36OlsbwTYQpx2EeL0UxwecX
	Tqa+5+6fV3V6UxwULPdeJMRgKQ8eJ/O9S5nhWfvAfI4jOTsQNOMRyemn1E1LFziKWYeY+o8nkoaaZ
	K0H62QGToLplMBTMFMFse0nKXJkiZD/Me+m3siZA27jo1VD61PI7ApB4KZtjBxFv921mstWeo9kNS
	gEPCkG4Q3R8F64EbVyLuvoIt35GlIF4Gv6SUMIPEWPYs4d+4W5DSNJggZ2kIYV8BszUxEI5NVhi/Y
	ogFr/TLi5d/lwxf36D9UeA0qq5q3qgVE5gHkdapW1nS52rV0Ye7GMBsT9OAwgfCzRw62z2F98vCTH
	1hCcijwg==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgOf-0000000FpOE-1Mwd;
	Thu, 10 Dec 2026 15:49:29 +0000
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Fengnan Chang <changfengnan@bytedance.com>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: optimize iomap simple dio reads v3
Date: Thu, 10 Dec 2026 16:49:17 +0100
Message-ID: <20261210154924.3831950-1-hch@lst.de>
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

this series remove a bit of dead code and then optimizes the iomap
simple dio read path.

Changes since v2:
 - don't mark ext4_iomap_begin static due to the new kunit tests
 - remove pointless asserts
 - return -EAGAIN when noblocking reads need to read the extent list
 - update the comment to indicate that iomap is not pre-zeroed
 - optimize the argument passing a bit more
 - send out based on linux-next as both mainline and the vfs iomap-7.5
   branch miss critical dependencies

Changes since v1:
 - combine the two previously sent patches into a series
 - improve the commit log of the second patch

Diffstat:
 fs/ext4/file.c        |   35 ++++++++++++++++++++++++++++++++++-
 fs/ext4/inode.c       |    1 -
 fs/iomap/direct-io.c  |   33 ++++++++++++++-------------------
 fs/xfs/xfs_file.c     |   47 ++++++++++++++++++++++++++++++++++++++++++++++-
 fs/xfs/xfs_iomap.c    |    2 +-
 fs/xfs/xfs_iomap.h    |    4 ----
 include/linux/iomap.h |   41 ++++++++++++++++++-----------------------
 7 files changed, 113 insertions(+), 50 deletions(-)
