Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921624;
	b=yZ/deo6K8OuGh0TS+/1HRK6w3GiI0VDSYW0jAnNDE6gYLS/Y2D73Cke2vspHYX1bWcS4
	 BGGTRVP16LKFFNSr3SWYx/56T0fwqu2sGq3EbyzXVA2O32/gUNjakbW8esf+YIHkBIK3b
	 vQMtz1FFes38uTIzM43QvFkIhehGzPbATLMYR2T0USf1ahdzPXofPXchb4Gacw4MmqN6g
	 0IfJcSCKgFIUXo52pXcR+TUFJGpmS7gd1GFvCjwJzV25FXTxP+37s1aA6K5zFQaUHbVSp
	 MOCwQKxuKAj9h1ffNLGSgFKinPEPCwfmVr4xoRzwfcjcyGZHff9Idbm3NMu7+tIy0nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921624;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=5JM6RlKAUbp//Zd0N/4Ml7JWHzkY1lNAdAwFXIP42p8=;
	b=iSNnqkcoFY6PgR/W4TMRSqjDvxPPk2lkg3TCqZDQhLoz/UOixLzZr+3sCfTdt0qPpqkF
	 08+5c/ydU88W/k5yHvOhy2ZaV597f6VFHWDYv7lhEd8obhBBMgKtHY5Gq3E5GuQFlaak9
	 WQTTDpBfXdCQaC7r8qLQ6FF7WVJbgzszCXMEpp8buX2n+eK0wvzT4EB4ImIiNbG+rCHqO
	 5eITTb+61HtYOC6LBQ1A65nk7pHfIFoCC4c5VQp6rZBCUFwF03PD0AHn+CCD2ODUyM9Gn
	 LE/E8Im0NNr2YvAB6C+xGUaR+rZKdB9Xd8M+SmCk0jUClxrV/2/kOqGw2JVZcgHHR5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=skw6oud9;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7DA606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=skw6oud9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921623; x=1828457623;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=5JM6RlKAUbp//Zd0N/4Ml7JWHzkY1lNAdAwFXIP42p8=;
  b=skw6oud9pbgAi7Z7yytIK+QiPkK9UOXcyrHuX+i+e/dCFGJs3DCSnnZB
   xXETtYLR8QRhccej4TJJC/Qx0a3qs2WG+uXXqcIWNubosJHV0uA6XPKim
   HAbaQVeUy7HapR8IXqNQtHmfdAyadSzEvfm80ATKDwan0twL1lqDfAmRY
   n2o0if6panZ3+xF7MkGKgKHkf7B+CW+YYQnjojq1t577NjmWQ+NiO4iva
   Dzg6RCtM7o+x1RAu/Co2cAa+fOYXKvEdPdnGUDgKOLH9fi/O3vEnJHVZ8
   JPGBfqB509TqkA5WYlNuuAU2Yub7Wc5TY1s6IIOeZXd8//veroGjhjABF
   A==;
X-CSE-ConnectionGUID: nw7LkA3UTZONDPw5frU8vg==
X-CSE-MsgGUID: zmFP5+03SkOiPS3+SMmQIw==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36400004"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:53:43 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:3647]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id dc3b8b14-3617-4e18-8b32-144da8941aff; Thu, 10 Dec 2026 16:53:42 +0000 (UTC)
X-Farcaster-Flow-ID: dc3b8b14-3617-4e18-8b32-144da8941aff
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:53:42 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:53:42 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 03/11] common/populate: add a large shortform directory
Date: Thu, 10 Dec 2026 16:51:13 +0000
Message-ID: <20261210165121.1283263-4-trawets@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A directory created with an attr fork (parent pointers, a security label)
gets a 192-byte data fork.  A kernel that grows shortform directories into
the attr fork space the attrs do not use can make much larger ones, and
the fuzz tests should cover those too.

Add S_IFDIR.FMT_LOCAL_LARGE, with as many 8-character entries as fit in
the literal area less 128 bytes for the attrs.  Older kernels convert it
to block format, so it is not part of _scratch_xfs_populate_check; tests
that use it check its format first.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 common/populate | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/common/populate b/common/populate
index 1acdc7bd..f2e38d4b 100644
--- a/common/populate
+++ b/common/populate
@@ -337,12 +337,21 @@ _scratch_xfs_populate() {
 	echo "+ inline dir"
 	__populate_create_dir "${SCRATCH_MNT}/S_IFDIR.FMT_INLINE" 1
 
+	# - LOCAL_LARGE
+	# A shortform directory larger than the default data fork, made by
+	# growing into attr fork space its attrs do not use.  A shortform entry
+	# with an 8-character name takes 16 bytes; leave 128 bytes of the
+	# literal area for the attrs.  Kernels that do not grow the data fork
+	# convert it to block format, so tests using it check the format.
+	echo "+ large inline dir"
+	local icore_size="$(_xfs_get_inode_core_bytes $SCRATCH_MNT)"
+	__populate_create_dir "${SCRATCH_MNT}/S_IFDIR.FMT_LOCAL_LARGE" \
+		"$(( (isize - icore_size - 128) / 16 - 1 ))"
+
 	# - BLOCK
 	# The kernel may grow a shortform directory into unused attr fork
-	# space, so use more entries than fit in the whole literal area.  A
-	# shortform entry with an 8-character name takes at least 16 bytes.
+	# space, so use more entries than fit in the whole literal area.
 	echo "+ block dir"
-	local icore_size="$(_xfs_get_inode_core_bytes $SCRATCH_MNT)"
 	local nr_block_ents="$((dblksz / 40))"
 	local nr_lit_ents="$(( (isize - icore_size) / 16 + 1 ))"
 	test "$nr_lit_ents" -gt "$nr_block_ents" && nr_block_ents="$nr_lit_ents"
-- 
2.50.1

