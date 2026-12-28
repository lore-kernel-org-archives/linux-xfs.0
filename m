Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.87.16.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478290;
	b=4YhgJKqAb/z/s+54Y1EYCeaVnNcrLc3+11NLBlopV6p+ipzZTlUoObbTqcxG+jGpvbdj
	 TlOSMwmpbsAWN+QW3SXYE8RxbYq5RlSeFmsziUQCEYbUFmToTrJS7mTpwvf3Yb8F4ccqq
	 dRBTAI9Ct+oKMrEwHzGfqYYrCDx4qtuhyF+9TxORFsEYcc3Do547xJatqAA6o5wN4XuqO
	 8z0PL5K0EODwJQf6tKkqbhMsFOp5KngGNfh9pmTwGOjucRKqhmDNVbYBkiIjumdk2eS4e
	 I3SpElNs7WWJyuzabx/3pwV/l0ZR8j4eq1xIgnwYE1Oi8jKwxhZeDqxDhkbinSF4g4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478290;
	h=DMARC-Filter:Received:X-Loop:Subject:Reply-To:Resent-From:Resent-To:
	 Resent-CC:X-Loop:Resent-Date:Resent-Message-ID:X-Debian-PR-Message:
	 X-Debian-PR-Package:X-Debian-PR-Keywords:References:
	 X-Debian-PR-Source:Received:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:X-Spam-Bayes:Received:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=TlWfAnKDMlm4llHZcnVthIIF3XGVEKCEaqQbDHJHFrs=;
	b=wxFXCDgKj26UTY+aFy7Hlvx4PaofvkAUXauessIAAhxufR0wGh2egfBsBXBysfMbaKLS
	 hh3L015glXVfTbLWJDx2cZdZ0nJtKDX0eHy8Hvvz09tYOMfp4HuH/ClumhysyT5gMkxHk
	 pX4AwvJgo49JrS6f+RyssyU/GaYgoyJdBjPbDv10nynBFxopDsSu15X84S6BaFwGWC9wB
	 g+cogWkIfyfZZVrtBeqQ+OvKdN17Yoh0jOkJtircwxNzU9gJ9VuoktYDGftSfXlXnN2mG
	 YxUx/AXeCcx3QuS1I70v1wFW4qu5h66Xt+31Y0t6watk8a7Q53QE06cl4kpKjSFMOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=buxtehude.debian.org;
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM7wIfEe;
	arc=none smtp.remote-ip=209.87.16.39
Received: from buxtehude.debian.org (buxtehude.debian.org [209.87.16.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5372606A31F
	for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 17:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5372606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buxtehude.debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM7wIfEe
Received: from debbugs by buxtehude.debian.org with local (Exim 4.96)
	(envelope-from <debbugs@buxtehude.debian.org>)
	id 1xiEMD-00Ewvv-2k;
	Mon, 28 Dec 2026 17:18:01 +0000
X-Loop: owner@bugs.debian.org
Subject: Bug#1156637: [PATCH] debian: remove xfs_healer@-.service install override entirely
Reply-To: "Darrick J. Wong" <djwong@kernel.org>, 1156637@bugs.debian.org
Resent-From: "Darrick J. Wong" <djwong@kernel.org>
Resent-To: debian-bugs-dist@lists.debian.org
Resent-CC: linux-xfs@vger.kernel.org
X-Loop: owner@bugs.debian.org
Resent-Date: Mon, 28 Dec 2026 17:18:01 +0000
Resent-Message-ID: <handler.1156637.B1156637.17984782103562538@bugs.debian.org>
X-Debian-PR-Message: followup 1156637
X-Debian-PR-Package: xfsprogs
X-Debian-PR-Keywords: 
References: <179660816398.11164.14987502874685250247.reportbug@fornost.bigon.be>
X-Debian-PR-Source: xfsprogs
Received: via spool by 1156637-submit@bugs.debian.org id=B1156637.17984782103562538
          (code B ref 1156637); Mon, 28 Dec 2026 17:18:01 +0000
Received: (at 1156637) by bugs.debian.org; 28 Dec 2026 17:16:50 +0000
X-Spam-Level: 
X-Spam-Bayes: score:0.0000 Tokens: new, 30; hammy, 150; neutral, 145; spammy,
	0. spammytokens: hammytokens:0.000-+--systemctl, 0.000-+--prerm,
	0.000-+--Signed-off-by, 0.000-+--Signedoffby, 0.000-+--U*bigon
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25]:51562)
	by buxtehude.debian.org with utf8esmtps (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <djwong@kernel.org>)
	id 1xiEL4-00Ewla-2p
	for 1156637@bugs.debian.org;
	Mon, 28 Dec 2026 17:16:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id CFC2261286;
	Mon, 28 Dec 2026 17:16:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 77E091F000DA;
	Mon, 28 Dec 2026 17:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478206;
	bh=TlWfAnKDMlm4llHZcnVthIIF3XGVEKCEaqQbDHJHFrs=;
	h=Date:From:To:Cc:Subject;
	b=QM7wIfEeU+Uc0G9jkNF1vLmH2NStuXtOO8r0H4Y1YfD6ByxoopuLiRBhl4EH4zeul
	 Nu7R+ePuhg7iHFtiSqNw+POJc2TPiXBmrW/yTtDtzYFykg16uWSZ3f0xUG5IgMOEfC
	 XkbXd1IJt3c+7zEoPw2hXPDIER0dNyzfht+iUsPBgrMDXjGZ+6gsKJb23ACKyG2prB
	 hvWcUuwjq9Q7GpDGar/hURQuk5ZRa9rkGqC4HpiargKBBEk3YdywHzr6NrjlyK6s48
	 jU/9pwxlLEwgIHBW2R5h1rhXVFu+UigeHwY/niDpxtxQLrspqOXsyX4NQWX3oYMYjx
	 LJDnUa+CGINLw==
Date: Mon, 28 Dec 2026 09:16:45 -0800
From: "Darrick J. Wong" <djwong@kernel.org>
To: Andrey Albershteyn <aalbersh@redhat.com>
Cc: bigon@debian.org, 1156637@bugs.debian.org, linux-xfs@vger.kernel.org
Message-ID: <20261228171645.GA51435@frogsfrogsfrogs>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Message-ID: <20261228171645.TfTE9ZAiCzqQEKSOoEp4GqtX43xsaTYCwa1BTL4ZQS0@z>

From: Darrick J. Wong <djwong@kernel.org>

A Debian user complained about the packaging scripts forcibly enabling
xfs_healer@-.service (aka xfs_healer for the root filesystem) even if
the root filesystem isn't xfs.  Nowadays, xfs_healer_start is perfectly
capable of probing for xfs mounts at startup and starting xfs_healer
instances for each of them, which means that we no longer need the
package scripts to do this statically via /etc/systemd overrides.

Get rid of the entire install section of the service file, remove the
opencoded dh_installsystemd overrides in postinst/postrm, and purge
any existing xfs_healer@- service enablement symlink that might exist.
Note that this will leave any service *masking* symlink untouched.

Link: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1156637
Cc: bigon@debian.org
Cc: 1156637@bugs.debian.org
Cc: <linux-xfs@vger.kernel.org> # v7.0.0
Fixes: bd61d2b9c8527f ("debian: enable xfs_healer on the root filesystem by default")
Signed-off-by: "Darrick J. Wong" <djwong@kernel.org>
---
 debian/postinst               |   10 ++++------
 debian/prerm                  |   13 -------------
 healer/xfs_healer@.service.in |    7 -------
 3 files changed, 4 insertions(+), 26 deletions(-)
 delete mode 100644 debian/prerm

diff --git a/debian/postinst b/debian/postinst
index 966dbb7626cab3..987fa4d8186984 100644
--- a/debian/postinst
+++ b/debian/postinst
@@ -21,13 +21,11 @@ case "${1}" in
 esac
 
 #DEBHELPER#
-#
-# dh_installsystemd doesn't handle template services even if we supply a
-# default instance, so we'll install it here.
+
+# xfs_healer_start can start the service for the root filesystem; it's no
+# longer necessary for the package scripts to do this explicitly.
 if [ -z "${DPKG_ROOT:-}" ] && [ -d /run/systemd/system ] ; then
-	if [ "$1" = "configure" ] || [ "$1" = "abort-upgrade" ] || [ "$1" = "abort-deconfigure" ] || [ "$1" = "abort-remove" ] ; then
-		/bin/systemctl enable xfs_healer@.service || true
-	fi
+	systemctl disable xfs_healer@.service 2>/dev/null || true
 fi
 
 exit 0
diff --git a/debian/prerm b/debian/prerm
deleted file mode 100644
index c526dcdd1d7103..00000000000000
--- a/debian/prerm
+++ /dev/null
@@ -1,13 +0,0 @@
-#!/bin/sh
-
-set -e
-
-# dh_installsystemd doesn't handle template services even if we supply a
-# default instance, so we'll install it here.
-if [ -z "${DPKG_ROOT:-}" ] && [ "$1" = remove ] && [ -d /run/systemd/system ] ; then
-	/bin/systemctl disable xfs_healer@.service || true
-fi
-
-#DEBHELPER#
-
-exit 0
diff --git a/healer/xfs_healer@.service.in b/healer/xfs_healer@.service.in
index fd1aaf20e20bfd..e5edf646234061 100644
--- a/healer/xfs_healer@.service.in
+++ b/healer/xfs_healer@.service.in
@@ -99,10 +99,3 @@ UMask=7777
 # No access to hardware /dev files except for block devices
 ProtectClock=true
 DevicePolicy=closed
-
-[Install]
-WantedBy=multi-user.target
-# If someone tries to enable the template itself, translate that into enabling
-# this service on the root directory at systemd startup time.  In the
-# initramfs, the udev rules in xfs_healer.rules run before systemd starts.
-DefaultInstance=-
