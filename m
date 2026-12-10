Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921571;
	b=0k//jNXbN4HufBDf3wuxcuS/wvyrRiibItDNKcCZkaT4ey0HrWdJLorRe8CGKAHP+YeY
	 TFDmxwtf4cuwRoPtG5ikeeUrFfs+TDo/ubiWeVi9ERM5SVQMPhy+rQs2sQ7wja0idoq5w
	 l4sAo1/+qpZjAmiix4lPQdLc43uPejgmtfEY9c2oVTDICaK8MHa6npe/XBzVq58Cb4Wg+
	 uy2zvuZ1Tmj92U0SQNrfLym4Yu7E1nn5Bgy5MKphwl89eo6vj22PV985xv930h7a+Db+Y
	 nDr4n9MOLl8OrJYxX6kV0YPHsCKXbCN+D/HqKrhv08pnD1Xk+AZZUUW1qlUTTJllv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ERs9JXAwyAWwJp0vDJCZmOnxPfNJ297zMVMFxqMTeqE=;
	b=RO3t5ycbVhlxh/npi30GYZgEKE/Y2+0DWQuWT24qwn5o+6rSokh9W4VwuYhSyKATAZKf
	 Q40Yu0P3YPha9o6YodJPDlDfZlDW+A8tl9+MfLddzJ/co5qqCm4PVZFakTWpiXlBTVzmJ
	 etNgSPXkjBPvU9wpikzo3jraOnzW6NjULN9/WGTCmTIJ/HsAjGNESx3tt50wKZyFpFm9s
	 YNLa3X0yWOQx0Jt6x+gKM1806mjeGD/0v6v6dp41SYZmMNK2ifQZfXtGHisIZYcQcUDga
	 dUCqasPA1GfdDYlNicdHUJIyjT39oxy+vZKqVW1dyfSkIjc4IsrZdI1pFrpisa35nyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DgvNV1+V;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AE1606A6A1
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AE1606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DgvNV1+V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921570; x=1828457570;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=ERs9JXAwyAWwJp0vDJCZmOnxPfNJ297zMVMFxqMTeqE=;
  b=DgvNV1+V7/0W1lXWtVm2nmz7e82gRwcgomgkfiByAQlirLaTX5Az9wWA
   Sg7lBZyiKzKEnHi1Ctfp3AEzjZbr1R48TgAZPnR10P5wNqZA71Bwm6rCg
   H5MMF8XofaHBAqbJaNxyroFnc8UG1RhYYfpQqm8T00GlbNrbsipNzdmvA
   tuwNj2jd3ICu8+NNxBK+Ue/Rhxjbmpdda7dEVRq7Urm7W7jM4QI6moAVe
   xD4Yx0qyqZ3sE3n4Qgv1Lxo9z4y57WJOrY2e7KR0NLkVRlrbP6WaW9smn
   HdcFlPvsgEU/S3v/AEOA3aB5suMO+co2l9QRxfCzreyAW7lztii5XeDka
   Q==;
X-CSE-ConnectionGUID: IScWJGdgTiSAt9PwPvW3EA==
X-CSE-MsgGUID: 3H/K68ULSzuGI+J2FWAS0w==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36086495"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:52:50 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:14735]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 37ad2db5-61bd-469f-96eb-406ddfc491ed; Thu, 10 Dec 2026 16:52:50 +0000 (UTC)
X-Farcaster-Flow-ID: 37ad2db5-61bd-469f-96eb-406ddfc491ed
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:52:49 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:52:49 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 02/11] xfs/099: size the block directory from the inode literal area
Date: Thu, 10 Dec 2026 16:51:12 +0000
Message-ID: <20261210165121.1283263-3-trawets@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210165121.1283263-1-trawets@amazon.com>
References: <20261209035241.272946-1-trawets@amazon.com>
 <20261210165121.1283263-1-trawets@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

xfs/099 makes its block format directory with dblksz / 40 entries, which
fits in shortform in a 2048-byte inode once the kernel lets a shortform
directory grow into the attr fork space its attrs do not use.  The test
then fails its own format check before it corrupts anything.

Use at least one entry more than fits in the whole literal area, as
_scratch_xfs_populate does.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 tests/xfs/099 | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tests/xfs/099 b/tests/xfs/099
index f5321fe3..8723d43e 100755
--- a/tests/xfs/099
+++ b/tests/xfs/099
@@ -37,6 +37,12 @@ echo "+ mount fs image"
 _scratch_mount
 dblksz=$(_xfs_get_dir_blocksize "$SCRATCH_MNT")
 nr="$((dblksz / 40))"
+# A shortform directory may grow into unused attr fork space, so use more
+# entries than fit in the whole literal area.  A shortform entry with an
+# 8-character name takes at least 16 bytes.
+isize=$(_xfs_get_inode_size "$SCRATCH_MNT")
+nr_lit="$(( (isize - $(_xfs_get_inode_core_bytes "$SCRATCH_MNT")) / 16 + 1 ))"
+test "$nr_lit" -gt "$nr" && nr="$nr_lit"
 blksz="$(stat -f -c '%s' "${SCRATCH_MNT}")"
 leaf_lblk="$((32 * 1073741824 / blksz))"
 node_lblk="$((64 * 1073741824 / blksz))"
-- 
2.50.1

