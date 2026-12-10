Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921531;
	b=X3+VGe+ZZU2PiGazKezxnu2rxRnQ939yJ4+SgbVpbvxxLJam/ppDQLAhlzQ9+j6V6FN7
	 tRKgC7sY+0qF4H1gRNNDbEttcU8ozGwtWQHVlj0TWzUwA2xLEchdBnxrP5r5P9wQhmHR8
	 cnZQRihvlrtBtiEKoXu8rBmbkd4vRz4RruO2kWareVh4VKs0I8p1CI4unGOXbPWZNmSoH
	 tAUjXWQSyXPjru9zmBUqqEcqbXP/fjRqjpKw1/s5y4YuJQnXJmhnpAw+hlK69YF/p9Rux
	 nhm1/lXHzHOGFfQ5pCT2bQDgEiZn3KKqFDCrrvjX+H11pskKHyTUTvdEUb+X382QPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921531;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=gVVvOVwlC6ED41QBKaGdTMvLcqBiVgidzXayQrD+Imw=;
	b=FozyVvIch9VfRsK6g9FbQTLVAN+pudTufvUjIAgGbsVqtOZJEl+7s5Oogbn97V3W3+0r
	 950i/Oc0znL3+xoLyP8lnw6a91l7TaI1tcEbKIMIiBgSQNetTB9PXA1WjKr9BG1rB3Lpg
	 PqRg/UTKje20ymOwUcu70N2uZ/vzKkj5X3JL0p6TdD9Dw/1srz3HK4kBpecCW+g6+1n8C
	 p0IUlLf/SYZ3ZdSrY32JvRrObi6MFojmNi01QKmvv7cyRhJznq5CQkpuAWtthPXmQprME
	 szYlhpGJl2ga5a2E7UxYU88FCX9DH0Z1HEMmb+IGbulx9tIDndp5jwfPUf7iSn3vC1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YS1yfo6P;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB201606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB201606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YS1yfo6P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921530; x=1828457530;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=gVVvOVwlC6ED41QBKaGdTMvLcqBiVgidzXayQrD+Imw=;
  b=YS1yfo6P+SEz3sWGfo0LzGVj9oUr+R+vkMSynK76r/ykC1gjO5Psqjxw
   I9q1UJlxOipIXUCUaEiw6TArEA69n1xJnJ4E96fqBvov2fUO/GRQbOK7M
   Fy5gcloN7v4yoskb55DH/B6nnfPJbQtPx6ZCgHBDGO87dsHglV7t9IfN+
   dm+4Oj0xZTLvjJVhpVvlagUBF1f+revqvVCnKwDltA/RAyYGo0mus1GVL
   DmTigqJs78AnMK6vYHg68XzYTXfsj57zdndVLtEWOvN+L3iNX9uG6MXgQ
   NPr/B8fpK+tFBtj43wfpnxaRWCcGC9lVPi4QxbjIHzZF6Fso/WtH7CUaz
   w==;
X-CSE-ConnectionGUID: 9FfSZ6ScRNKLypxSEdOYFA==
X-CSE-MsgGUID: yIco7p19RwqtOIZ5gRld1w==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36552427"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:52:10 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:19857]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id fd0f5b83-63d4-4e43-bae6-995fa27d8301; Thu, 10 Dec 2026 16:52:10 +0000 (UTC)
X-Farcaster-Flow-ID: fd0f5b83-63d4-4e43-bae6-995fa27d8301
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:52:09 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:52:09 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 01/11] common/populate: size the block directory from the inode literal area
Date: Thu, 10 Dec 2026 16:51:11 +0000
Message-ID: <20261210165121.1283263-2-trawets@amazon.com>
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

_scratch_xfs_populate makes its block format directory with dblksz / 40
entries: 103 eight-character names, or 1,654 bytes of shortform, with
4096-byte directory blocks.  Once the kernel lets a shortform directory
grow into the attr fork space its attrs do not use, that fits in a
2048-byte inode and the directory stays in shortform, so
_scratch_xfs_populate_check fails.

Use at least one entry more than fits in the whole literal area.  A
shortform entry with an 8-character name takes at least 16 bytes.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 common/populate | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/common/populate b/common/populate
index f3672c1a..1acdc7bd 100644
--- a/common/populate
+++ b/common/populate
@@ -338,8 +338,15 @@ _scratch_xfs_populate() {
 	__populate_create_dir "${SCRATCH_MNT}/S_IFDIR.FMT_INLINE" 1
 
 	# - BLOCK
+	# The kernel may grow a shortform directory into unused attr fork
+	# space, so use more entries than fit in the whole literal area.  A
+	# shortform entry with an 8-character name takes at least 16 bytes.
 	echo "+ block dir"
-	__populate_create_dir "${SCRATCH_MNT}/S_IFDIR.FMT_BLOCK" "$((dblksz / 40))"
+	local icore_size="$(_xfs_get_inode_core_bytes $SCRATCH_MNT)"
+	local nr_block_ents="$((dblksz / 40))"
+	local nr_lit_ents="$(( (isize - icore_size) / 16 + 1 ))"
+	test "$nr_lit_ents" -gt "$nr_block_ents" && nr_block_ents="$nr_lit_ents"
+	__populate_create_dir "${SCRATCH_MNT}/S_IFDIR.FMT_BLOCK" "$nr_block_ents"
 
 	# - LEAF
 	echo "+ leaf dir"
-- 
2.50.1

