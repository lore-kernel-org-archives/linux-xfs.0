Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469719;
	b=t39uvYheooZIjy6293LQ62O7+jECfHuKQeV6WzZIttZQme6Z2JZ4HIFHGgxWq0SBnf7M
	 fnJX3zGez73/H2VqduCQubLomoSb9IABcOd31IyXwxHa+a2EuZcJQOB8rkAZVRT8yZT/l
	 7drFyRC0smBHxaeM2tybO/Es7TCyNQK4984XqAqosR8jtBHLnXeGmzlpEdsWkgqX6l97Y
	 A0AsLIkbWlOVM5jaZRdCyareMpMz6O3CFmq/5i/I88aiFeGuZ929FX8YJ0Lswc+OHHbkK
	 +yU0qC+M/NqkRDUR/njY6bPKkjfo8FfAppzi/3wvvvfb3VO0blc+sA/Sz5cas2WRSxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469719;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dxamjOIr1iG4N7LVEsgGmXxeVfQbs8abxfAZnkzhBSM=;
	b=DKbFZrkiFb8iDKVHhjeOXtp/kd66ps7H2dZpBsLnUcRHEtPSLDOwiWYX6MHxwutEE96z
	 PqNlH8fj3LCnyLi3IZOnogEJ7RocrTEX5XjwutM6ytTMVy9i0rB6O4UBFu51/NvO+z5M1
	 3iTI8ih20tHJk+TvtLqLnFdKVoAI0MkgmlMEHrnCPZZRBr6Og/saOTH8p0y8fOLgKgQQy
	 9jSYjhPjIsSY0Us3kGXGnWPN3prcTVgLR5Em/HuKdrLaqzN20wtrLWyRWUcQNiqlQC32x
	 P88jqTU/qiFOnBpPf82DMC3T7OTzPulHT5301xl9yjByNsbR43goG7Ze6B12kkVMx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrHrQf4W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2081A60A2600;
	Mon, 28 Dec 2026 14:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrHrQf4W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E06A1F000E7;
	Mon, 28 Dec 2026 14:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469718;
	bh=dxamjOIr1iG4N7LVEsgGmXxeVfQbs8abxfAZnkzhBSM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PrHrQf4W7apLsYHWU3JG61qzDTkxXP+Gwqphngu1bseEDH+I9xJAgJhkk/HZHXXjO
	 Fg2sUIr0NrXQlWb8snk1jaa45pYO409L+RAw9KdJYSYCdbrofPElYpKdymNpKjApv0
	 GDp/Y1cBgWIXQOivtQMoPNGUlzJYKaHXasCQ1h22KLE6CVZfOJPA19cXFhYiyAdtId
	 gtdV1ZF0HGudPFcerbNzZIkdH6mKhIjPo02/M4JQfAfI2Zu0jGapH2sv30aF0+8lQq
	 HhBhM/vHrsW7ZkdXLJM4mJzSqiakwLbyXkqQ+R/ZHqSWdfmFuA3s38mtp6o7zA0hg/
	 jwunUDbt2eMXg==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:50 +0800
Subject: [PATCH v4 14/19] fstests: add _change_metadata_uuid helper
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-f_fsid-v4-14-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=909; i=asj@kernel.org;
 h=from:subject:message-id; bh=vTJQ2AQkCBzoGmS1g8cBPIPw+0+oA8ZL1M+lL7b27fg=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKiyeu21bVKRko5bR9YfVY1ZuRc/xWTb+F/+mZ595e
 Clp0cpVHaUsDGJcDLJiiixzPxrHv+uZ0Wh1fuINmDmsTCBDGLg4BWAiGcWMDEuaVqq0Gy5+kvqp
 3zrl3L3DDV2nTdO9TYyMBTXn2iXxljD8j24IqZ0jcfavVOPCqbpcmm37Pn5/OPlniVa6AncK9/Z
 prAA=
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

_change_metadata_uuid changes the UUID of the golden filesystem before it
is cloned.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/common/rc b/common/rc
index d6ddd7464dab..1b69312ad969 100644
--- a/common/rc
+++ b/common/rc
@@ -1577,6 +1577,23 @@ _scratch_resvblks()
 	esac
 }
 
+# Change the metadata UUID of the given device to a newly generated one.
+# Args:
+#   $1: Block device path to modify.
+_change_metadata_uuid()
+{
+	local dev=$1
+
+	case $FSTYP in
+	xfs)
+		$XFS_ADMIN_PROG -U generate $dev >> $seqres.full
+		;;
+	btrfs)
+		$BTRFS_TUNE_PROG -m $dev
+		;;
+	esac
+}
+
 # Create a small loop image, run an optional tuning function ($2) on it,
 # clone it, and attach both to loop devices, returned in ($1).
 # Args:

-- 
2.43.0

