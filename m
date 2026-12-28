Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478206;
	b=CuZE/GWl1igCv5cQgLGY+v/mQEBo8eAzIYkqwgol0Ruv1nH5gypX7+GqgX2etGuCGf0b
	 pnfJd4qUmQVHsYDK1bkSAF/JkIRPc8k6GML4zJhJGa/fbIYqpjZnDI5Fx4c5ODLQpuzv/
	 /MxX077qzkzdYEEbe+kOkCmDTEC6ASoIdz38d6BTpoU+QN2QWh6xf2bP/rfXGsrJNycYu
	 DLI1e9qpgKlX2s0XueGgM11nMNkCqH3BD4s7EXcGxLEEx7KDCmolWSY1i3OR0PsHMPf6d
	 ZN1EX93uEcIIkdTVFHK5HAvlxR6c6Ak9QVRvHofe3cQliJHcKR46eP/WNgmO0T1wIvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478206;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=TlWfAnKDMlm4llHZcnVthIIF3XGVEKCEaqQbDHJHFrs=;
	b=U+5m+TUzCLFyk5KVGyUnFjZxTzk0wqmhuKo50OULcvH4iYxX9G7n5uPPVfUFz+dLYz43
	 Y2o8OYZciYEG+JYX1JEMWf4xcg8boovDsoQ7dlvGgBtQn4c8QDSdpmxL+T5+lsHpKxktM
	 B75zs1BT6+emN2TZjeOWlaH3yr/r7110qulA0W2/9YO4iQzHLSy2YRbq2XM6dnoaJiT+1
	 1McV2g++d9Zo1G9Q4oyfpQeWb8eP/dMQoXn9yzed2+8AJsm5k28FScWemSkHUWJAubGOg
	 XPWkBoDirhR9lX9j4QrrqRzwhiahxYIXs031OehWRabilTRbY/4WCt/g8DOo82gIHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM7wIfEe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A8D2C606A682
	for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 17:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM7wIfEe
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
Subject: [PATCH] debian: remove xfs_healer@-.service install override entirely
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
