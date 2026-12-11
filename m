Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032246;
	b=S6OeBSyYej2qr2ZHgNhm6dd+yxTy59wtSLpz9Wy7neb3YMPFYWD1YdxRVXBC9whoGvWQ
	 KNhbPjgRyuqO4ZAue1Vs2b0Nnlh3r5Pz3t3XCAGVqIncyOHw+zVneu4Me2548Ja4nS4ld
	 lWxxVq6J066j8n0DtkKB23xFCoa4l53LatSbqukPGmdUtdO96Mk7uuu5zZuBqZpw5DUyU
	 p8Bf6ewBagemHpma1RFxrCGDNMX0jovqBH1ss49bwklubpCiSj598FMXHPpCUrtqHyydS
	 5E5hLVA0lacmpQfC0CwBhUECFi4SzWWWqipTHuH5E7EMoJgESWk9q7Vq6o5CxeH1jaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=;
	b=s8izMkruhPe2Tn5ck9LTj0vm18ARS87RDE9txPjAqLPUK9n9b8Ji/GvdcSlYQIN8A8K9
	 g5SRSaM8uvc2C2XEBTAUK+MKs4ciYBIf4oPwJ3NnSNWwSqFVkRRXOtiDjAbd+SHA5WXQN
	 J0W9tRFI4kWzooDg2YGIr7EUMIg8svyrKFETHO3FLxPaVnGd3V1zhPLovelHJKSVd0JLB
	 PsRuEoWNxKqf4NUXpq6bkaPKmw99S6mnTRGuUKfbiQsYG3Sg0GdFuTXNb8c6PHtwEmHJw
	 M1kNi0QEXQToxCsc/17bwHk4o3c8UB8GfaXpudrBgJt6RMNsNr6G/v94upwx6J1V7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FseKZWwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042EB606A33A;
	Fri, 11 Dec 2026 23:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FseKZWwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F231F01564;
	Fri, 11 Dec 2026 23:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032245;
	bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FseKZWwcILkvN9lK29d8joUnamiQsHtrCmz+8wkx09jdwJIBxqD48d3nwvnK3dguJ
	 3UGTTpNrcep+Rg5ut7YiBab6KB5amXF7LRjzSCBwWFNGyXkJ0oat2jYLiPJhZIq9q3
	 6Ed0tExFAXFknqWpKxSeISldJh7treH1QbfoOnMU5NutpRSkqpK7sSQjwUZSTCIw7X
	 j8NWi7//+5kmr9Tn821ohA33mOIsQ8LTTlGzYvpXCAoukvL0dBaYmkzA8Qw7o2UJv+
	 DrddmG3ted8+FaFzQphVnjPvfN32MOaAsy+9kQX5R0WbwtiOSlMbPj1QFAEc6HVSsR
	 Zf9qCq6/jLeSw==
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
Subject: [PATCH v22 02/26] fs: constify inode argument of inode_state_read_once()
Date: Sat, 12 Dec 2026 00:32:08 +0100
Message-ID: <20261211233232.76047-3-aalbersh@kernel.org>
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

