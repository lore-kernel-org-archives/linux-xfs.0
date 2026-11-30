Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036640;
	b=EYRLMs0pEJRx5Yr+pBrDGM77UDKVvycXnjIq2PNmHbsUjSlvY3k2x24Z77zbA8H6GYXO
	 CW35U3qUREw3ApdVRyH2uPcGIYaj0s5WXKuETDEhddbu6BsAVy1XxlSlGavDZ9EcN3rua
	 UVFRllUN8FKk2CYcCNazYoeO6uWkZJi0kZODgCoZA+xhQjypblnjx57bx0I6tXHdpQyow
	 TsQ7a0xQFodHApNQ6DJKqqDjNtXi/vh9tJMgbJwGK9Da9S18+wsJy7eoQ+nHmY+/b1cg8
	 9gtXgq2IXmHMNU7tHTQ5vvg2BqEe54n3+KoLSl4MvHUx9KKdAyUF3AU3jUm4ozmrw5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VoH7YE4nvYo+QPkHcGHSvp52Uc0F196egAARjeI2d3A=;
	b=lQc9xoFhjgJ6QKLm/kQv6WlSvYbZ9rxxltDc04mdefBabTx9Hwik4sCtAahZqLta4q2r
	 NEAcbH8xX852XR+2OUdIQefW7R68CX8gYQbk42xrQH+Se8tbfHGefJJEzJgST23pQ6jzf
	 CLuLZM8Y0suhWgXnQexthIHpjyaqDrvzOff8/6TTX9S5iJSSEz/DBcGYVu0K8HYXBiZrc
	 pmwgpVcD+ZkkRJ1OYJt5oeNusgxjZLrRepAPQwlZdnHbnvMzdi4aaq5ZztXWgL1Dj5HpS
	 vnZKqmWatJrYefyuC9aNBeA5XG9HO43kmp740MvfuaJUQswgfpWQeBTgDbNwakD4ioA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZ9H5qI1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F69606A32C;
	Mon, 30 Nov 2026 11:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZ9H5qI1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EFE11F00897;
	Mon, 30 Nov 2026 11:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036639;
	bh=VoH7YE4nvYo+QPkHcGHSvp52Uc0F196egAARjeI2d3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YZ9H5qI14UBnI+FD8QNTQHl3kye6IUbsXVYkN7/j3pNNjPF3LY4DL5Dl4pOU4NBAG
	 QQGxni2q3GHPqI/a6N/cg9rpFk/GAhLAcDM/rXobNARGLDjI+BoMz6W2K130O38+4l
	 RpI6fJ0HBhWDJpkwikx/JmBnHPR2WJYvpkzh3OfejNJT6Rf7guy+N4LT5IEwbz0cYy
	 pHkdhHGUqxOwV7q8JpxJe7xRwgvu2i9G3JFr/sMInWYK871Na5mKL3V7zblOYpA3me
	 vDC+MSwG8DCAku5jalFA6EQZgWGharcx+W07Fu4obWQDg0hPYZk1ARwaB2p+iPJ0Aa
	 sCE4GYDQO1xXA==
From: Anand Jain <asj@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH v2 09/20] fstests: introduce helper _scratch_mkfs_uuid()
Date: Mon, 30 Nov 2026 19:03:11 +0800
Message-ID: <20261130-f_fsid-v2-9-c11fd1a5eaeb@kernel.org>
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

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/common/rc b/common/rc
index 52f884902c7c..6f09739c3dba 100644
--- a/common/rc
+++ b/common/rc
@@ -1449,6 +1449,36 @@ _scratch_mkfs_sized()
 	_try_scratch_mkfs_sized "$@" || _notrun "_scratch_mkfs_sized failed with ($*)"
 }
 
+# mkfs filesystem with a known uuid
+# Input argument : none
+_scratch_mkfs_uuid()
+{
+	case $FSTYP in
+	f2fs|ext4)
+		if echo "$MKFS_OPTIONS" | grep -E -q "-U"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" -U 12345678-1234-1234-1234-123456789abc"
+		;;
+	xfs)
+		if echo "$MKFS_OPTIONS" | grep -E -q "uuid"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" -m uuid=12345678-1234-1234-1234-123456789abc"
+		;;
+	btrfs)
+		if echo "$MKFS_OPTIONS" | grep -E -q "uuid|-U"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" --uuid 12345678-1234-1234-1234-123456789abc"
+		;;
+	*)
+		_notrun "can't mkfs $FSTYP with uuid"
+		;;
+	esac
+	_scratch_mkfs
+}
+
 # Emulate an N-data-disk stripe w/ various stripe units
 # _scratch_mkfs_geom <sunit bytes> <swidth multiplier> [optional blocksize]
 _scratch_mkfs_geom()

-- 
2.43.0
