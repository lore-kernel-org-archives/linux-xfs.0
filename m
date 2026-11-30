Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036626;
	b=5bkZkufRFuC2EuDCmaQB5ycTNN4n6ODpxQaazhV/olb6KJv0nBEQXikKl4D9sF3j6FJo
	 f56R+2lVq8dThKkf9hdPBvRBUNVLPbl282SZVJNni0vnL+DgFrb7brfFSIGgxK6GBmrTk
	 yT+rUKOvTxsrNkq+wyGCMwurt3JtFAm1f+wloA63p/gtgqlsYo/qECd+J2RlR7aJU/Km2
	 gAAVovZ53D3KPK+2LC1uPc4aq1ycamoJUS/QOitTcqZe6G/vSdmp4z+/srfp2MES1s4uh
	 wmxuqQwWa3opWE2ohUY2pFl94In5Fha9L9Nu1pGOmV4OP3DXVcjeRXs4wbPfGCNZJCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=;
	b=34wyL9DqBMaNDOWdkm3ohu6Hj0heBB6DTH4evqcJZbEmaOjqvUXXRl0WsjzOyCBwrNw8
	 PgKnN75Zi1CTHJS53x1u85L7+JKRlXQ/Bnb84rFfO60yFjlUZJ2+QiHL20UrXmqD6fv5t
	 7Urruw89HF2UM5tTrpDQHkTpgACd8Qw7m+G0pL5i9N/yRkdI6bD7z9GXXVfSKrVK/NU1q
	 1nzxZd9xxvgZ2DkPlRoqY8DGjhCKsXcsXVxUNt8DjF1Q1gBiXBW/wPG9dM6LoO9NlNK5K
	 2urq6wtNwLr1X3hV5O9rgfdNzktUZd7tnCLoJ+xUEzDSZxZDPdjrbjLYjh/U5Ji06SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYovKIUr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C19606A335;
	Mon, 30 Nov 2026 11:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYovKIUr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6311F00897;
	Mon, 30 Nov 2026 11:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036625;
	bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eYovKIUrhlsXbF/OKvT8P2dAiSQVwoaWrBHjkCFhV8iI3u6pakEz0CAQ37STjl/S0
	 3CBnBBDX2KaVgoj64oI6aIXoovTLF3G0fAj/PumWa+JKZa1LzauDR4Uz+ETrUajhPS
	 RgHSAX8S3pq57FIQKb7FaGnXF0HWv26Mfr3bwNxCp0frD21sXBah2N+S7w/6p9vaCZ
	 K8J+91Fvi8YHlfOBaeqFiuE4rJZU91QeZUOgF9UyAeYsVgmNt0YxehQNqatMayJEdP
	 ITXxLQX3afLuDQxMcxCXb4FFMquDEw7h/Ov+wdaI1WoE3nqQstK+X1L2jC7kdlZEQ9
	 ODzfLU2NWGEow==
From: Anand Jain <asj@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH v2 03/20] fstests: add _clone_mount_options() helper
Date: Mon, 30 Nov 2026 19:03:05 +0800
Message-ID: <20261130-f_fsid-v2-3-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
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
Content-Transfer-Encoding: 8bit

Adds _clone_mount_options() helper function to handle filesystem-specific
requirements for mounting cloned devices. Abstract the need for -o nouuid
on XFS.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/common/rc b/common/rc
index 02d9a3562c3d..83a371fd7f48 100644
--- a/common/rc
+++ b/common/rc
@@ -428,6 +428,19 @@ _scratch_mount_options()
 					$SCRATCH_DEV $SCRATCH_MNT
 }
 
+# Return filesystem-specific mount options required for mounting clone/snapshot
+# devices.
+_clone_mount_options()
+{
+	case "$FSTYP" in
+	xfs)
+		# Allow mounting a duplicate filesystem on the same host
+		echo "-o nouuid"
+		;;
+	*)
+	esac
+}
+
 _supports_filetype()
 {
 	local dir=$1

-- 
2.43.0
