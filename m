Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184255;
	b=ASoPGOCefjz2fdhxn+OV44Ht0nmXja2UcAA/78sFsUCv78gCu5sH+WwTcIIlhX5DICXH
	 cTTqtEajUUvo45ZGQpFhBPKNDFA/4p8ThtRIjzSUCL/vyb87hz916Zaa/mza7tIXo5L22
	 0YCBw5ucZUlK64AQdRGj7hAG8JMybjIQbbilYdropVao9G+e/26Yh2eB0G6EB2s/l1cuk
	 3yOhcl3Hr33/vORpBQVnV+3h+G5OKvF3VMM9QJqZTwgzl+3YsZnm4jPlIf+F+obIkXXTs
	 oVH91bgeRcCLdO7YZwbQIbapHP32IqCS+/WtjyXtCd66S21wnhXiwoLChPFWqVQOXjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184255;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ihNOVBWzbAMXtH6rtRfCeWMEaOSh+FxpFp7WPzNv1JI=;
	b=MLByGxulMiVtw94ipjaywQTVERiAuug1AbgI+UR1pyXKa0ltfFMxf36VHrpHIg3p+oaO
	 R46BeOYxObDtnS8IAyrlN2rYnOKL2/pgNQxiUhdDXS/+oYeZRBkRrOcB5DtC3sK1JO5c+
	 GxqXCiVSDZ6SJXHnygQSrXeH/qzywtNNmksrhj/2ehvfbQT5Y2FGQwWcQ8iWH/EdWW1op
	 YTnihSGvjRE0ykP8x/vO1beZaypyhYAtdQty1EGreid5yDYk5puQYl5Hb2k79+s514JXK
	 /MSeI3+BSwP0IdvJFG/BE21rdaQB9OpYAC3X4Hn714Fihr/E02MPIEehZ0XJ3A+QTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ah9sjp+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D47606A331;
	Sun, 13 Dec 2026 17:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ah9sjp+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023061F0157A;
	Sun, 13 Dec 2026 17:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184254;
	bh=ihNOVBWzbAMXtH6rtRfCeWMEaOSh+FxpFp7WPzNv1JI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ah9sjp+rkPLM/j773SZn+gYS1DtQ94dBGLDSHD3bNh0L/VyDzcSR87whsZR8Vn4Is
	 B/QxXx2XFRvcRLw0u9BmHCJvoZJGv4npsgwn207plVPPpcQLvaXaae3wcr9xwWsqeY
	 QochTuK3Dzo4OhUZxTQUsoLtxEvgUPntPQ7/0TcUlE89LYpCnrH/aI+qXl5mL4Slaq
	 QZ52kLfKWkJymMqzcdAaBwUhjF4DDKHp5NOVz+aPEBQs7yq4ywFy8XfIDMH0RXNRok
	 jBGasmB2N3W9Sn2a/vcIs1Nbj0C/S8EzwB8IXEGDfNGEens8EoSRnLOKcEawVNWWFB
	 q2KRzueOAONlQ==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:09 +0530
Subject: [PATCH v3 06/20] fstests: add _require_unique_f_fsid() helper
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
Message-Id: <20261213-f_fsid-v3-6-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2177; i=asj@kernel.org;
 h=from:subject:message-id; bh=6F+EjaQAn5HYq6e3NIXSucdMT+6rwxerPnLPnto5QBQ=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj1vXG6844TTvu8e0b4Covec9qxJrUzMeljF5y+QN
 68mTOFCRykLgxgXg6yYIsvcj8bx73pmNFqdn3gDZg4rE8gQBi5OAZiI02lGhv9OvFd+/OKTl/l7
 srfZZFfNY7XlJ9Z9ml1wnfWbfEXk01MMfyVsmvhmXSoONM8sqVA8ffWo0bK6FRHTfz3JqjVRWMV
 tzAgA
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
index 7380572f4d54..e3c2cb72765c 100644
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

