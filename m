Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875217;
	b=qQEfgtT0PHgK4Czz9RfgdMwGs7o8qm/2yhT5VV7cBZcn0ECYoabrscNPzNMAta0WcLRM
	 JWC/fjZY05xOPmafrn6FjRQxraMLkM4r3/h6UXWcisMWas2XL3p3R6oslbbvvbXSe8Eb9
	 YGLyTcaIJ6Io80f+1E6Mp0dUZhD49jF1Xw8YZ6xBhLZ4UJpRFGVfXdHo0L5NDc+CVZ3Gh
	 6MWxH3SCs5z8J/bom2TGzX9o4QIqt7obImWwCqD4BF54g0xtrGrgbIgJ6Oo1Jf92KBLCt
	 TszkAEKHPU2HP62EIFiZVtoLLfyFvOzFHQmaZFCVTJ2gNp9pc2dErL/H3XJOCuy8yWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=;
	b=g4zbDDFZRRiplAhl3fzEDdClWhaClyD6m9Dcbz6HgBl0ol0JSljLtAApvMI8MAgJ9q2a
	 jzTpo8VTY28zr1X6dpGEwlIKqk6wDW+6vnPbNMZrdB0ysTXeC37g1+10ErLSR0UvWdtzn
	 kMArm1F8mpA6NKo4ypQGAIjgcc0TgrzKDSUYNK+S5joO2hqKsOTU4mA39eTZmF0YIX57L
	 M8wUXl84MEtvFDN76nqKUJs83tZHf1Zp7egxVYxbUq2ft0CHUB2Gndm0IL23fveVZdnX7
	 9u+Re9bX8Gqwf22u47OW6h3U2eoGde4tUGv/aQt837ZmP8NNpnWdvnpYnqocEcKeYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNJwIF5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FDB6074BF0;
	Mon, 21 Dec 2026 17:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNJwIF5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821F01F000D9;
	Mon, 21 Dec 2026 17:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875217;
	bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aNJwIF5nFt8BqQNWQDtL2ZGhgTvxwGT5pblgwvZqmMXeu1W9S8tn6lr4nowBZiX+x
	 9y5v4jYXBK5ZeICI9Kzze7KKzTNp9m9oiNenU/hAxthiq/fhb0Mg7cFzq3j7BoGZds
	 1yXQcTg0MCNUL8pwkKmoUHPH3HMAHLOxDd8VxvGN4+1pHny3afQU3pepFvaJVT8GI6
	 ZOe06OIU1v3FsjIJy5kE9WUrnLRbotA8EaS5RS/VAWyarSumWklpjjng+72THD352H
	 Y0Qt18qbJjkEvbROqqeCKct4BhqOIlfB0Ws1/dPwr964Z+/quLMmrB1e4RLHC80K3q
	 M6RXuAiYehVYw==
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
Subject: [PATCH v23 01/27] fs: constify inode argument of inode_state_read_once()
Date: Mon, 21 Dec 2026 18:46:19 +0100
Message-ID: <20261221174645.47242-2-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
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

