Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032324;
	b=dcGh4ErcY8uWhH0Y321WYMM7kOQUIIxnmWlHlrrwwWRZYY8m23oirm/YPEHoB3DnmC39
	 Vqw+2uwuQJRFEwVlSduOwCnOEeXPCHuy0dADMbck4LjIp144ZIC/oQuqCzO/S5c5wSsMi
	 mchXQeLzhyjUNEFuXo83srB5ryAk96Vuym3OBNmL8tF7VtGNPW4U9mOXakmsQeR8D/rXl
	 KkpoZzbNKIrA2LzaND5/HxGvTNgKlHmmGmOX92IuGs3vUdAqu/vxxzDcDAdSX5LHMHSN8
	 maztIkWD4thxwVCbf4UWCc1DMfXa4GHYoW+HUhS0+W5in9LNzKXiXN+HQL63FSL29vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mG9nxTkz03Ju4GTBzSH131doCFw0LTUTNPOnkmtLwjw=;
	b=DZER8c/2SNeDMA2r6LXFhqOi1RFesJPWhPjuIBOUe5IQLjmNcHuOqlmqTip/ZiKQZ1+f
	 pCzCN/ScX+ThGmrbXpS2z+j4OOAcZQOGb6qw1Mm3pY3mtb15n75Z8xvq2xAN3SD2/05UM
	 TVt3+KpeRQ1AZLQXVrCalcbIpYhtTyZr0IyukvHAChIYWcaPpipK7HdOjYEKbNUWiqvQB
	 v2IkZF+Cn0I/DJy2HFdqSLxxIXkrbwXnpeugJKVN7ZS0LvwYF9K41a61kcU808e5yRq3C
	 E71nIQq+8I9/B7EKy/SjXnfNpSY2vfPVxx4hFtysI7pS54pyjM+A3X8JRcgcD+DcxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLqUmPX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D90D606A32E;
	Fri, 11 Dec 2026 23:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLqUmPX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B90B1F01567;
	Fri, 11 Dec 2026 23:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032323;
	bh=mG9nxTkz03Ju4GTBzSH131doCFw0LTUTNPOnkmtLwjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VLqUmPX6ogpdfH7RDnEnjZx9Y5k7E8KJiDRgzGHCkonRiz35cb7w5A0Q+u5405M41
	 m9agVCZyH3fSV9rVdWamqmWIipt8o2GHuuHwx1cAHP36PuxwcT1QBCEeFPoo2rCHaY
	 3oEKILq/gsX7h9dPnwooCOHromHaqbXKIzj813EeH3r1dVjtkNrvOETja2bEC9mwCz
	 Pk0VQ2eILiQtbEVhTCjAr+y5aDyqVsFgU0b50SIO1H+AJC3CvDD+UPceN8ekCabNt3
	 VRlg+5ocWwAf7Z1tWGJ+FxVkulkwq4dFlp1fx2TyQz/sf7OuxIeFFjkkUPDG7xNGSL
	 t2U+bSVo51z+g==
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
	david@fromorbit.com
Subject: [PATCH v22 26/26] xfs: enable ro-compat fs-verity flag
Date: Sat, 12 Dec 2026 00:32:32 +0100
Message-ID: <20261211233232.76047-27-aalbersh@kernel.org>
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

Finalize fs-verity integration in XFS by making kernel fs-verity
aware with ro-compat flag.

Guard addition of RO_COMPAT_VERITY with CONFIG_FS_VERITY=y. This way new
kernels knowing about fsverity but without fsverity compiled will not be
able to mount filesystem read-write.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_format.h | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
index e6711a486883..692c72aec986 100644
--- a/fs/xfs/libxfs/xfs_format.h
+++ b/fs/xfs/libxfs/xfs_format.h
@@ -375,11 +375,23 @@ xfs_sb_has_compat_feature(
 #define XFS_SB_FEAT_RO_COMPAT_REFLINK  (1 << 2)		/* reflinked files */
 #define XFS_SB_FEAT_RO_COMPAT_INOBTCNT (1 << 3)		/* inobt block counts */
 #define XFS_SB_FEAT_RO_COMPAT_VERITY   (1 << 4)		/* fs-verity */
+
+/*
+ * Kernels built without fs-verity support don't know how to work with
+ * fs-verity inodes, so don't claim the feature is supported.
+ */
+#ifdef CONFIG_FS_VERITY
+# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	XFS_SB_FEAT_RO_COMPAT_VERITY
+#else
+# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	0
+#endif
+
 #define XFS_SB_FEAT_RO_COMPAT_ALL \
 		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
 		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
-		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
-		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
+		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
+		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
+		 XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN)
 #define XFS_SB_FEAT_RO_COMPAT_UNKNOWN	~XFS_SB_FEAT_RO_COMPAT_ALL
 static inline bool
 xfs_sb_has_ro_compat_feature(
-- 
2.54.0

