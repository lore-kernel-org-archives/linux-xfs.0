Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975450;
	b=1mBc4Nu9nI+Uy2pcTTYGb/i7E+kqikkPGbRUH7G/1WicxFOPeMfkXV2U2cmI//5W9uZN
	 BOXgBH01cwFrbUNXHJsEGG079C/GfUwd9SMCFDmBAkI2n9MKH44YKdXZF785ytS0KpSb/
	 Mz2NjUi/dpQAk50xEH18dXHb5ddzgIUcs5QkkajXqbgPWk9mWLQ+j5jYwwYFqmXa8F07t
	 mAaQBd2w+orDoewXwLtKBV8QuADYTXkqj9jwy7QaSV8gG5U0pYPapv7Ucv2zT+aVyFcPe
	 7hv70q3rkr2xUGCzBIwEMZzo4hyVsDEbzHvydelyyiQTJ6YP0VSX3Wi1pDbZCWT3kKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975450;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=JyVqu0AvSzj8iNd09Tx0qxF/GDVYtlKhn3moO7XR/TY=;
	b=0sm0EfEN3QqMcKxjdZE2f538av99qYSaxWKMXNNDVRRe7gW8cVt+gns4OSIlOMaAIKhS
	 KC8WZ1lozzpVMix5FaqgiJ5OW4vofIuzCO2o8zQ1CcN49DB8YyZUtbYBQ3H9O1/4Wx9Gl
	 H9zd6ehUHLCGh7Qmpwg6qiu572EOSVHLKywQ+qMExjQ8L51X0cK13PFNKH4v2ZT/QtMjM
	 aLuPgZwP4j0PRNOO66fUZK+p0kZqC6sPPc7IYUE6E7xChP4RyS4M/ZOlIBl5J5D20qYUH
	 OjmZczybyBwlmOo0+a26ox5gdkT2u2RcGJyIIdw93DPDI43s2ZVxzvuB+noLjIpkdMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FT0TTNjl;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7960606A31A;
	Fri, 11 Dec 2026 07:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7960606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FT0TTNjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=JyVqu0AvSzj8iNd09Tx0qxF/GDVYtlKhn3moO7XR/TY=; b=FT0TTNjl7G9hdJccPcU0Ik+uKw
	Tavy745FLF9d+NK9kn6fWoJ5xU1HapEQr7bV58JyrbrChhy8pGZXZ8PEA15HYg5bjC7JSYT4MZKVH
	njckh9gLVHRXCtqY32x8uTGKMGrgO3d5vM3ekg9MxHaQ/C5d75V5zmXuQPpNPEb3979U2NUUjqKNz
	QWx1q51qKvI0wWjX5/t036iKeFyftjjer0T206DQF3KiWZSfBXKmj5vQTxSwnXioUQz+JCqt7Yc6n
	ql/ml1O+aMpdXc3PElEL/vF9Forykx5P0V2/YpXa92u4z4DAFvRj/fDXQvehtcQUwn2IRS5C3T7pt
	Nibs3pfQ==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvOy-0000000HZyS-3gBx;
	Fri, 11 Dec 2026 07:50:49 +0000
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Fengnan Chang <changfengnan@bytedance.com>,
	Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: speed up 4k dio reads by up to 12% v4
Date: Fri, 11 Dec 2026 08:50:33 +0100
Message-ID: <20261211075044.4000714-1-hch@lst.de>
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

Changes since v3:
 - use a sensational subject to get more reviewer interest
 - rebased to vfs-7.5.iomap now that is has all the requirenents
 - fix an overflow added to the ext4 simple map helper in the last
   version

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
