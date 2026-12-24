Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798154807;
	b=bfbCJmxo9W1yHXc7zfkO6alVgPc07gSu+viLnR94Gp4ior+Rsnej62XVHJCxDdQSHB8k
	 5sVxUXeNzqdg/LoMEGUhf2qa7Kj9nCUh3a7/eDZOyOAydTs8beZuFEF4He0lEoltJZZqo
	 Q2XriwAbxMK0ZvTSwfNYOPk8xV8KNIslE7cjmdK9EwLzg9xNwUyyd/opfFTzAJPazV1Io
	 RIdD86HotegtsfTCELjUrrXPtwniFRf/D5sEBwjuyBH/Gyv9dbeqtG6TOwR5r1R3p4UEX
	 EhDXJidktnbHR+nsrC8i6WdYEY5v1FTPeJrnAAdQbI7sqYfooF/KRAAS7r+Kzwm4azw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154807;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hcmbp8chjpQjzRlGgrUBz7nNFDzQOX3ONcZMRpOZ5jk=;
	b=QNsJsexhpyQ39XE1O3dsx0o64t8p2VlcdxAy+ldC44/cq6i1vUpotLBvbbRTG1eYV1rL
	 1BRg46o5n8UONDA+m1LdfnFFRE/MQp9LlyrXN9RCTM+VUrqR7faW0IXuwm8/EwKeZqSbC
	 nijwFgdi1d5QKeLyz4tas141QfUPYEvgYkE1czAIJqdC6LXCGzgOauoY/2JDxsG7SGwzU
	 QBvl794N3RSKJwcY4yaTbdn0OUYu0PU2fqjQX0wpHnrILs2wOc+AES/e0ddVkkgRE033h
	 y3P1Ce0Hf4mrNg3okzStDVBwLU9VCmQlr5hOD2b60h6kSAviNJhS+O7DOedqjfJBcIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFKeFr8S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6874606A31A;
	Thu, 24 Dec 2026 23:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFKeFr8S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798154807;
	b=T8Hy+kov7GZbsEcvCqxdtdeJ0Xnt+eM01qUZHmLogwoHnBhWzjELhvfTJATl6yJ6XHhE
	 WdDtABhaxAhbLuvUjLkgdFVEhBWAss3VG1XVvcVESx8LstKdf+Wow3pDVBCl4BRsILTgh
	 Qskmsrc+Nn7QRXr8M9WXmmc0q+Q8MXd6B5RHJcb0uYjY3Eag+2CYmkUb88n5vuI/Z9J6f
	 4yBEHdj3CTXbTtDMdNHt22FJ/m0cjqUSdeyJCO2ZBvsrOiwZghYNDlnithtO0ARGG2+7x
	 Tl97qTsXW7h0LI0FQ4L9V+silIeANlK2KUGkvkuWVeYdElhNCw5jONooAEA+DCJ9Hrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=hcmbp8chjpQjzRlGgrUBz7nNFDzQOX3ONcZMRpOZ5jk=;
	b=3HhhQU5lAPlJLz/sT+ZBeRQPDgRLaLxJ5bKno6aD2wKeiFyIVx1ICSe/L8SOWGDARRJd
	 QwxDFDQq/zYNw/rBZH9QqAAnTef7rc9yVk5QH7DCpRpfmSRUTBlIW/tDfo+795x1O+cYp
	 IG+kc/N0Nkr3dA1svlAfHJmiQpVAD2zS+Oq+jF+L3ZtPf0xx0qqTZ1h0o6I/h8D89binD
	 zmjSJKpKxZE1knuSknaYq19ZaVZb5OXMGMer+Pai82IU/htFhraVtPvN5lFjgoeEexmKP
	 ItOWD9ZyqV4VZ4+nfeLU+Txkhb4llgY0tBVJo8bb9NntjJwmBU/F9Ab0lv9k16frCSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 847301F000D9;
	Thu, 24 Dec 2026 23:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798154807;
	bh=hcmbp8chjpQjzRlGgrUBz7nNFDzQOX3ONcZMRpOZ5jk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UFKeFr8StxzeqIFb+mYh5+2LMTppJE4NIEqG1rPRAC/BM5//YP1ye0q6jeyngr9rQ
	 W9+lDWJBnDuNg57qcHcOR30uAGywtHMJHuduBoe7EDHJQzeAINFnc8P2bz6tIOhh0l
	 4fy30DvQFZRHnIucqBibwfZMfuNz3d2uNP6qGECLKYtbFx/Kfyonsbof2k8Dp1lPIN
	 QV1XSApGnKwz+y4tKFrx6aXhYLpLvRDDwwyMMlwomx7quND6sJY47RBB7EZ/g72bKv
	 Tp0BHbj08tB1TQ7ZukKIxhYI7cLAMcZifDhD7p6T4sfLGvQJrCCh6TA74a6Cj6O1og
	 IlxARMpQbka7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC1B757713;
	Thu, 24 Dec 2026 23:26:45 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 08:26:46 +0900
Subject: [PATCH] xfs: fix extent size hint checks for freed realtime inodes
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
Message-Id: <20261225-xfs-free-inode-hint-v1-1-c9c815d65256@samsung.com>
X-B4-Tracking: v=1; b=H4sIADWqLWsC/x2MywqAIBAAfyX23EJrD6lfiQ5Wa+5FQyOC8N+Tj
 jMw80LiKJxgql6IfEuS4AtQXcHmjD8YZS8MqlEDKdXjYxPayMX7sDM68Rf2oyYmMrpbWyjlGdn
 K81/nJecPPYbD2GUAAAA=
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798154805; l=2539;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=RaXMnxj7RueAp1wwTgjM4ifU48eOtive9TtjoAMJZ/g=;
 b=xTlQcA1umY7e2C7VocjtrVdi1YWS+7XmJtxTv5BieL+cCs0ww/el11tabCYNhAo5q6zdKPkKP
 mxsaaib5WvuD0V15Nizw/c0p0cGJXl/QFDfl29QLSDLLNodI3k/tRpv
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Freeing a realtime inode clears the realtime flag but keeps the data and
CoW extent size hints. If a hint is larger than half an AG, the inode
verifier then rejects the free inode. Log recovery fails with "Bad
dinode after recovery" and the filesystem can't be mounted. A V4
filesystem shuts down when the inode is reused after a remount.

Nothing uses the hints of a free inode, so stop checking them.

Fixes: 7d71a671a2d9 ("xfs: verify extent size hint is valid in inode verifier")
Fixes: 4de1a7ba4171 ("xfs: apply rt extent alignment constraints to CoW extsize hint")
Cc: stable@vger.kernel.org # v4.18
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Reproducer, on a 1 GiB data device with 4 AGs and a realtime device:

  xfs_io -R -f -c "extsize 256m" $mnt/f
  rm $mnt/f
  xfs_spaceman -c "prealloc -s" $mnt	# waits for inode inactivation
  xfs_io -x -c "shutdown -f" $mnt
  umount $mnt; mount -o rtdev=$rtdev $dev $mnt

xfs_repair has the same check through libxfs. After a clean unmount it
reports "free inode N contains errors" for such an inode. A new xfs test
follows separately.

Without the patch the mount fails for extsize on V4 and V5, and for
cowextsize on V5 with realtime reflink. With it all of them mount, and V4
reuses the freed inode. No new failures in fstests -g auto, with and
without a realtime device.
---
 fs/xfs/libxfs/xfs_inode_buf.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_inode_buf.c b/fs/xfs/libxfs/xfs_inode_buf.c
index 8c9d296ebf..a981695fff 100644
--- a/fs/xfs/libxfs/xfs_inode_buf.c
+++ b/fs/xfs/libxfs/xfs_inode_buf.c
@@ -884,7 +884,10 @@ xfs_inode_validate_extsize(
 		return __this_address;
 
 	/* free inodes get flags set to zero but extsize remains */
-	if (mode && !(hint_flag || inherit_flag) && extsize != 0)
+	if (!mode)
+		return NULL;
+
+	if (!(hint_flag || inherit_flag) && extsize != 0)
 		return __this_address;
 
 	if (extsize_bytes % blocksize_bytes)
@@ -956,7 +959,10 @@ xfs_inode_validate_cowextsize(
 		return __this_address;
 
 	/* free inodes get flags set to zero but cowextsize remains */
-	if (mode && !hint_flag && cowextsize != 0)
+	if (!mode)
+		return NULL;
+
+	if (!hint_flag && cowextsize != 0)
 		return __this_address;
 
 	if (cowextsize_bytes % blocksize_bytes)

---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261225-xfs-free-inode-hint-5971e11a74b3

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


