Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469704;
	b=3qLzu8lF9vdYJsmY1wDZdA2024evcn4vrnBxrFpVNFcy99B5f+zq8/dvTwQe98EHXv1y
	 X7kTztBeKgluTl2+Sj2q3FYkkEO9E6qBtiG07+wkEDM5eDyaZCzvDRI1ETPUF4MQv7l06
	 0n8Mpmq9dXE/gSLa0pRFQvsG05HtB1qfA63fND1mwBPRei9RNcJgQ1ydMbOpHDY2A7/XW
	 LR4nwYbWDd8BHZ8DkxnKfzNDlwQnEyjRW4GjVWnnKhCdALyXRrVErPGp8C+w95VdCVsc+
	 m20ZEF5EgvyCwzR8Shv6Ej1xqFMh/WGyrBDJNcKwr50E1LCN2byv+8ntt4Q3q4aqYUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469704;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=80sUAHsVmKzphMS+lMpvOcXwruk8A1hn9j3lPgXpfik=;
	b=v00FnPn+qd7e0i06u+otFNEcX4UG7RlzGwnXSmP9ScYE9J8iIjPnlXvyIZnNIolmHQPk
	 TWoSKIKe5M8YQ/MnKMX1m5xoFnr/l8tX6ItGh/NZY0uY0KMNyz2LnBZaUeF4VVc3Cd2W3
	 OkgoziMIepNfypKAFKS33VTyNMnz3RrOx2T8a4NY9zphKRwDj9trZ8wYMYU9d4NTxIeSD
	 rw0RPTkGE58mlhS4x9lXDF8Po9+LplWc9ucs7B3cIwsw9nPnzjKNiKYxADUXF1/4Zdgqb
	 D6P4L6WebwXkaHhnWUt25yYXSdeygZxYWnmhwmdKwqALAaBQU2u6+GoQCzCv/d7oG1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UrH3e/AZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E81B606A69C;
	Mon, 28 Dec 2026 14:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrH3e/AZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 942061F00AEC;
	Mon, 28 Dec 2026 14:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469703;
	bh=80sUAHsVmKzphMS+lMpvOcXwruk8A1hn9j3lPgXpfik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UrH3e/AZicIDDqHrWqh/n9NKa/VBTRZLRuMVJ9zdCumt4lki6AqY6ycLYpt7cZ7sR
	 3/vu99H+3b0VpWyUFXzy5UPuLCFMFNCsAfpdaxGAIJUe8UmqZp3b+i3xnNcAW22g5N
	 h75xJtblh5OMlosMuQH1tnPczKr1i64VHneLbo8a3q1Jcjc5XbUdqQbQh9fblTPWeR
	 mMj1UdNxsVB1Uc0CMZVwgfrdTJwk4hZHmr+GUQV8yVPF/4BJRqFoWuGqrg41Aw3BKk
	 A9UQUqU6RuOsfmWmd05zxYblauBcG+g0xOAI0t+gUKoz2lkQpB5VJ6g7dKP5mVw0Cd
	 eUM1KVMgMVGcg==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:42 +0800
Subject: [PATCH v4 06/19] fstests: add _require_unique_f_fsid() helper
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
Message-Id: <20261228-f_fsid-v4-6-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2177; i=asj@kernel.org;
 h=from:subject:message-id; bh=fg0+uMb8i9Z3Jo0lEA0NKk/8oGe0hh8PziWpyH0O0GQ=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKkxTjwQY3/2vnrlVcdettW3mFzOe7jmzdiXbPBXHU
 +mmzk//dJSyMIhxMciKKbLM/Wgc/65nRqPV+Yk3YOawMoEMYeDiFICJTCtmZGgtmiE9hae2SX5q
 zcv1Irtb+B+f2Zs3j++WEd+H3e/5PTQYGWalX9oqNTOO2e2q2qcPVnOmbMudXFg9cVH07eXBW2Q
 UlnECAA==
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Add a helper to check if the target filesystem supports unique f_fsid
tracking across cloned or snapshot instances.

Certain filesystems like XFS, Btrfs, and F2FS ensure unique f_fsid
identifiers per filesystem instance. However, Ext4 derives its f_fsid
directly from its superblock UUID, which leads to identical f_fsid
values on cloned images until the UUID is manually modified by userspace.

Introduce _require_unique_f_fsid() to allow test cases requiring strict
f_fsid uniqueness to skip gracefully on unsupported filesystems.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/common/rc b/common/rc
index 31c4877fc141..066d20a0440c 100644
--- a/common/rc
+++ b/common/rc
@@ -6495,6 +6495,33 @@ _require_fanotify_ioerrors()
 	_notrun "$FSTYP does not support fanotify ioerrors"
 }
 
+# Skip the test if the filesystem does not enforce unique f_fsids
+# natively. Checking this dynamically requires recreating a clone
+# layout, so we use a static lookup based on FSTYP.
+#
+# Across all filesystems, a UUID collision causes libblkid tools to return
+# non-deterministic device mappings. It is ultimately the responsibility
+# of the userspace utility or use-case to enforce uniqueness when a clone
+# diverges. For details, see mailing list thread discussions:
+#   Link: https://lore.kernel.org/linux-ext4/20260409131238.GC18443@macsyma-wired.lan/
+_require_unique_f_fsid()
+{
+	case "$FSTYP" in
+	ext*)
+		# Ext4 derives f_fsid from the superblock UUID, meaning
+		# clones share the same f_fsid until their UUIDs
+		# diverge.
+		_notrun "Target filesystem ($FSTYP) does not guarantee unique f_fsid on clones."
+		;;
+	*)
+		# Conversely, XFS, Btrfs, and F2FS ensure f_fsid remains
+		# unique per filesystem instance (often by deriving it
+		# from the UUID and underlying block device.)
+		;;
+	esac
+}
+
+
 # Computes a percentage of the available space in a filesystem and
 # returns that quantity in MB. The percentage must not contain a percent
 # sign ("%").

-- 
2.43.0

