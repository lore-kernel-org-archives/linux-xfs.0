Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663458;
	b=ywf8cYFfR0t9a+0Pchvy0946brELsD0qrJJJEGpUQt9lxNlVXfv98xm2XAdOJiOjLAbI
	 nPHkU3c+3ow6eWgplJCdi5d2cHjk9MOFsOiEKqYhM+p6zmkfghXYnYP0m9ycVOPn5BHm1
	 PZvVoHLtL7R/KmnYrPfTEb7bpUXVxY+XbUqhi++rykljCnvunWipasOpdceRtcLWJLh+I
	 mOZzGxZX8Z/9fiuGiKMPheApvip6l7CMMMzHRBYfRanSki8qEvu8TuFJEjvA5aPovOr06
	 lAJKkWwa1rowkyRj5kZjeF8ZhBZznkh5IpZf3/3YxsnRs1twF5eBDXVC2KhACH1CcSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=;
	b=LcGP4hY6TfBo3nBexDIfcTfwqaEJtB2YUljO+fXEvfC8G5UhOl1tOjxYbbOGGhKrz9s+
	 SVCkK+qT1Rxtff/0/7RiRkCuiQo17FbDI1PMOrZqo4b2V/AS3BSnC7RDKZenUhlb4wiGE
	 xrL00ZkLHUtiXunXVkwHLJxpGIKm2YDvG/Ao6ZRC4l3AD8lEfgFFJXR/dR10/qzArh8Qu
	 r2koiw5W/owFuW0u1ahNoWXmYMwDgAkogsYqRLRUTPb6erPdAs+15/c/iEL2GnxJh1rit
	 cZ7SlSxZ2+sPMQDoKJSJzeMcvbupV7xXUWjkSXBH4J4IhXzH5ucbItyys90Hwj2j/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orWOTQ30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24651606A322;
	Mon,  7 Dec 2026 17:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orWOTQ30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D38D1F00936;
	Mon,  7 Dec 2026 17:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663458;
	bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=orWOTQ30wK5KHTKUKsYk4a6Fg9wCiHXbp1xawq0ZliBfZCN6vze+SxK1TtLlAPQvZ
	 E6Nm8wdfaMJA0uSQIMlWfevCDpEqnateWlkR3xKZyqsXQkvFMhu/efLhPeeTzFXvXW
	 l4x1W911SOkUfamH+Skdk3XaVPSKaldeI/GPjaJQsKQe+ZOILDSXD/n1B4eUOhFGGg
	 TPwl/HlpY94np/4NeHzBhME1gopTTKzSdD0oDR/evHoK0F/Qo5Bq5dElr80VJu+7yC
	 vn8MyT3f1THWzrCR+/4L8afiu7VSMgaJub2ONksS4NLZeifLmpqR3Uqm39t0Qj4Lfg
	 sDXrCAwhsHL1w==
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
	Jan Kara <jack@suse.cz>
Subject: [PATCH v21 01/23] fs: constify inode argument of inode_state_read_once()
Date: Mon,  7 Dec 2026 18:10:08 +0100
Message-ID: <20261207171031.147822-2-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207171031.147822-1-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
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

Constify inode parameter so that callers can pass const inode. Callers
do not need a change.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 include/linux/fs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..75626802bae9 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -880,7 +880,7 @@ struct inode {
  *
  * We hide all of it behind helpers so that we can validate consumers.
  */
-static inline enum inode_state_flags_enum inode_state_read_once(struct inode *inode)
+static inline enum inode_state_flags_enum inode_state_read_once(const struct inode *inode)
 {
 	return READ_ONCE(inode->i_state.__state);
 }
-- 
2.54.0

