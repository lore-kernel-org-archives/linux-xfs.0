Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921492;
	b=FKoxgDYjaTeW2X43ybh1rI1MDOIDYCcshDHtv6bLnft41nHgXPulBnI/iDrXZIvl69pL
	 7KwnlmA1I2VODfU7RCI4aVePBADwMzMeZcM4P8NooSZM7MJ43sORzgsj3rQ1b+MQJ/fdP
	 AIeFjGTSNIZIEDOHBvjZDzEZW1bT4GaV9e6zp2+21EoQtgxevX+7RG63QUprCNFox3mT2
	 /CJmPQjlaU1u0BCUO6AygyS4vwRlsYj+/jw8iUwVsDj+pfz9cPsn0HBBu9784HZxq7SbG
	 1vZ6wNDbW9XbVQ36v1WBY/krwUhmp6eBGuqLYf9Xd5hX7yrd7BLe4Gq0Qmjf2dO1Bkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921492;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=0K3/i7DdtiQi2HQYHVX4i0SJf/4qSgA26NHv2Bbd2jE=;
	b=FjrGaBi0gfzDwIjPUP24VN6QwXrA9FIaS+2B0OEZo8y77m76IrilIz1qcgCBSEpO/wID
	 M9XcFTS37lqRYfTc8jTLw7EqBQw3nI12vU82EW0PkXq7AUXUBjpMAMamJFOFozJ8OAx37
	 CnI3R0WGnOWr+H8aOnBDdBLbcmE3u+Qztx3nikuQ60IYYWXwcJ/6bhnV8oYrsBE+kODU4
	 AM2hiOD3EOYXThOwTSobhd8T3S8gTe+THxN1vPM+0Fv4dTv9ze3jN2TqQGiTB6T5w6X7o
	 PHP86z3zyn3ezpOCYGmaPUWhFnqucHrgMyJdTSMADK0OtOwsRkLQmGDz3wASSW+YoYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YN6VGeWr;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E2C606A31D
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YN6VGeWr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921491; x=1828457491;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=0K3/i7DdtiQi2HQYHVX4i0SJf/4qSgA26NHv2Bbd2jE=;
  b=YN6VGeWrCnHwdkdE3/2zhKZYwH6QEr8HZHRbFzebJNJ8jcy/fibowoYV
   7aeec6wjMfgqIf+IEO/7As9HJHmO/N9doMzHw1VdPFqW/Gip36Gp9DADU
   9ZBz+3ZAd1Sx0fvthsYlNX35s++ecfAyvkEqIHpivxqjrhzQawTt6uQKK
   JUOjIpUTgro9ypvvVgAo/vT7hkuTvbCTzTQulI+DJI5ZiCcIBbYKoXLBm
   7utnkQNcZ3SX+8Ieb+yNKS+IyHKTLu3qgqa1OArg0nKrjN7FCebMi3Tgg
   fbFw5sKdyHGLFHMAOD+0Pi156edAvbQGFKvhy4DqFtzxLSnSg1HOpzQB8
   Q==;
X-CSE-ConnectionGUID: 9paIDqylQimlWLB+enR7rg==
X-CSE-MsgGUID: 62r106TrThqKxeEwWYJ1PA==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36552282"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:51:31 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:8374]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id 79d588f8-c0d6-45f0-bd71-dee65d66b679; Thu, 10 Dec 2026 16:51:31 +0000 (UTC)
X-Farcaster-Flow-ID: 79d588f8-c0d6-45f0-bd71-dee65d66b679
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:51:30 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:51:30 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 00/11] xfs: tests for shortform directories growing into the attr fork
Date: Thu, 10 Dec 2026 16:51:10 +0000
Message-ID: <20261210165121.1283263-1-trawets@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209035241.272946-1-trawets@amazon.com>
References: <20261209035241.272946-1-trawets@amazon.com>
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

These are the tests used for the kernel RFC this replies to, sent so
the series can be reviewed with them. They apply to fstests for-next.

Patches 1 and 2 fix two existing users that size a block form
directory from the 192-byte data fork, common/populate and xfs/099,
which stop getting one at isize 2048 with the kernel series. They now
size it from the inode literal area, which works with and without the
series. Patch 3 adds a large shortform directory to the populated
image, so the fuzz and scrub tests that use it cover the new layout.

Patches 4-11 are new tests. They _notrun at isize 256, without an attr
fork to grow into, and on kernels without the series (a probe creates
a 214-byte directory in an inode with an attr fork):

  673  growth across 192 bytes and up to the new limit, back to
       shortform as entries are removed, fork offset back at the
       default after conversion to block form
  674  no growth over an attr fork in extents or btree format
  682  xattr growth on a directory that has filled its grown fork
  683  rename and link churn (parent pointer updates)
  684  xfs_repair and xfs_scrub, including a rebuild into shortform
  685  crash recovery with dm-log-writes while directories grow and
       shrink
  686  fuzzing a large shortform directory
  687  8-byte inode numbers (sparse 16 TiB image)

xfs/117 at isize 1024 on the patched kernel also needs the xfs_repair
fix "xfs_repair: count "." once after rebuilding a directory into
shortform"
https://lore.kernel.org/linux-xfs/20261209030942.3668388-1-trawets@amazon.com/

Tested on xfs for-next with and without the kernel series, at mkfs
defaults and isize 512, 1024 and 2048, with and without SELinux labels
and parent pointers: the new tests pass on the patched kernel and skip
on the unpatched one; xfs/099 and the populate users pass on both.

Test numbers are placeholders.

Pretty heavy assistance from claude-opus-5.5

Base: 71641219 (fstests for-next, v2026.11.10)

Stewart Smith (11):
  common/populate: size the block directory from the inode literal area
  xfs/099: size the block directory from the inode literal area
  common/populate: add a large shortform directory
  xfs: test shortform directory growth into unused attr fork space
  xfs: test that a directory does not grow over a non-local attr fork
  xfs: test xattr growth on a directory that filled its grown data fork
  xfs: test rename and link churn on grown shortform directories
  xfs: test repair of grown shortform directories
  xfs: test crash recovery of directories growing into the attr fork
  xfs: fuzz a large shortform directory
  xfs: test grown shortform directories with 8-byte inode numbers

 common/populate   |  18 ++++-
 common/xfs        |  36 ++++++++++
 tests/xfs/099     |   6 ++
 tests/xfs/673     | 122 ++++++++++++++++++++++++++++++++++
 tests/xfs/673.out |  11 +++
 tests/xfs/674     |  62 +++++++++++++++++
 tests/xfs/674.out |   4 ++
 tests/xfs/682     | 148 +++++++++++++++++++++++++++++++++++++++++
 tests/xfs/682.out |  27 ++++++++
 tests/xfs/683     | 150 +++++++++++++++++++++++++++++++++++++++++
 tests/xfs/683.out |  14 ++++
 tests/xfs/684     | 110 ++++++++++++++++++++++++++++++
 tests/xfs/684.out |   8 +++
 tests/xfs/685     | 110 ++++++++++++++++++++++++++++++
 tests/xfs/685.out |   2 +
 tests/xfs/686     |  51 ++++++++++++++
 tests/xfs/686.out |   5 ++
 tests/xfs/687     | 166 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/687.out |   7 ++
 19 files changed, 1056 insertions(+), 1 deletion(-)
 create mode 100755 tests/xfs/673
 create mode 100644 tests/xfs/673.out
 create mode 100755 tests/xfs/674
 create mode 100644 tests/xfs/674.out
 create mode 100755 tests/xfs/682
 create mode 100644 tests/xfs/682.out
 create mode 100755 tests/xfs/683
 create mode 100644 tests/xfs/683.out
 create mode 100755 tests/xfs/684
 create mode 100644 tests/xfs/684.out
 create mode 100755 tests/xfs/685
 create mode 100644 tests/xfs/685.out
 create mode 100755 tests/xfs/686
 create mode 100644 tests/xfs/686.out
 create mode 100755 tests/xfs/687
 create mode 100644 tests/xfs/687.out


base-commit: 71641219a506ac62bfa231592394265ca812670e
-- 
2.50.1

