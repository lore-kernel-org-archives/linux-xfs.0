Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036655;
	b=B9nG9oqW6s4aLT7VzsY/5bAUY2IplC71uUa5z4e1gPQoTjaIA/4ffIPjOQw5Jbl2B4yi
	 RfVqhU/sF/0fWgQbIFLL+Qy67j4SVwtPdvfUDJYakVAIHt8NwIO4l2xbcqyrJOWa+7Ei7
	 8yaleNUoCZaWSZD0va2ptMgviI8IaXg47wdNpcCbGpu5ZOI+U9Toq5EdD3Y0WSRa7hftX
	 9lptbjpFNUmHTSxJ4+EvfD/reMDKYkeTIln48AHb4jNGHKZF5/ePuGBQReZxKofZW4EDK
	 QGQnY4u5uOakFIYuAbqVAuvH2su0tLJiqdKvY9SS0ySRPzRSyVnKP1S9kerNkvPGnAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ydSt2kN0AOaXJyxifTYBTbxn0B0TrORl2tDzwlEU1mo=;
	b=xVJrWwCqV509OYlBVB81HOpj/fMyKcOtuyRRWO0bXPPRune1VxQsSiJKO0AEYVabGIuC
	 NuwFNL71ZlcszoM1uG6AZVMg96Pn6wwQH+BBpngEiVTTG2hoKi97j9nucPPTm6HOwN3Ci
	 LazXfxGs1ulIfRs8+6t1cIsoLjSGesPIdGhDP1Jhz4YTFnJTsH25/RQfKgygNpBzHppoI
	 87G94KseCDrfRTeON1OwBD3phQit+CJ5L0dIAA0vdsRoRPOEta+kHq1fcR6Y6eM07ntBZ
	 hy4iDJVu20rBW4SkDYo4dRMJhBvgbpgaK7BNlXiYAEcthNfuZbevr/ivQALfwZjZgOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STon4LDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4429D606A32A;
	Mon, 30 Nov 2026 11:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STon4LDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 068B31F0092B;
	Mon, 30 Nov 2026 11:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036654;
	bh=ydSt2kN0AOaXJyxifTYBTbxn0B0TrORl2tDzwlEU1mo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=STon4LDAC2zwXYXia+6hARQ5Eyp5np4Iri1R91kMAaTUEDncuyh9YLnHmYhLC6R90
	 zUWIIJK+GxkcljkS6PLKPJjRFHnyRJvL5cO1a952zR1t9+nWaBSph1jBuqoQV4vf00
	 Q9ri+eFjwTF+bS9Tz2pivNp7GaIiows8W4re/tRUMlKT3faiZtBIbwNHJMaem643/p
	 Vh9iLZyT7pT2Zgkb3kvzlXTo/inorUDe810c4vyrmnQVnezyS+5gybjv7obUn17ySk
	 8H54wR8FIU8nHzQz5Os3hO2aBagDTj+NiC1jsH3PvRLFGc5ZA4NmD8IanRNbkYKZfo
	 fgr0my1dK3pog==
From: Anand Jain <asj@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH v2 15/20] fstests: add _change_metadata_uuid helper
Date: Mon, 30 Nov 2026 19:03:17 +0800
Message-ID: <20261130-f_fsid-v2-15-c11fd1a5eaeb@kernel.org>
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

_change_metadata_uuid changes the UUID of the golden filesystem before it
is cloned.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/common/rc b/common/rc
index 1f58a15283cf..22a5e2cfeadb 100644
--- a/common/rc
+++ b/common/rc
@@ -1577,6 +1577,23 @@ _scratch_resvblks()
 	esac
 }
 
+# Change the metadata UUID of the given device to a newly generated one.
+# Args:
+#   $1: Block device path to modify.
+_change_metadata_uuid()
+{
+	local dev=$1
+
+	case $FSTYP in
+	xfs)
+		$XFS_ADMIN_PROG -U generate $dev >> $seqres.full
+		;;
+	btrfs)
+		$BTRFS_TUNE_PROG -m $dev
+		;;
+	esac
+}
+
 # Create a small loop image, run an optional tuning function ($2) on it,
 # clone it, and attach both to loop devices, returned in ($1).
 # Args:

-- 
2.43.0
