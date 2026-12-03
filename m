Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316838;
	b=cQ14UvxHHZjnf8sB7OrcM5Dfn46DtYauxNmrrMWMqgalRL/bj9zOwoeavOSyUzZdcz73
	 KJvWtLrS0FciapkVOtkIxOw2Q0y7796e7eKmdzwilzOhEjI6MVFeZZ8B2vmYLnY7kidsO
	 SlnGF20sjf/ThjJi8IZxGdBbcLzgnbZaYeuWM7kR4G3pbaLA4zTl0ncv2T/342N4mM7pc
	 UCpnchX0iugQI6DAWVhGkHSO1xtQLDBndlhxLVjuN+XVytYefoyQOOQgX3sOVrWxP4TPu
	 ajitYS4Rfwh0Agb7OIk7xQ7c+rb2En11iuSpOnXq6MeR5mwras/TybHwpjuY+tBXFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316838;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vCob52VQe5nJcliaJd7OSqdGi2rzVzoO1nGzfn1h+7o=;
	b=RElUcFYIJ1/PElhYvRcA/TPw06/R0v+vNKFKZhns9N7OqQvFr8x3TJr+QwVzV9tRE1uL
	 qcO14ZZkT6efA7a4JF4GQnnQGqvH6N1to4flatc2TtX3bYbQSJ97UqXyYYL4eYs5e9uja
	 sumTLWnpU3rXYMG6PFoFSUwisCSt+tZ+v0zbIm8gSuk2MhB8SF42v+mf8NyvympKtgNvu
	 6t+YTqcOxKz3r6MZ3fRobM07NlLWmlhiV2b0C+I4zuIYOv8GJ4h01H5ijCLoYEhBXnXUH
	 xRgTiVd30YL18ZX8QOwLAvK9v1G3kHVP1lodkfS/q8xYOjOKw5k9DnTuzXmbWuZJJ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oOabPFGi;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=FsJ1pIYe;
	arc=none smtp.remote-ip=125.209.209.18
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C1060A3826
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 16:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C1060A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oOabPFGi;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=FsJ1pIYe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316836;
	bh=VVTutUI/IkpafDjFB2Ut8RBUbu9ZaeVBSSFTo7tqn+o=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=oOabPFGiVjQ1M+Gt89vLtaS9mjkxc3WoKgJ8Enr1klpSuKbmFg0KqDyOUV8nonhfL
	 CaD5iDx6CpCT1L5H86r+T5DcVH8j9aznxHj7o1njEJpVdLshfnbCxdMaUFMdhb1JMW
	 HUs1R0RA6byImaVD5I9sQH6tvcETqWGY2Rtg2xurAM9cjZJ0TZOjlW9CdXbMxIyvC0
	 vdMOtftcqtFBg5cccBnwYbOA7oU44VbDxfpCXNCLH/xghRcpnJTe90X4nTI00o4TeK
	 sXQva6m4K3+R/UJHDKFBaH7LUiknEDY8VDVfwvkXSX4HKx3YUVD6tjeuPLSvmVDc9g
	 IDXdxUfRwNTnw==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id mHPz6R5xQ4uAP5-WV-mzqA
  for <linux-xfs@vger.kernel.org>;
  Thu, 03 Dec 2026 16:53:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316836; bh=VVTutUI/IkpafDjFB2Ut8RBUbu9ZaeVBSSFTo7tqn+o=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=FsJ1pIYeLj/7YQCBxiVLE8j/poUL0uLEkFYj9SCx4NMYb5HvcsjwboDINnlO7VWHl
	 Ifd8kx9W0nuFNzx1MMlewPWCYVQZ3JjAdYFSBPCpybw6dWskxOAyS9Zaa6k8RInJHI
	 gT/TNFwgtgXUKvyZbkeUVgpdTQLkjnF5jBu0blEXWjeuMJpilxDcx5QWFHnYNyvahm
	 POD25khPugDUMwPWGS+5sY39NhyGu+lOtZC7UdB1yoXQVwazgK0qouTnclU2AAQW2d
	 Q0cZPlxBHNNhuLaKhxxxCJ79lBad/h/kyX+i1WH/ERuRfSY+mMjtGIr5EwZT3vedb0
	 JnQIf8KLxDJVA==
X-Session-ID: 0M10C0lWRr6v9TkM2W1m-g
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqK/KoMlFqJZ+Hm9Kqtd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 0M10C0lWRr6v9TkM2W1m-g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:53:55 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Carlos Maiolino <cem@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>
Cc: Dave Chinner <dchinner@redhat.com>,
	linux-xfs@vger.kernel.org
Subject: [PATCH] xfs: reject same-inode exchanges to EOF
Date: Fri,  4 Dec 2026 01:53:55 +0900
Message-ID: <179611520881.292090.11074751423649760368@skku.edu>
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

XFS allows nonoverlapping range exchanges within one inode.  With
XFS_EXCHANGE_RANGE_TO_EOF, however, the exchange also computes two new
file sizes from the two range offsets.  When both files refer to the same
inode, recovery records two different intended sizes for that inode and
the live path writes both sizes to the same VFS inode in succession.

The final size can leave exchanged mappings beyond EOF.  A later size
change encounters one of those folios and warns:

  WARNING: fs/iomap/buffered-io.c:1710 at iomap_zero_range
  RIP: iomap_zero_range (fs/iomap/buffered-io.c:1710)
  Call Trace:
   xfs_zero_range (fs/xfs/xfs_iomap.c:2393)
   xfs_vn_setattr_size (fs/xfs/xfs_iops.c:1011)
   xfs_vn_setattr (fs/xfs/xfs_iops.c:1171)
   notify_change (fs/attr.c:556)
   do_truncate (fs/open.c:68)

Reject TO_EOF exchanges when both file descriptors refer to the same
inode.  Nonoverlapping fixed-length exchanges remain supported.

Fixes: 7dfb218c829c ("xfs: fix exchange-range-to-eof file size exchange")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer opens one XFS file
twice, exchanges two different offsets to EOF through the two file
descriptors, remounts the filesystem, and truncates the file.  The
exchange leaves mappings beyond the final EOF and the truncate warns in
iomap_zero_range().  With the patch the exchange returns EINVAL and the
warning does not occur.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5); the patch is
against the XFS for-next tree at 1ebd141a13ae.

 fs/xfs/xfs_exchrange.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/xfs/xfs_exchrange.c b/fs/xfs/xfs_exchrange.c
index ddb442f6822f..171e0feb3aba 100644
--- a/fs/xfs/xfs_exchrange.c
+++ b/fs/xfs/xfs_exchrange.c
@@ -356,6 +356,9 @@ xfs_exchange_range_checks(
 		return -EPERM;
 	if (IS_SWAPFILE(inode1) || IS_SWAPFILE(inode2))
 		return -ETXTBSY;
+	if (inode1 == inode2 &&
+	    (fxr->flags & XFS_EXCHANGE_RANGE_TO_EOF))
+		return -EINVAL;
 
 	/* Ranges cannot start after EOF. */
 	if (fxr->file1_offset > size1 || fxr->file2_offset > size2)
-- 
2.43.0

