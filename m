Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032298;
	b=p3PABBiFqW2+iOQk01vCxAwwIIdNpHfGfBBZnBg8MCOuwcsv7qm6vMYkiwTUmrYUejM2
	 VaocbMGSvx41DXI8eJGuPzKILGDY28z2QCCxbi2i8mgg1e06mLhlWaQCPmYKveEprFjyw
	 6zuclYCO+jwzxgTn1dm7NQKGQ5MJF5ScTfameB5durkb39mCvTwoC/2WPE1tbwdHbQtjg
	 1gO/Us239DhB1I6EBDT0yaFs1FSpVfVtFP+uA5VwrLCi87LcvLjiaWyFchmbFa5Fapixk
	 WtLGBmbqunvIq4leIb+GzU6nZY0TIREF5pO58y8gh6B0A+4YdzMd6Ui1E/PIY1D0Qmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=siQhfPTq626P6+DDgvFSPJlsEZKeIMz5tpDkoDk57vk=;
	b=MZddxz5DWJab6oQ7P7cIbdeWkrQNQ9Utl1yvw8W5GGBrx0CDyHlNdy6o78JBkpfHRVLK
	 vF1bmgrVAGSL+F8B83LAdXgqp3Qm1XaZRlzw6zP03pieGmN1cXVaUEi+qbIlR7UptPg3I
	 Xi44zADj8V8nbIqHZV4rHCdX11ymDKKQ109ltV+AfrOBfYbUkNqQmhtu0C+LOOzTlCs7j
	 N29bk7S0J+6r4rDRRxqHcmX2S50Bc07Z6x83d17KEzxDef6EIpc4qN7M23nbpWXtFgBFg
	 umU5omq3P2x3FDgEgZcxfUyTd2oNyKHYCGfrGC9Dgg5OnCALwDdukUnIymCYzyHzIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HW/JO27/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BBE606A325;
	Fri, 11 Dec 2026 23:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HW/JO27/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E581F01565;
	Fri, 11 Dec 2026 23:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032297;
	bh=siQhfPTq626P6+DDgvFSPJlsEZKeIMz5tpDkoDk57vk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HW/JO27/wWOPYPNdPOf7Mp77sU4DPMCG6tHnlGqzSSZyVxVfaYkg9wYvZwaTcmYEa
	 gvHSgXqH6S6cfC7NcBwQwheNwUMIpX2zLNbUPK1/Iy8mNGBKqKmo/YdP95tD9a1MsQ
	 amLHzV2p6BxDd00ZBpvGGRnabvKywB1IRI3SvK9iEYfUarS96gLyjhvzxxvcrzVNYr
	 Q4OVi2a5gdQp7Ql6XgEIYwEvs05vL0gUWcccldPjvwpvW0cEEmotkjTQsp3KklhkCJ
	 7fSOMBc6cptfXJUEqtmZRdzdL9q4KYKWLhmkEcmKX4lq6EYDAUZlp8afW8CjrYTIHE
	 F4HG02i1cs3VQ==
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
Subject: [PATCH v22 18/26] xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten extents in __xfs_bunmapi()
Date: Sat, 12 Dec 2026 00:32:24 +0100
Message-ID: <20261211233232.76047-19-aalbersh@kernel.org>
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

The __xfs_bunmapi() is used to remove all extents past EOF. Add
XFS_BMAPI_UNWRITTEN to remove only unwritten extents, while leaving
written ones in place. This will be used in following patch to clean up
unwritten extents on fsverity inodes.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/libxfs/xfs_bmap.c | 22 ++++++++++++++++++++++
 fs/xfs/libxfs/xfs_bmap.h |  6 +++++-
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
index f74411312901..09e772d552e3 100644
--- a/fs/xfs/libxfs/xfs_bmap.c
+++ b/fs/xfs/libxfs/xfs_bmap.c
@@ -5220,6 +5220,22 @@ __xfs_bunmapi(
 	ASSERT(len > 0);
 	ASSERT(nexts >= 0);
 
+	/*
+	 * XFS_BMAPI_UNWRITTEN is only used by fs-verity to drop unwritten
+	 * blocks past EOF while keeping written ones (fsverity metadata).
+	 *
+	 * The XFS_BMAPI_UNWRITTEN could not be used with realtime inodes with
+	 * realtime extent larger than 1 filesystem block. This is because the
+	 * realtime inode with larger extents could have EOF in the middle of
+	 * the extent. Removing these unwritten extent beyond EOF could lead to
+	 * removal of data before EOF.
+	 *
+	 * fs-verity is not allowed to be enabled on realtime files whose
+	 * extent size is larger than 1.
+	 */
+	ASSERT(!((flags & XFS_BMAPI_UNWRITTEN) &&
+		 xfs_inode_has_bigrtalloc(ip)));
+
 	error = xfs_iread_extents(tp, ip, whichfork);
 	if (error)
 		return error;
@@ -5281,6 +5297,12 @@ __xfs_bunmapi(
 		if (del.br_startoff + del.br_blockcount > end + 1)
 			del.br_blockcount = end + 1 - del.br_startoff;
 
+		if ((flags & XFS_BMAPI_UNWRITTEN) &&
+		    del.br_state != XFS_EXT_UNWRITTEN) {
+			end = del.br_startoff - 1;
+			continue;
+		}
+
 		if (!isrt || (flags & XFS_BMAPI_REMAP))
 			goto delete;
 
diff --git a/fs/xfs/libxfs/xfs_bmap.h b/fs/xfs/libxfs/xfs_bmap.h
index fb7481e8190c..f1df6b4b695e 100644
--- a/fs/xfs/libxfs/xfs_bmap.h
+++ b/fs/xfs/libxfs/xfs_bmap.h
@@ -97,6 +97,9 @@ struct xfs_bmalloca {
  */
 #define XFS_BMAPI_CONVERT_ONLY	(1u << 12)
 
+/* Process unwritten extents only. Used for unmapping */
+#define XFS_BMAPI_UNWRITTEN	(1u << 13)
+
 #define XFS_BMAPI_FLAGS \
 	{ XFS_BMAPI_ENTIRE,	"ENTIRE" }, \
 	{ XFS_BMAPI_METADATA,	"METADATA" }, \
@@ -110,7 +113,8 @@ struct xfs_bmalloca {
 	{ XFS_BMAPI_NODISCARD,	"NODISCARD" }, \
 	{ XFS_BMAPI_NORMAP,	"NORMAP" },\
 	{ XFS_BMAPI_EXTSZALIGN,	"EXTSZALIGN" }, \
-	{ XFS_BMAPI_CONVERT_ONLY,	"CONVERT_ONLY" }
+	{ XFS_BMAPI_CONVERT_ONLY,	"CONVERT_ONLY" }, \
+	{ XFS_BMAPI_UNWRITTEN,	"UNWRITTEN" }
 
 
 static inline int xfs_bmapi_aflag(int w)
-- 
2.54.0

