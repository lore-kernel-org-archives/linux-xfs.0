Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798154849;
	b=Vs7JfQ6XDlrcJLGFNlf0JYlWWvkO0ZDqPi5ga6zh/RIvFo+eXJiva7xk802tgglwosTs
	 cCipi894oyWQR2aR+PzgtH1wHasCYs8tYlKcUOwDD3oKv+ZpOt4cIu+EZGP9sjBetL+S+
	 c4dn5a0y4abS1Jv5yK8NMrfCnBOCoJ3QJTcWnzxVo1qgF07dzlIUsnOE3f6IHAQ6jwAtd
	 /wTkauOLP5wB7KTMoZ3UpY+kUupayWTTPCbHfTwsIjNen3HF3XiUxnu7R9ncMRecd0HNG
	 hUrtaXNf56YxbE3o1zxlECbziuSOokjt7JwHJtu1pH+V19D95TBI3EZLJcsFl7UfRYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154849;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rfLIMUD+2fx6RJfVWX+8DrvmAfcYlxK9ICo6fCtYbhk=;
	b=Vi7pwf9Rdode2x1swvnF7jhcQBVxKMVMxysw35IOlbtn1vmIJSepRNXQe1OIYFqTPThM
	 KEIjTvq+FBVba4lniY1xvxLw/b7ZU0oGzysYctnxM9JX9SgY0dcc4i0HmZJsXv2dYct6q
	 ez0uic9FFMoY+cfDxhw68o4O3Iq0ep4M46BMYYtY/4tBZUBe7+wlRJM17J9Wj+rBoq/ld
	 nU+s8sz7x3yDhbjo4MeTYojc3xB+XT8yMVOD+KpNsfLSHuy+W01TWp/xP/M1qyVjLqK+Y
	 odBqSc+3UsbccFppkM5lT92c0IkGSgjaZx4y0i+yQaJJ9ucbRulbSqKQFeZB83mlMfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkMI+gez;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C108C606A31A;
	Thu, 24 Dec 2026 23:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkMI+gez
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798154849;
	b=Jtl4wHk+nMt+n8gZ5jYjm8gKHbEu8VdWNS5c/sQuNigcKYky3I7ym7SZx/gIYE4NaGKm
	 JWiQa8F7dQXNHUVEyJ3+ax/SCpCXGQXuo4qCkih5tdYIQKMRnvL9eb+F6aYHTF5yp/oow
	 a3xEJbVsNT0sn8fr43WGhwawdaCNPwZdtw/vB7g/aYoePUbj/Xc/aEqXqPEAV+i44JrgE
	 rN5zT3cU+6jL6lg05LR4y7WxYqQ18Msc9ezJzjIQvAv3iTjIpU8QVk1eD1zAbmmxk6omz
	 DPr6pp6hnlh3fUdWwQe9kDO2T08s3K9zCDpjMzL4UEfTVWO5bTTFj8RTq1PX+hG0yBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154849;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=rfLIMUD+2fx6RJfVWX+8DrvmAfcYlxK9ICo6fCtYbhk=;
	b=T8z82TXf1UNRdXXFECdWZvDOx2cYyImqQIp/APWh3A/1D5s1/xmBszdj1812+XMUP1Yf
	 TiNdprQgY/GJS1hFITZXFW0SROGQ1f+JvaW1EmYLGCxPDvWQIy859dc93ONsIj2i04Fcl
	 w17bSpHZS6ENB5f2DWRO44BwUa1uswGCY46DO9vWsb4l1UTYBrWiDw/ndSJlDdYeL0zsI
	 mek0zDWhueiKdwYsbcza1EmaWXJltsvgVT9dEiePuaIC53PEzERgewv6WN8gWTMLB4kUi
	 lZLFbBAgvTng5TaTt32g+sn1G0WGUNYQXdk/jbcmhelzMRozTzFc/PMYQ/GgSfqWlxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBCAC1F000D9;
	Thu, 24 Dec 2026 23:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798154849;
	bh=rfLIMUD+2fx6RJfVWX+8DrvmAfcYlxK9ICo6fCtYbhk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IkMI+gezOVhQ1qR3jrNcJrTAiif9OEibPf0pGPsklZSQITVVxznU85k1HBwtsSylb
	 ix0ujYs/GJf8o2jdATgPqnXTf5lH+NhixOocUVuwASC7U1ydVazjSB3dFuwlCsveZl
	 X1lMaQvgC0ABwm/BmJg0rvF1pdoiPLVlE5+4y8woNP5nup01QH9w6wZeVIX2pqqVjx
	 3+XKeJ6ehtaVujHFb6qqR77n6T4fmt/RUlk1weD1sq4CNJxPe88zagwvjxdsrGvYPE
	 5GN7avyfND2aqkBh7tncXMzWKIeW7XozFz+2P5UqZKSTr5XrWM7MfJ1JfbdzOcmhEb
	 i8b04BkIOKMUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7ED3D57713;
	Thu, 24 Dec 2026 23:27:28 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 08:27:29 +0900
Subject: [PATCH fstests] xfs: test log recovery of freed realtime inodes
 with large hints
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-xfs-free-inode-hint-test-v1-1-db505bb98ad5@samsung.com>
X-B4-Tracking: v=1; b=H4sIAGCqLWsC/x2MQQqDQBAEvyJzzkAckzXkK8GDuD1xLqvsLEEQ/
 +7GYzXVtZMjG5zezU4ZP3NbUoX21tA0j+kLtliZ5C6hFXnyps6aUfe0RPBsqXCBF0an8dVJCA/
 pqd7XDLXtSn9I/e84DcdxAulLVUNzAAAA
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798154848; l=3046;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=4Zv+j46XBlVBNYW3FFcpuepEW22xdbF44NToGyAZNKo=;
 b=xzxHC6w/9VnrSLvVFo4bUCGh1kxlVSA0UKJ1SsW+ToB3nkRDGlcoBYGG1XZkms7dthREAIB3q
 y+N/7TiY7v0D4s7oyEzQGk3RX9q4mcp+9/k89lplw7l6qEdz8LsvWJE
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Freeing a realtime inode clears the realtime flag but leaves the extent
size hint. If the hint is larger than half an AG, log recovery rejects
the freed inode and the mount fails. Check this for extsize and, with
realtime reflink, for cowextsize.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Fails without the kernel fix and passes with it (xfsprogs 7.1.1).
xfs_repair rejects the same freed inode until libxfs gets the fix, so
the test reuses the inodes before the final check.
---
 tests/xfs/845     | 55 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/845.out |  2 ++
 2 files changed, 57 insertions(+)

diff --git a/tests/xfs/845 b/tests/xfs/845
new file mode 100755
index 0000000..cf33778
--- /dev/null
+++ b/tests/xfs/845
@@ -0,0 +1,55 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Samsung Electronics Co., Ltd. All Rights Reserved.
+#
+# FS QA Test No. 845
+#
+# Check that log recovery accepts a freed inode that was a realtime file with an
+# extent size hint larger than half an AG. Freeing an inode clears the realtime
+# flag, but the hint stays in the inode.
+#
+. ./common/preamble
+_begin_fstest auto quick realtime shutdown log
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: fix extent size hint checks for freed realtime inodes"
+
+_require_realtime
+_require_scratch
+_require_scratch_shutdown
+_require_xfs_io_command "extsize"
+_require_xfs_io_command "cowextsize"
+_require_xfs_spaceman_command "prealloc"
+
+# Keep the AGs small. A hint is limited to 2^21 - 1 blocks and 4 GiB.
+_scratch_mkfs_sized $((1024 * 1024 * 1024)) >> $seqres.full
+_scratch_mount
+
+# Just over half an AG, rounded up to the rt extent size
+agblocks=$(_xfs_statfs_field $SCRATCH_MNT geom.agblocks)
+rextsize=$(_xfs_statfs_field $SCRATCH_MNT geom.rtextsize)
+blocks=$(( (agblocks / 2 + rextsize) / rextsize * rextsize ))
+bytes=$((blocks * $(_get_block_size $SCRATCH_MNT)))
+
+$XFS_IO_PROG -R -f -c "extsize $bytes" $SCRATCH_MNT/a
+if _xfs_has_feature $SCRATCH_MNT reflink; then
+	$XFS_IO_PROG -R -f -c "cowextsize $bytes" $SCRATCH_MNT/b
+else
+	echo "no reflink, skip cowextsize" >> $seqres.full
+fi
+
+# Free the inodes. prealloc -s also waits for background inactivation.
+rm -f $SCRATCH_MNT/a $SCRATCH_MNT/b
+$XFS_SPACEMAN_PROG -c 'prealloc -s' $SCRATCH_MNT
+
+_scratch_shutdown -f
+_scratch_cycle_mount
+
+# xfs_repair has the same check. Reuse the inodes, so that this test only
+# depends on the kernel.
+touch $SCRATCH_MNT/a $SCRATCH_MNT/b
+_scratch_unmount
+
+echo "Silence is golden"
+# success, all done
+_exit 0
diff --git a/tests/xfs/845.out b/tests/xfs/845.out
new file mode 100644
index 0000000..5e81781
--- /dev/null
+++ b/tests/xfs/845.out
@@ -0,0 +1,2 @@
+QA output created by 845
+Silence is golden

---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261225-xfs-free-inode-hint-test-e3fd83266427

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


