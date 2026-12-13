Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184243;
	b=lvJ52KaODKqy3/v8wAxsW9uMa6e/HzhaZBkm1icydujquvBEP6gfjICHOEwo9sKhJq+w
	 l/2XO89Qv+dqBRsJY6ZirbCrCFxjrEuP2Eqf7BBq8zYUNoB/0o62/EyRcfUgUiJEeXIzW
	 HyKJfb91uvRaHj0x9OoFp830AKv4mDKZkTYqMNd+CQjYAtNMl887FiZ7jm2J1tkJyS9rG
	 BKx1xSJAR4g+JF+eh1wQIU1MJvyokT5bJKZbuILBvX+qOrD/y3jY+vPZBW+1hqLiIxny+
	 DftCCpFH1MPXyvtbWuABxJ0O4Ba+++iTuzY9urksVNFVbcePkkJD4O5ZiUR1UYKZGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184243;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=;
	b=pvhDHHIR3WkKUz/bksyMU2fPgamwrX+3NZRvQ5lcizm0lElqVny6i+9/tBr3m6BEttfg
	 Wn3fcbNEEs0230r16gGSgiFryB+ZlAVgFiZ1mGHtIBZAyuX0M//U8tzWyZ5Cuiw93hU1+
	 23fHoeX5QsHB0GErRhsOCbNVIPl53E7RPMcJ20jqxkVMnlXurXuiIJalrNOS8/Wye7q4s
	 wvegGYB5y786jxF5PkiIfgqah1lNiLn7sigUJpKFkTOG7lm71rkW6/wlAU1ZPpShgUKmZ
	 yGGwI94jkwYFm9sAljyDoUyAvQSC7Rmde+QpqPwoWOvUNkb184RPVe7mWUQZFsOVJ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2vUBYcS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37985606A331;
	Sun, 13 Dec 2026 17:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2vUBYcS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79401F01567;
	Sun, 13 Dec 2026 17:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184242;
	bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=d2vUBYcS56Gjrl+u76/3DXU2x4xaJGokqeOiUpe1+evZ3cfT/0SJJ8weNmKMkdROK
	 P1nXd/hmdhoom8XsiIey3EmJh52+DnZEisbmzPZdOru5SvvClv3pMurfVbLFTy2V2r
	 vCKy+tg5XxtsAe3ctTooVFEIUmc6gB5qNGI5sItoV7CmwEFoE25lH0XJVvSv9cQ43T
	 6/gbFReu738RBAhNjoYnhxC6vpDucz/GZtx7ipgbrpq+vMMAgGvM87lVmuVZ4H9Tn7
	 NKEQJ+B3B4y9ja5sZd4a41/K6OmKjI6LXCA7mwpamWT4GVA2ISy9dFIn7fwaAZXQd8
	 00bIsULzVEHhw==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:04 +0530
Subject: [PATCH v3 01/20] fstests: introduce _require_clone_mount() helper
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-f_fsid-v3-1-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1059; i=asj@kernel.org;
 h=from:subject:message-id; bh=lqOoXplgAXW0fsKf9XDSfuRu3vMZmdyEhh4xBlGQzZM=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj3tefjt0gODhr5N38/8qQics0Dm27fGi7wBVjonv
 taYWx1e1FHKwiDGxSArpsgy96Nx/LueGY1W5yfegJnDygQyhIGLUwAmcqKH4X/FSRcfp5jqx5xp
 bzaKV4sk1hU4c0q/tp7W8vf8zN+XXmcx/JX4cf+b0P/q3ibhzX8vH71Tea1kWljLGaUv3evkGpJ
 q3vMDAA==
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Add _require_clone_mount() to common/rc to check whether the filesystem
supports mounting cloned block devices simultaneously. For Btrfs, it
verifies kernel support for the temp_fsid feature, while skipping
unsupported filesystem types with _notrun.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/common/rc b/common/rc
index 750a8d836ccd..e6d2acf84dc6 100644
--- a/common/rc
+++ b/common/rc
@@ -6193,6 +6193,21 @@ _force_inplace_writes()
 	esac
 }
 
+_require_clone_mount()
+{
+	case "$FSTYP" in
+	xfs|ext4|f2fs)
+		# No kernel-side restriction; always supported
+		;;
+	btrfs)
+		_require_fs_sysfs_feature_attr temp_fsid
+		;;
+	*)
+		_notrun "$FSTYP does not support mounting cloned devices simultaneously"
+		;;
+	esac
+}
+
 # Test that a filesystem can do writes to a file in place (without allocating
 # new extents, without Copy-On-Write semantics).
 _require_inplace_writes()

-- 
2.43.0

