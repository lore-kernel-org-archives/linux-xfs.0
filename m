Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835893;
	b=tvc58CsBcraEJnxFOaUVRnmz99c09ZZ7KJmI/cmf6iNnq/aoUiPWn1UPaF7VFAw2fTl2
	 pzlEJWspLwwEFsBz3Cp7p0Pv/zxkT3HVzBR5FGiA17iQ+TU9KoO+VS6uAfmzJ/qbGalsE
	 /I20pjluXTF/9d07mnoX0io9N0Rxp4ejXAyPOtj9oD6NMBLtVVkrwNS5VdwTl81N+N6Wa
	 XtO7yFe8d1FWfPrOz31oBJKaz5F9YEJ6Vyhhlvqq5chXITk/F/v2KcDfydtctd3AXiOtI
	 LoTQKqpZPK8LZ8dOv7DF2Rvp4HlNlsLmpSApTksC+x02rVWY/C6wuFZRYixOQqeB/wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835893;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=E7LjZvAFq+aCMnGOuLzEOnThYP5faF5wrAVgTMEem1c=;
	b=pkliJPBHKVSPIKZmXcmDp6sD89b5d9m9Hr6tS1zUBCwnAerKcDpHwm+2iORf59CQUjbz
	 xrrLpGHVTrW2Vm29/L5uAQykHR5rAHKMg+ndsGa5ywm5mlaKIXn6MpMjhWOyhMnT3sopE
	 NEKS7kryDD6iQT+vQvdt7lFRVq+yMCeyswUM+1gcvsZeGTaWEetbMWLvVj28fAXVLw6so
	 8LYWBvMg0+Od6hyGlFm8h9415STZMHgi3Faee/VKabnVGw+icurZndFYo1BXKjIF/KSPA
	 d6LtUOMbUHe3lBrFqDmcAQYLK30eM9xQbV/9xYimWdlUBqNOFoa3I1jQSK9LbZnlLzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vt836clX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87A8606A31A;
	Mon, 21 Dec 2026 06:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vt836clX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797835893;
	b=Fy/qDFiQvMRaaB0rPg6CPKw6HCSyC+SCK4nSuBFooZzGnVAagk3WQ5r7VN/FGE4whFPx
	 OSf2QMbZPatgtpYSoTh29Bxt2U5cwOfBbxVI6m3Wp7cWvxN+ja0ZCCv7GFC9TnZ2DHdp5
	 EVhs4io0Mu2bJBEpen84N5FWLrfhR5wxaeTHADtIfn0hWqUkGWA19Pc7QiQVI1F50z6XW
	 lm0Wa7n6YkutLBXszjy4HZo2s7utSPvZUIAIiRI8VPALFURCY3hToyToXV7hQqLQblvJY
	 wxe1UL95lZ5URDxU39sJK/RLXUifbvt1pJeRiCCkBO4WX+KCro3o2T4j7QwnRdbgc2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797835893;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=E7LjZvAFq+aCMnGOuLzEOnThYP5faF5wrAVgTMEem1c=;
	b=wQnUSPsd0+Ug4Q7KazWljHvX7pd5PKr9No8ikm2i12YBYl804+zQkVJJJ4Nj/t9/85F0
	 823Q+HyN05k/2CK1YEclF2OarkFQlR7bdY1aTxY65rd6uvmLAPXR+T4XqN8/DmlgpGf1M
	 eVVhMDhTqIBOAPwX2oapS/MacRcvD1ct17+SpNnxki360E4YatlDzHQmhDUT/uSbd9mGM
	 bv7RV9ClIG9/nNLMRJHwoSb68rSM1GnMKspnaBrwcYkGkFY4b7izYn8zUUrgum4dwuAoz
	 L+QseUIruChc8s8Ayp6zeVAo2K5SgC1SoIoM7dFc3tnToIWlTIC0W0L7M16keAATllQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 255BE1F000D9;
	Mon, 21 Dec 2026 06:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835893;
	bh=E7LjZvAFq+aCMnGOuLzEOnThYP5faF5wrAVgTMEem1c=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Vt836clXa2Ncr5Ov5mpOoHHhtBGHIEZp7jjPKiTAnmz8jWhY+Kxo0j4XyZlj3AUnf
	 jFkGv+UZjNMv8wFcxMt7gwBwFY0v+nMlIYV9HRZ1ahQOCR521ciTnYBva6Fhd1xsnF
	 Law9ncfwmpujpQLy4aG5eQomRJtJR78171k5QdW+0FQtn0sxbKAJeXMfNvnuKWxHHF
	 gAJ2r0+vVrathgA9oNBW4lh4i+mfRikjzCR4/hTEDKcY2pSZhBRwVLsYUZ6ODrLeOm
	 RmvLKkKjue4Zcho70xotBa4qSoNTXLb/EbC2pj0IDs10OyRqmZUyGTxX2rxeHXFh1O
	 bwFdtg73jSWHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7BFF555F5D;
	Mon, 21 Dec 2026 06:51:32 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH v4 0/2] xfs: skip redundant fsync cache flushes
Date: Mon, 21 Dec 2026 15:51:31 +0900
Message-Id: <20261221-xfs-fsync-flush-seq-v4-0-15a31f3d54ba@samsung.com>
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
X-B4-Tracking: v=1; b=H4sIAHPMKGsC/33PwQ6CMAyA4VcxO1uzFYfiyfcwHmBrZYmCUiEaw
 rs7OGEkHv8m/Zr2SqgJJOqw6lVDXZBQVzG265VyZV5dCIKPrVBjaoy28GIBlnflgK+tlCD0gH2
 SEzrmFNGquHlviMNrUk/n2GWQZ928pyOdGaf/vc6ABsyywrMl3LvkKPlN2uqycfVNjWKHM8WYZ
 QWjUlintUPrcZf+KslMwXRZScDEBzVb73cZ5/StDMPwAYsdQDxEAQAA
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Brian Foster <bfoster@redhat.com>, 
 Amir Goldstein <amir73il@gmail.com>, 
 Pankaj Raghav <pankaj.raghav@linux.dev>, linux-kernel@vger.kernel.org, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797835891; l=1674;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=zf6FYb1JZ7MtCp1x/BoaLzpHH8qCPcS6gY/sokWlvlU=;
 b=4y+BEUm9aQ0F1WcxRwT+szYprE/AwQ7MtuKyDP5tsBcOsQqrRQ4azpCdWkWjTcW7+hjf2hrCf
 7j75l/FTzBRDYWm4qSBQHEw8LohfDC6vUShaassEL+YL1s2XLG7if7S
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

Patch 2 skips the fsync cache flush when a flush submitted after the
data writes has already completed. It needs patch 1, because the inodegc
throttle does not hold its waiters. On an 811 GiB file system, dbench
with 1024 clients drops from 5575 to 2984 MB/s with patch 2 alone, and
unlink() stalls for 27 s. With both patches it reaches 8947 MB/s.

On the setup from my last mail (80 GiB, 32 AGs, 1 GiB log, 32 vCPUs),
1024 clients go from 5708 to 19032 MB/s.

fstests -g quick with XFS_DEBUG, KASAN and lockdep shows no new failures
with the series.

Changes in v4:
- Add patch 1 for the inodegc throttle
- Number a flush only when the device has a volatile write cache
  (bdev_write_cache()), as Christoph suggested
- Reword the comment in xfs_file_fsync()
- Lead with dbench on an 811 GiB file system, and keep the 64 MiB log
  results below --- of patch 2 as the worst case
- Rebase onto the current for-next

---
Daejun Park (2):
      xfs: don't requeue inodegc work that is about to run
      xfs: skip the fsync flush when a later flush has completed

 fs/xfs/xfs_buf.c      | 40 ++++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_buf.h      | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_file.c     | 14 +++++++++++---
 fs/xfs/xfs_icache.c   | 45 +++++++++++++++++++++++++++++++++++++--------
 fs/xfs/xfs_log.c      | 29 ++++++++++++++++++++++-------
 fs/xfs/xfs_log_priv.h |  1 +
 6 files changed, 159 insertions(+), 18 deletions(-)
---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261105-xfs-fsync-flush-seq-83ae2cff6225

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


