Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006016;
	b=xrOjkXKqFdilv7nqddNQn9Vs3hX1laCTf39Rs2NgyfASg1EP+4xY6Oy4DD8N8jKJus5z
	 tlJEKf8hvBsdGKlFUbFtLz0QPht4lsLBxu3MR5m2u+7dm5AhnkLyTg5PayvFIA+y1mgQM
	 h/m2jAl/MPD2oDlyR8OnjiU+ZcVmmA4P6KGyHZKcGuQznrixEP0NWS7OjJwi4o/SVma2/
	 B8QTUNnL2xFrsCn2a5dfyWHY2e11DdGb455AhGFwgxTuulBdWsSRVqtxlDgcSNMHz9vig
	 eGFYxO2ZsE1CbkZMY8UzsMY/xRzYJBVs+aLD+InWsATISqkX0gu8vzhD3fY/mZ9Z80g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006016;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=WRdBtHSbaJ7MVk8qxGa3iXRQ8+lFQ69RmA3/qkgrQLw=;
	b=YgWAuGxt0V3nQxPRbqja3MKrGZ1mXcGtzvygxVfbG0HakkHE3FfyZZfVYKqHG59uE7nC
	 GNH+RhVcv1f+scmBD/Zjg7L20D3WVKwdmh54+HkweXHQsguVUnpeumNSW4y3UoZd96ZlR
	 YYvQDm3NiqK0UizyNAiEOZGkbqNTDTC3/vgVxpSV7kHfpg/E83EmSXfjKjnf/KVhitVwM
	 TsZfv61V0+SmaM7u2YKf0KGyBszOYv1aSHMaBmkh1kLBX5m7I+CXqqC6O3kXo4ACKPLXc
	 rwU739tRUJMUK8cJbJXRJ81XivKZwh2Y0DD4PLo6JhqR0a1r4zjuA5XR48Kjw9Dx2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=g8+aembN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CZEES5v6;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFC5606A697
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 16:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFC5606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=g8+aembN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CZEES5v6
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id A02E01301F91
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 11:20:15 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:20:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797006014;
	 x=1797009614; bh=WRdBtHSbaJ7MVk8qxGa3iXRQ8+lFQ69RmA3/qkgrQLw=; b=
	g8+aembNMIe1ahVivxJutg65VRpSLx5bF21dN1u/Gz3ualiL4jre65WBXRhdVeEp
	mbpXfOp7aMjRDz8ZQfr9ZD6NLB/pBP5YBTO/U2IWMdjz6QxbK6btf0z+3wcjklxV
	/oIleEVQMxgV3Iaibbt8DgYGJfwIX4L9unxOWuvx9uEKQ2eXWEpKfqEdeeCMD9k6
	OMIDk7gVTEccAjn0k6/l4gJ2vkrUMeniZNW9dEiZ5fRnMXB18NUYq/FDsGkj7nBB
	V+6wa2yM45QmKXLwTQNEFEQLnDmj9wq7I1YcyRrcxj8GRBPxXBkuqP35dXJNiK7J
	HqiSuNYu9uvmSWmafZfV9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797006014; x=
	1797009614; bh=WRdBtHSbaJ7MVk8qxGa3iXRQ8+lFQ69RmA3/qkgrQLw=; b=C
	ZEES5v6ZBSUEjgsu7peAsZfgO/gOgQ7lMIlSeToNzNyUzgf8OYPC139W030u1QTr
	1HHSTfewQoPBRB+Ot+566U7j6f5SQ+o3B7sjvuY0ClmjcbdpLGkXWnztKtPXnGi9
	utUnKHrm6ERCz7bk1qjVBQjr6qkYu8KxP9tOUJHPZ2WXKa4S5vD21qaeljDo8qiy
	rTrbCmwpvrOXCwlEBueviBA39cw4oHuQ7NQo+XC7NSXi2Ze68SosWhWoMi7xY6FI
	gm2AkKqWLAPC62sP/fJbE5yUYzI6Rn8Y52Caqj16bj1/CL92GDNQAFX03AMH29BU
	cnQ936WB8P7f/JC3SeySg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797006014; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KiHkBm05iat198c/FFmEnTsHPde0cL7/RLhtuNZBEVsbZzz
	v82c2LpOxxLHSNs/w32VQ8MtagcE2zc9fun9LEFgYqnWwqrXV1e144t6EAVmz8ME
	9dRX2wXC0mMjq3XqLHMv/6nEIQnsgY2sE9MmOKA6kGyul22k3V8zLg8iARcs8sQw
	IshTs3g9WwmUgxlvQ4QrFwJv8r3cQGdH6wxo1EPV4fl8IdYaEVjbA/eccQZnQzlh
	/iRnaYz57mwZOe3Ol1yoMnlVo3xXa86/vOrg7INFBJbtqApV8cXlxKY8O2bjgmqf
	LdR0tXda8/UBkxmqHTnzZLzKgZL3MmlnAO+Qv9A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:0y4+2qVkH7wFdYepcrnoDbKDyROrwfl27Eg0O7LNDik=:Qz7BMGxrORNn+9BSbpLbXrli6q2UaJItWfF3ZNtyCyM=;
X-ME-Sender: <xms:vSIcawVSuZGt-6Myp4jpE5Ub2okgVGC8QfTbc7pquzOKpKNwM5K7DQ>
    <xme:vSIca_Y9w1npvpAWmLCHGuYy4MmbGPdP3N8fO-QVAgSOiix7Yoi6N7MDZtVZ-FMg5
    iqMlGQBI_5n6d8Ug3JnPHyEtCh-FfakFJqjbgkcWI6N5_MiZNP3uRjA>
X-ME-Proxy-Cause: dmFkZTFOLm0Y+fDGGcy0A6QOzNhFZSN7gtnN65Wqwo8DEVyqd5Air3MiFBZXUrN9GCmB04
    /KAfqCOVBj0IEtP8jJRXsEcS0Nya/ELGaxxAG91fJfx36Og8Oeb0AeEvY5knveh+48dczQ
    GBmZFEfpLOAPG9TTxjuMZlFnoyAcjqoun2nqo29ZOufKt5bHR4NGOzEIQbVlc4ZQ6NVun/
    Ux5clCjuaIu4qMZ2gLK6i6JLKhGTlfgqh/M8aJAjsIzkaCW7DTq1kUnGU0fKJr/uAHaxyA
    lXZ1Mr9H64i7na62jcJAFzTyxWNxTENmU8FVsJPpGnAURIk9OYgydY9rRiazAUVosTljVI
    xMyjgWPurotROZTqp2FqLmES8iZA3c/Gsz8b4Tkr25r3anaCWompbNdizPX8T6MvVJvISV
    NB5w5y+uVCVc/KUmWVEZmsf1BNwaloTHE/qRem4feyR7FAqE7VU5Rd2+B2obS1U2cSntbN
    dCX/YyDGV3IIHhn6rmrdFFYcBlnw85ty3SuxZiWmdNqXrCgUDzp7nOGeqmTkVKw0pVqfcP
    weCM+1Et9TBnnGQSW+mfB0erSJE0mnpRoqZ0NvSX/9r6sMSlKr7rDzzRK4NtVUWyUJXfdc
    fL7sDH/8XIrxgdIvcSPb5wuzAB9yN3CG8TOobgHyeWu2GPCA7603LEOzJP9w
X-ME-Proxy: <xmx:vSIca47qjDkN8HtVnM0ZEfQYd7yJsfKDaXAKmt99KjFMhtmaA6tU1g>
    <xmx:vSIcayGDFT2RJF_uRZGYsw5oKNZOmNL7QcEP1G2AL5bnQR2FBhJang>
    <xmx:vSIcazA9319LZCJ66_Tu_F2hzn28ACUYVAocq8GmjkytndJFj7t83Q>
    <xmx:vSIca3yzvs2OAxmzfD2WteBhmDN0cWrj1wW4X73LB9EAucOvCetn-g>
    <xmx:viIca3Z5J1Ojnas-sJDJ7i6kz_IFUpWSOuQy5uhzvTTXSX1q72d9GSMO>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D8C52B6006E; Fri, 11 Dec 2026 11:20:13 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A5BJjS3E9Aes
Date: Fri, 11 Dec 2026 11:19:53 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, "Jan Kara" <jack@suse.cz>,
 "Amir Goldstein" <amir73il@gmail.com>,
 "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261210-b4-xfs-fadvise-v1-1-2386dc16f74f@bacik.io>
In-Reply-To: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
References: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
Subject: [PATCH 1/2] xfs: take the MMAPLOCK in xfs_fs_commit_blocks()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

xfs_fs_commit_blocks() drops the page cache of what a pNFS client wrote,
and then converts its unwritten extents.  It only holds the IOLOCK, so a
page fault can come in between, find the extent still unwritten, and leave
zeroed pages behind.  Reads on the server then return zeroes instead of
the client's data, and a write to a part of such a block puts the zeroes
on disk.

Fix by taking the MMAPLOCK as well, like commit 23ba20ef280c ("xfs: take
the invalidate lock while mapping a pNFS layout") did in
xfs_fs_map_blocks().

Fixes: 527851124d10 ("xfs: implement pNFS export operations")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/xfs/xfs_pnfs.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index 945f7a3e11ca71..de7b8ac884fb29 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -320,7 +320,12 @@ xfs_fs_commit_blocks(
 	int			error, i;
 	loff_t			size;
 
-	xfs_ilock(ip, XFS_IOLOCK_EXCL);
+	/*
+	 * Take the invalidate lock as well, so that a page fault or read-ahead
+	 * cannot bring a range back into the page cache between its
+	 * invalidation and the conversion of its unwritten extents.
+	 */
+	xfs_ilock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
 	size = i_size_read(inode);
 	if (new_size > size) {
@@ -394,7 +399,7 @@ xfs_fs_commit_blocks(
 		error = blkdev_issue_flush(xfs_inode_buftarg(ip)->bt_bdev);
 
 out_drop_iolock:
-	xfs_iunlock(ip, XFS_IOLOCK_EXCL);
+	xfs_iunlock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 	return error;
 }
 

