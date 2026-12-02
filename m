Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230746;
	b=GdF8rmzEhhWjY7exxP6Kgvb5DXUc4zwNjHu40ijsrad1pCb5lc0GxB2hf5o3yllxbKx0
	 cqvuVUpEuDzD6hZ76VUV2DYv7y4RuXUel6ZSkIkaefN2vA2JZa4ZAS0mmsghujOrGy67F
	 W8Rd/6tGNt/t+7bySWpJSE617JKHmZE5SiYUkWMD5O1hO+Ucy8LbJwIjzLYU8880RAnrt
	 rue94Rdx83DEfEXNk7JoTvKeGP/osZqZ/VhcRyvKJZzeEZxGCYXleJjh/aFyBQHnm74b5
	 EsV3MSrCDTnA3K2Dwv1+3XOtKUs1kI1mWQSJ7WQV3Fe1+tvUqxDSpBojc80WetoIkFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HWvx8N4WhHxV9SNACTiKXoUrK6GfLUS7x77BYlIs/1o=;
	b=iXjvOgaSSLpGwJv6iF/xDd5OUDYiMre8D3c+6TcGy9J1VRaD8mthVAZrQO4B0DqOamob
	 QJf/xkzbETrsDSyPusJeocitRZgACB6BXVUelj9vuepjjhMUiK9tudCWoczqS3LNb3Ubr
	 w/J2p0OH8XCrV77jNM4cmPB7VzAs9mMFuinzut2YoYO/NEjIgHDeLTMMBzRfrQBn+iDPS
	 4O2K1yIvngb7+ghku0k7ESbT4ecwnIDQsC5EdugPN8iCUaXbojNhyZorb1hse+a/jCUbt
	 ZH3cWLAtmXdAnrCEBnXUNT8tOdaEBEKQJUjwMIoETvLvw5bvy+XNuKeFapdowt6tQFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0xHGfEl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D14606A684;
	Wed,  2 Dec 2026 16:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0xHGfEl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C04C1F0089A;
	Wed,  2 Dec 2026 16:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230746;
	bh=HWvx8N4WhHxV9SNACTiKXoUrK6GfLUS7x77BYlIs/1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S0xHGfEl87FAk+qI88X4PT+tZtXAIGBhDsoSuSJGKWvfeEdkMqbcgNQePd8NrmEdB
	 6iAoaxlvr2tWFPAIY6Is7KRFYiGhlSiAair7MPY8FptMAzJ9P59AKOqjmTn0xvmPkt
	 T5+7K9ii///a4xniT4uG+C3QtRmbcV0OAGqCoqCgb32l/H4oVpcfNQeSdVFUqvr9Mr
	 6Xgu/YwPEg5yf75KFK0G3Ziu+TRHd4m9v9HagG6LEHw+MIT1Z0xgtWhyYBnpL6MpKi
	 EPBSTjETUdKAzvyjVB0S81mvusCFf9neMhN1WqRAwvfBqr+yHiZUm3rK3skLF9v7c+
	 1a/xM90pPao7g==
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
Subject: [PATCH v20 23/23] xfs: enable ro-compat fs-verity flag
Date: Wed,  2 Dec 2026 17:56:53 +0100
Message-ID: <20261202165653.767961-24-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202165653.767961-1-aalbersh@kernel.org>
References: <20261202165653.767961-1-aalbersh@kernel.org>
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

Reviewed-by: Darrick J. Wong <djwong@kernel.org>
[djwong: add spaces]
Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_format.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
index 2cb375bdbd76..16d6e8931df0 100644
--- a/fs/xfs/libxfs/xfs_format.h
+++ b/fs/xfs/libxfs/xfs_format.h
@@ -378,8 +378,9 @@ xfs_sb_has_compat_feature(
 #define XFS_SB_FEAT_RO_COMPAT_ALL \
 		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
 		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
-		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
-		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
+		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
+		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
+		 XFS_SB_FEAT_RO_COMPAT_VERITY)
 #define XFS_SB_FEAT_RO_COMPAT_UNKNOWN	~XFS_SB_FEAT_RO_COMPAT_ALL
 static inline bool
 xfs_sb_has_ro_compat_feature(
-- 
2.54.0

