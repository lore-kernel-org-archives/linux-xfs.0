Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036628;
	b=bOcYNZWqfoCR54KqMB++cAmOHq6KReAZ8iRpF+oI2aF2FSyZVe9kEu+oemc3S6wXQjyp
	 8aj5v7ePOw/cGCiHYPQHJf/pinJ/k5MoLs46dDB6o3HVhyt29u3xBgPLzgduJWB8WWIPA
	 514RXCaHo28nlZsD6DAFCnt9wRb6SM9ND+pW/PyJiZGtSudxWBFaTPr9wRMc8+6VRBw8B
	 VRcfPuuNz5WNLi4o6x6mdxt372vTMXyBzS1rnoLaq8qKtxrueqyrRTJicfO1fgWCX45ib
	 4jSRDxmlNoexUcK7hvza3tspatWNkTc7cMj394PTXMEHqBUULLnT1SdAcLlotJXyFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d+Esd9o949XMXcZ0XzwCJ/Roe5EmkAoJVclEqrq3qEc=;
	b=ipy3bzhNdFJ40xRp3nQ6WPl9A8aLu6lPjVxJI2edjhNwz/i+B3WVuR3ajjtMCDj+JXru
	 p5FRWG8dRv4yVn3iHm2IyicA3p7jiFsMv6nE8hbggovYh7fXAcO7G6Wqnyxvg0kcxN17B
	 jLi56R9RLKjmWenq+PO1am8lQJsR+SNEBgGSlSJrZJbdetHFdvclNMKSEez7ccvxkA7Gs
	 DB1Pfh6lG9FRCDrQYSeTBmZ+a/gEMoSIhaLlay1lzQpBDhf+rZblZWeq1nZtcSMDTZzbz
	 xr98zJFl2Xuqwna41ML6ZNejjL49RK75aJoLA7+DvyW65/iH6Ii+RAr2jHqPtYp6Rmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ1rijtp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B116606A333;
	Mon, 30 Nov 2026 11:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ1rijtp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 727CF1F00896;
	Mon, 30 Nov 2026 11:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036628;
	bh=d+Esd9o949XMXcZ0XzwCJ/Roe5EmkAoJVclEqrq3qEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HQ1rijtpRAXrUmKdd4+2DbmQ2dlfYHGx4H7JADZPbkET34Sj4etQdW/UTPFh59sm6
	 Rv8LdUWeZBD9JvRRKjkWtPCOuSTl50S9/AZ7YLRedjGxdFkfRZ5JF537dYethkqtt1
	 nWGCO94FNZx+5a/N4MIc6V8KB6Sfq80GGnGPKfg/Anyb6jMmCqSDTMKr3Byooh0lfw
	 bH6JCQDaOzIyBKG5FTEmm+dxIrFbZVEzRdQWLaxe1RsmM5QCOA4ZoYIrYI7/VmdTQ0
	 egUr8SZz8V9syRyQKlw7JqKs+mAgal8xkylk9szSxMeJL7UTLVpK80+dSdavZxo8Lo
	 kIDTsiNgaNXmg==
From: Anand Jain <asj@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH v2 04/20] fstests: add FSNOTIFYWAIT_PROG
Date: Mon, 30 Nov 2026 19:03:06 +0800
Message-ID: <20261130-f_fsid-v2-4-c11fd1a5eaeb@kernel.org>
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

Define `FSNOTIFYWAIT_PROG` for an upcoming test case that uses `fsnotifywait`.

Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/common/config b/common/config
index 69e5d83319b8..76b43b8c6ad9 100644
--- a/common/config
+++ b/common/config
@@ -242,6 +242,7 @@ export BTRFS_MAP_LOGICAL_PROG=$(type -P btrfs-map-logical)
 export PARTED_PROG="$(type -P parted)"
 export XFS_PROPERTY_PROG="$(type -P xfs_property)"
 export FSCRYPTCTL_PROG="$(type -P fscryptctl)"
+export FSNOTIFYWAIT_PROG="$(type -P fsnotifywait)"
 
 # udev wait functions.
 #

-- 
2.43.0
