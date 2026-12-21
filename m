Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875245;
	b=2Ta2IOHfWKtskFJm+ZGkz2j1m2IdxbGD26CDHhu9rXMdZKu7KqykIA9F1Mbq3u3RGs4D
	 mDkGklgexGZhAUsyHXWTVw48wbSDMl5ePgWQvtsBMIuj3DwvxnxzJom8uCXz7klU/F9w0
	 cOPI4RQDnSzAaPwoXSeNyz7sL7Ed2yU5mhxygJN8eq8Q+8sLhLr+YmcUYrtpo4fJ4ccJ8
	 0Qk7Fs4JLbsELm2+BBkK90x1ByFovvbNtWtl1/w707+lGwuIobMHq8QhC9+oDFVEqp+mH
	 LRGTkT+XdoOXcT1H0zejWnZVVKYSfIqAa38DlVSDMernPoNPw6ZcSvd11XOmxhTO/uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C2bpIvZZhRU1sN92Gr5GzGvSTRkECjyygYf2xiQ+CQo=;
	b=kG96BlHxSjzeO4PYcoFYzpGdKX4x+XusKfuYZ/X+dZ6V8dtgbOaKOGicO/Wm5PPWJ2BK
	 LPXAwR0rvKiPckf4zYTdaG6u06N3n1GV0CqvCurIfFj/xJSx10t9d7Qk0/wU3rm5c0EUa
	 zkF6rE4L0bNbOb5Uh8teymtlZeyyg7xDbWo4cnwcpCZhzZZcp7y2j6YkpQ4FegcZKOgb3
	 bsUv/FpXmbpe/BqdRYppy+nbvvzXOJG4kYzTCS/XvTE9CtsbEjPi7U8j52t3PqI6GeEVy
	 tU2425ddgHt+TTx1XCtt8tiRrIk3aeS0VIkpruXHZV1s2RyZW6O8OgLffyvogHD+0/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFnddxhz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD1C6074DA7;
	Mon, 21 Dec 2026 17:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFnddxhz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90661F008B4;
	Mon, 21 Dec 2026 17:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875245;
	bh=C2bpIvZZhRU1sN92Gr5GzGvSTRkECjyygYf2xiQ+CQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QFnddxhzqdgJTrPykSw6Aq1Dv8gfYFR7XXfXj6mWqccTsFbuZf0sfAxoXRt1zCgmb
	 Ji0NADAe34qNCWqQoUflFyfo9356II7KQMOGsMFDL6QAcNQIxy45Y7wvXeD0xyp6FX
	 rHeT00RnU+oZ/8LzFuJ5gP5xpTzu/z/vqaG4rCtPdLoL7H0dFBGqnwivGBnwqFVU0d
	 puLNEyXNYPjC3CTBaksDQ5txf6ioi054TMAP/g5UuE1DfGqVfgs/+9yyi3KrSIlrYV
	 ujRSDv1CIKEm4IqBR4cnEppSvw+XkbPJEP8IFu4AC51nXfxEVBsgX7/LrCCP1ldEYc
	 9elTrpRhSs+qg==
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
Subject: [PATCH v23 10/27] fsverity: measure i_size under i_rwsem
Date: Mon, 21 Dec 2026 18:46:28 +0100
Message-ID: <20261221174645.47242-11-aalbersh@kernel.org>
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

Sample the file size only after taking i_lock.  deny_write_access()
prevents writes through the pagecache, but it doesn't exclude every
operation that can change i_size.  For example, a pNFS client can commit
a larger size to a file that it holds a layout for, without the server
having a writable file open.

The Merkle tree parameters must be computed from the same i_size, so
do that here too.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/verity/enable.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index 4f6bc8a2b57e..01f3e47a1658 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -239,18 +239,6 @@ static int enable_verity(struct file *filp,
 	}
 	desc->sig_size = cpu_to_le32(arg->sig_size);
 
-	desc->data_size = cpu_to_le64(inode->i_size);
-
-	/* Prepare the Merkle tree parameters */
-	err = fsverity_init_merkle_tree_params(&params, inode,
-					       arg->hash_algorithm,
-					       desc->log_blocksize,
-					       desc->salt, desc->salt_size);
-	if (err)
-		goto out;
-
-	trace_fsverity_enable(inode, &params);
-
 	/*
 	 * Fail fast with -EBUSY if verity is already being enabled, instead of
 	 * blocking on the inode lock for the whole Merkle tree build.  This
@@ -279,6 +267,24 @@ static int enable_verity(struct file *filp,
 		err = -EEXIST;
 		goto out_unlock;
 	}
+
+	/*
+	 * Sample the file size now that i_rwsem is held.  deny_write_access()
+	 * prevents writes through the pagecache, but it doesn't exclude every
+	 * operation that can change i_size.
+	 */
+	desc->data_size = cpu_to_le64(inode->i_size);
+
+	/* Prepare the Merkle tree parameters */
+	err = fsverity_init_merkle_tree_params(&params, inode,
+					       arg->hash_algorithm,
+					       desc->log_blocksize,
+					       desc->salt, desc->salt_size);
+	if (err)
+		goto out_unlock;
+
+	trace_fsverity_enable(inode, &params);
+
 	err = vops->begin_enable_verity(filp);
 	if (err)
 		goto out_unlock;
-- 
2.54.0

