Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798708261;
	b=QNc36vFFOti5PT7tMf5Lj+3MGaFJBIo7jnOa3l0oHG3FyxpaUFjwT/l0p33tjmsTGaPu
	 rwhevj8aqp48zLcB2lkIthOZVDqnovywrZDyzx8pTmoQNZRpn9yhvXh5ZqO3Bysh/ZmAr
	 F952FzgWUKGq4Bd0xbkqLdP5ds9T/4armbwqiNXHl3e+L3I1dosc56EGtyvRecpWpd/zD
	 EV5XJpl+iZtawEFLhDNx6iRDAy3TmTwHQ6VE9yTLz4jp+mszaL36fbtXMvmVJOYxbqJh3
	 oM+yyWJRZbuu2O++a1SxCuGkzXH9kdpq+3X4DU56kFTHi4KaUkPM4Dv5GO8poVA7JYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708261;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d0tnV+1qlrahVltWZZcSlm5m3UbZFbk+a7+SiuVZXBo=;
	b=Y+Ql3ZTLN893eHO3pn6wAfN2w9yQoNVaKFF58HsQUsYv3YFheu0jHrRw3KQde5lGk5JQ
	 U3UBMVhiuOh23EtYTUsoCjMcZOEcUSCSpTFUxrkwX1I48GhseBEuIVEG/f1lsCMUAl49z
	 R4uztLmbWdWMGTzq3M91+RnXQY39WivyJFrE0IYE/3hkc26oQVBLNGCqeWBfWvMxJwJf1
	 L9Md9/Kdsvtp8gUP6MuIBfZwe7+1ILw3Qk1Ew3M6zkj2WMDAz6g3TjHSNaKcBEXyX5+BV
	 KfaKrUeli7IIe4qr4vrp3ENWhvXI7dglWXmRpygkgtN+1ChjicCfJcOnkYY1Ipbelpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beqye7J6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E1F606A31F;
	Thu, 31 Dec 2026 09:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beqye7J6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798708260;
	b=rYsGkr7S5N67BrQzFG8AAHdmKKaToskMPCd4ROTIj110HnwtgybotnXZYXvvyJIR6gNI
	 j6RL1jMzL/H392nXw2wdxsGP67YoWIYi/wxp1krlbTpx9zA20itdeSRS5tnUeRRe5gFeS
	 GoE3Zon2pBTHCqwnxQRUBgAG83NRqqyKfQr1GM02wZ7dwU+CS0OOTuuQK35fq0T4wMQaq
	 gzCeytxxr9JdZSphd4Guvm7kgDteTOBTXCptwpvrubVFn+KLDxp3hqL1D4wix03Z3swJ4
	 VAVU607qcLmSF2oTOLdF4hZZYoffSRUwLxT0eJwP11jGMxwgJAzFzcDHAqOSdKAfVSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798708260;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d0tnV+1qlrahVltWZZcSlm5m3UbZFbk+a7+SiuVZXBo=;
	b=dZbksh2x+IltIkKDLc9gShxxi6q9BkzgOJ4w9v1E6DUGFB3AsW4lf4GvYpqb6cpvGPSw
	 JqwcbslPOdpEX1LM89Kzj7NKq3TsM0U99znhucu8Seck7dLh+xvZH9p2zjHhrpQRMEBRJ
	 oLn6oqqbWE/k8pn7W75zDTkgtvk+J8MbPuuBzSvHeTfoj27kQPd1jlTMN+VeqCgQ4vWTu
	 35ppk0idY42aVtzTqY1GOkXQhQXXnv7g277gGiw3pTy0pWpPriMEs7FoMkIGFUcSSz1zi
	 fdOzk41Mr0jciMfhnaMR+Q7/zufyRsrgdxpnQbH/HB7ID/GcyvRLl7GYf/4Bee4tNBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E84E1F000DA;
	Thu, 31 Dec 2026 09:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708260;
	bh=d0tnV+1qlrahVltWZZcSlm5m3UbZFbk+a7+SiuVZXBo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=beqye7J6DKeLozRe8daPQG3zGmeB/AQihgLxCbkW2k4vuz4Y7Y6CH4XGc/bWU1SMH
	 rXsa4so7X71i/A9HoICV5iOeZzhSKTIrKDFYQeMoE6GquQBxk4bm4FNeRJXiW0QvOQ
	 HsX+G2p0xxjhCkg4tPkqQ0Fnf+X+eneMAmz6yKkirbIy3uFFyRirmKfqMshbcr2uh6
	 Q4hiIUdker6VpL2CRhEhsvvYFx3ipLvETtdmaNABtcRR8JdAEyBzs2tBG2+x1gh0TY
	 2Qh1zKW2xespAFe1cwWsn8Wsjvg0b+hIzzLmpgY93rcgS5hK+ICxURP1605ZCf+vzX
	 t/SHdEzYu4HNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BFA8658E04;
	Thu, 31 Dec 2026 09:10:59 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 31 Dec 2026 09:10:46 +0000
Subject: [PATCH] xfs: bounce direct reads up front if XFS can't verify the
 data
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
Message-Id: <20261231-xfs-dio-stable-read-v1-1-fea62373059d@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA2Y0Qp6FXEx0/lTI9LKpEqh9
 O6Odvkt3lvIUQxOl2ahgo+5jUOF7Brq7nHowZarKezDScJBeFbnbCP7FNMTXBAzi4ie0baq6Ui
 1fBWozf/r9bbZ3+mBbvqtaF2/k8zzNHcAAAA=
X-Change-ID: 20261231-xfs-dio-stable-read-111f9e55ffb4
To: Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, 
 linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798708259; l=3576;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=gX5+2XeHyDQnSMfzrad35H5GbRwA4y/SsBHLajHJTX8=;
 b=1hDu2c5gkC89KcJC0IaMn+yLtwNn3q8Rifxv4WTLmwVsaRXPbbJH6Efvfjbo3+dkKjaEBU3uz
 9Ia4a/WpsE0B1dnfIZAKDxvOpihhgkV/KNQ65Nt2qTfjuheO3AQDJk6
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

Lazy read bounce buffering reads straight into the user buffer and
retries through a bounce buffer if the checksum doesn't match.  That only
works if XFS verifies the checksum itself.  Other devices that require
stable pages verify it below the file system, so XFS only sees an I/O
error and never retries.

Software iSCSI with data digests is one of them: it calculates the digest
over the destination pages after the copy.  If the application modifies
the buffer in the meantime, the digest doesn't match, and the initiator
drops the connection and logs in again.  An unprivileged user who can
read a file on the file system can keep doing that and stall I/O for
everybody else on the disk.  The csum/read_bounce attribute can't be used
to work around it, as it is refused for these devices.

With an LIO target on loopback and CRC32C data digests, an unprivileged
process doing O_DIRECT reads while writing to its buffer and another
process doing 4k write + fsync, for 12 seconds:

                    connection errors  reads        write + fsync
  v7.3                      0          no errors    4388
  v7.4                     12          all -EIO     2
  v7.4 + this patch         0          no errors    3557

Without the digest, v7.4 has no errors either.

Before lazy bouncing was added, XFS always bounced direct reads on
devices that require stable pages.  Go back to that if XFS doesn't verify
the checksum itself.

Fixes: a9a7b9e8686d ("xfs: add support for lazy direct read bounce buffering")
Cc: stable@vger.kernel.org # v7.4
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
The numbers are from v7.4 with only xfs.ko replaced.  The version for
current mainline is compile-tested.  Not tested: a device with
protection information, and xfstests.
---
 fs/xfs/xfs_ioend.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
index 900e9593e32d..22aef5f448b3 100644
--- a/fs/xfs/xfs_ioend.c
+++ b/fs/xfs/xfs_ioend.c
@@ -120,6 +120,30 @@ xfs_end_io_read(
 	iomap_finish_ioends(ioend, error);
 }
 
+/*
+ * Direct reads only use ioends if the device requires stable pages.  Lazy mode
+ * depends on XFS verifying the checksum itself, so that it can retry the read.
+ * If the driver or device verifies it instead, e.g. iSCSI with data digests, a
+ * modified buffer results in an I/O error, so bounce those reads up front.
+ */
+static bool
+xfs_need_read_bounce(
+	struct xfs_mount	*mp,
+	struct iomap_ioend	*ioend)
+{
+	if (!(ioend->io_flags & IOMAP_IOEND_DIRECT))
+		return false;
+
+	switch (READ_ONCE(mp->m_read_bounce)) {
+	case XFS_READ_BOUNCE_ALWAYS:
+		return true;
+	case XFS_READ_BOUNCE_LAZY:
+		return !(ioend->io_flags & IOMAP_IOEND_INTEGRITY);
+	default:
+		return false;
+	}
+}
+
 void
 xfs_ioend_submit_read(
 	struct inode		*inode,
@@ -128,8 +152,7 @@ xfs_ioend_submit_read(
 	struct xfs_inode	*ip = XFS_I(inode);
 	struct iomap_ioend	*ioend = iomap_ioend_from_bio(bio);
 
-	if ((ioend->io_flags & IOMAP_IOEND_DIRECT) &&
-	    READ_ONCE(ip->i_mount->m_read_bounce) == XFS_READ_BOUNCE_ALWAYS) {
+	if (xfs_need_read_bounce(ip->i_mount, ioend)) {
 		iomap_bounce_read(ioend, bdev_logical_block_size(bio->bi_bdev),
 				xfs_bounce_submit_ioend);
 		return;

---
base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
change-id: 20261231-xfs-dio-stable-read-111f9e55ffb4

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


