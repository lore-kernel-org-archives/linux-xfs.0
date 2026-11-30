Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036635;
	b=y4/8CgtEWs/Mfz8twSZCw6gcJFFTASfAkuwdCme/uOv/vIx/xu4Ww9tbr+sjB3CSkhgS
	 JYgciulPjjeuIeuTsS6MXzMlAwMrYGZgpVMjKYQMlfA7TylTJUQ32C/7CIX1hJjadcLC0
	 UIcmj39YY0G7ENkeHq1TzEFJr6vcWSdf04dJmBNKHmgSt19S8RiPjUMZoYI5A+GvtOTvv
	 jYrxRcZ/lpy6ry/iv5rHEzCbbA4HtGyVX7uOnFDP82/DVtteU4si4B4CRtbmI1unScmVt
	 NLtqGqUgeek/ZWU6Ib5tu2PNkweC5bT+r7KfpLo4GmRSFobnC64tc5qhJbd+pVjuWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G6QYBPBjpTHvD8iY/FB7OdFlNR/q5vv/zBXmcSxKHWI=;
	b=fHWe3pQmPFdTDdlg+x6prvHFByy2rG21EDugTySSq5xvwLzGGQCE9okcM9e0XQTYTL+J
	 jrDjf4skt8fulUqN5oJpNIpAAFlulmJFEfcIfm6ppJtgMUT0lMza2ROiUdfliewQI7+9H
	 JWiBuHQZhtiDDkm/Upie9p107mukKgy/XKNP6TF0sQ4vM7NZG9PtoQJgg/O8GUOPgK6mk
	 1HAXTmtHtWCUTW9CtYofgJbDY3peKiLYIm3MQxT7KoZ2GNMkpLliVNFnrssr4tAWVnLEe
	 ue6RIVGWFTmQEwFNw7cwnUtrRfuAtTnQPz2kd+6TPDvCaueTzMLvVHZVygs1909p81g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFbXIUm4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFEE606A320;
	Mon, 30 Nov 2026 11:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFbXIUm4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2421F0093A;
	Mon, 30 Nov 2026 11:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036635;
	bh=G6QYBPBjpTHvD8iY/FB7OdFlNR/q5vv/zBXmcSxKHWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AFbXIUm47dz1J96BnmyazOYF0jOWX6BDy5b4yX8MWi64heQf9Xdn2+8xbTOQed0If
	 LouQuaGZRNWQTWnzWIpJc1Czja6sWaEN1XS7ljPBCj6FCG7P2FL0OszgzNHWGwX17Q
	 gT/70I8FqAgA5x23KA+RotqTpjFbcTAJs83wCMDaBVA7EIO1pL/H0+sYA29ObPHO9H
	 lSxbRTahF+koaJ3QnDxkiovSMyW4cg7bjQSwpPXGJAKcw4SUR8tskXdou6UG2Tu8pf
	 klzrOSTHN1/4XHLhTYacUdZe5j4fN7cCNA+jHAqvsr5/+0Jui5udSk9zrMzIr+WXX2
	 h1mmC43utdWDg==
From: Anand Jain <asj@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH v2 07/20] fstests: add SEMANAGE_PROG
Date: Mon, 30 Nov 2026 19:03:09 +0800
Message-ID: <20261130-f_fsid-v2-7-c11fd1a5eaeb@kernel.org>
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

Define `SEMANAGE_PROG` for an upcoming test case that uses `semanage(8)`.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/common/config b/common/config
index 76b43b8c6ad9..e8fecc168e5a 100644
--- a/common/config
+++ b/common/config
@@ -243,6 +243,7 @@ export PARTED_PROG="$(type -P parted)"
 export XFS_PROPERTY_PROG="$(type -P xfs_property)"
 export FSCRYPTCTL_PROG="$(type -P fscryptctl)"
 export FSNOTIFYWAIT_PROG="$(type -P fsnotifywait)"
+export SEMANAGE_PROG="$(type -P semanage)"
 
 # udev wait functions.
 #

-- 
2.43.0
