Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469695;
	b=Xq84QQPzmgiEEgFpuCEzwUgRrdVkVU7T7m5hDnOAiEFgY2dVloe4s+OmhlKBG6DHm9m4
	 ok8eMsx2p1YWr3zZpcfSRFyIXfwEoZRsqfkBuRP30ysYAUkAe//pCkHJ+aFnOKsOnUHTn
	 NfL9J+N99/mjWQ1vEpe5elryO2fZIkMPW5wjx7EGG0bHi7mmdzH1SE6hMz7/dIecNC9bR
	 iiPygaMiGzhq8qwEMU4GADfxGC8wMMh/WpFW25yo7xYE6Q80j80wCwd0wPhHlgrgiUKMJ
	 F1AxDFH08YRjTVWn4YeJud9h6gNtdeBIjfHkizUrKCJjacObUcsTw1osowffwUvop6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469695;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=;
	b=KL3nEXf+2e7xBd5ymv94LA0Ha+WnpJnvGSb9NMw5Ur5y0YjPzYuVvj0ORcCUHr8JuVK9
	 ay50PIp0nuIP1g2MCxbbWnI6Er3p/He77I31bxPGBUGHTsli1aWmY9XlAfDd1qHIuP6sK
	 8XrTfZuFc6ZgAyQ1pHCcfK9qu0j6RfnSSkJT44qy4oYTcsUIfqwYOXiSD73etnL5swR0V
	 NW2iIzMYR6niJ2x7kpXcwvCgdP53IgpidZ6SNRmeaSW/v3v8Rroi6ZoryXpCQ1feUwcsg
	 pMxNSCjI1mPeaGDZ2Q7quwTrf/FNb6BdaxBmyOctEIH20dzeJG4Zf78T0oam1xvi/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esCgGtUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17843606A31F;
	Mon, 28 Dec 2026 14:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esCgGtUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625071F000DC;
	Mon, 28 Dec 2026 14:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469694;
	bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=esCgGtUqxbLTarqA7FHG5eiW+T5153gK+eTOlUMFRTdG1yvFVQzgX58aIF4fMQNZx
	 VvRsAfoqIwzvBuqkRjJCPqInfOHVyxoxsVTQhZVXenrVudrr8z1SxdfySuB8E+6Xck
	 NWKla3QTaULKaQRqx3lHeqiH38E5Q/RWOqaAAWFPbCSSnw4R8gj+dp9Q3NOG4dD/8G
	 +QsvKz1U/Yxh58QCfJ/poaZ9XxsBlQ2VDPPdoOjM/lANcvu//4m1MoZbyI4NgfMivp
	 tuZf1eq6OEaZNFiwaI9V2yWaPu+H+QXT2cKYSeXvy+eW3Nq2LiaAh8TBT+zL9l/V74
	 F64XfxCtsXAuw==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:37 +0800
Subject: [PATCH v4 01/19] fstests: introduce _require_clone_mount() helper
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
Message-Id: <20261228-f_fsid-v4-1-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1059; i=asj@kernel.org;
 h=from:subject:message-id; bh=lqOoXplgAXW0fsKf9XDSfuRu3vMZmdyEhh4xBlGQzZM=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKow7Z70RE3SeYhLLK9jNJXV+hcvhuWrXLnW/3S//a
 0cUwxTBjlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjARGUNGhhNTc5Xd99zv2KvW
 bTv7MJttdOeHrgXBZdM1ePbpuJXlbmL4X7Zpuvb7/CkvElaqHWudYmIvl976Oennva3vQ+oKN2S
 G8QAA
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

