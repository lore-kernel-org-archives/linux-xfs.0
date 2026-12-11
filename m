Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032281;
	b=QJARfmioUF3pVGGFjVDthhZRw97hBuC97RTeoqpwa1PEL74VEtLzkgcuMUpamQPFryJw
	 3u5KeM69SfuXYWKVxgMre2UG/Jo/u6bpoaBX2esIKHvOxGdaTO2Btl2jgUFH3Mpo9IbAv
	 bqf+iOuQBTTi7fZ/EmGKCcijH6OPMNkB45rxhDiIueaXCAqxLUuBhNY9uU6TlJm8Cwdo6
	 cv4lOpWecXiABM06BDFpM6MCn9dG4ZdgFQLEqQbzfC0rbPG1K+neePlXxItByDqPokFOJ
	 FiR0S8YQCps85Bj0ixB9DdQEJTpcwAhtAZP9m4N7W95cBROno6LqgfGBnhMWWx0Etbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ieRE3pQ5czgNSBJJG0e2Jc+17wTYROerpEwmIFh8+NU=;
	b=ecE8o4qNxtbmuAy+uVr1N8OkoE8Osu4qP2tUPrnz1uYpj/vEdm3PkbZ9y5Y7uWBqIgcd
	 GQL9OFyuJoSt9OpQB3ifX8ip7CPMBN64rrfTEWYu6jdXBf61L4mo2Qbr2MFvLEb6zvIi8
	 3wLSuVYRYth1vNcqJJA0WnRNXzTUmqREWZmOuyzGJ2n+eqWUdtQkURRqOAKG/O43oQc+s
	 cYKDgKskS8oqWb5erx0hlA/rv1yiZdnkU4HJgCdd55WQFofTqKiz9ip/JJm3QNXN1DCnF
	 YdrjRbjA0XPV/Ch1CxMvyHZvu4iqOWuapxGHQtzPRiaZ65p7DYIc88ze0/tM/TWJYhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgXKUBnV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FB4606A327;
	Fri, 11 Dec 2026 23:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgXKUBnV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C9C1F01562;
	Fri, 11 Dec 2026 23:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032281;
	bh=ieRE3pQ5czgNSBJJG0e2Jc+17wTYROerpEwmIFh8+NU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LgXKUBnVRZgDyER6OZKGlUQoRgOecCgDGrnBIj+APuIsQUk0o2EnJ6pwl+mAboTvx
	 IzVuM+8OfkwkrycWJpSVk0CODckUCpJ6l+zx2+gzcCaaQzXzYy9oTPuNDs5uw04sdx
	 dou5DcyoGkvpumOJHL29mAxu2d67+bcIYCEM7udxJEPrTMUhtagOfCb+56UAUD95vU
	 0TtXqN0/GWpefA9UCJvA5b+okjHebtQON2872kqUd0q7EUm8xB3lQ2KZVKECnzvSWF
	 KI0SCHrql9EJfD1K1MoXXfwYRM4td1DM2phJ/dQPJleIWKSEgFe5etl/V3jr54zDc+
	 wI+1MXTfDauTg==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
	"linux-ext4" <linux-ext4@vger.kernel.org>,
	"linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
	"Eric Biggers" <ebiggers@kernel.org>,
	"Christoph Hellwig" <hch@lst.de>,
	"Carlos Maiolino" <cem@kernel.org>,
	"fsverity" <fsverity@lists.linux.dev>,
	"linux-xfs" <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	david@fromorbit.com,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: [PATCH v22 13/26] xfs: don't allow to enable DAX on fs-verity sealed inode
Date: Sat, 12 Dec 2026 00:32:19 +0100
Message-ID: <20261211233232.76047-14-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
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

fs-verity doesn't support DAX. Forbid filesystem to enable DAX on
inodes which already have fs-verity enabled. The opposite is checked
when fs-verity is enabled, it won't be enabled if DAX is.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_iops.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index 65943c2f2a4a..362afa4c33d9 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -1391,6 +1391,8 @@ xfs_inode_should_enable_dax(
 		return false;
 	if (!xfs_inode_supports_dax(ip))
 		return false;
+	if (ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		return false;
 	if (xfs_has_dax_always(ip->i_mount))
 		return true;
 	if (ip->i_diflags2 & XFS_DIFLAG2_DAX)
-- 
2.54.0

