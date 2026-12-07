Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606530;
	b=IZ0lzfvkqMM/LEhKthkXRUoo8mjsUHYZ1uUHRosxMNoGScy6Dth3xCRMvwlWcQmJ+Bi/
	 iCqoZUQLEMln4fZk08xFI34yWmu2CNWJ+qd1SxdmfhRhM66bzI84lMf2859170vTmupPf
	 VYlV1A8+pyrORlEpIvZNT3vtyn7zhMTQPTlNCMo0DOOHQQuT4u+lsLD4fiFMlhcj8Gfqi
	 9uaw16Efx5yYAQCXVDOkf425U4z0FMO/pBt5iacsREkp8Gat1Brzf3i90CHpAGESB4LkE
	 jfyAaBvVesqfQI/H3XumqIoi7/dmNDl2VfocDyp2lwRkbWD1oFjMPCzgfO5KUSLqlDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+XMcLGniIokhS5GTgsast5LMUrzdDNXsgBzExzYACY0=;
	b=kP4Q6+jRzBuNj+ZXxPSlDTwQ0fByu02kM3h4aV+mZAEHYqkIjQuFOFAm7vgRFXHMqfV3
	 oJMJCS2kb+L6OnCKoXpXIg9t0PPHTh8Yu1wtuXxQW8drL5X9JR5Edkc5gWMg1hwZ5lioq
	 +hiJwlaFvDR05IwjDgLrgD+0sbuu4MSZdt9roeIaN4vZ1/Grft6JXPc5XbtLCJIuvilAI
	 4LfZQRFLQ8Kantnw1wwj8ni8eBWtpm7A4FfB3fjB09AqO79/9JBSS41rAB852Y4lRZpRm
	 b164vqWfgRfmn79KyGd6vYJMJuyuFnW5GM6Dv4ZNvG45envjX4TdIVgeLAv/kOPFUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpA28bSl;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA92606A321
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 01:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA92606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpA28bSl
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1223256a91.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 17:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796606529; x=1797211329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XMcLGniIokhS5GTgsast5LMUrzdDNXsgBzExzYACY0=;
        b=dpA28bSlMlFpih3csvuENVRBhfUfVVP4t0bUKkb8UvbWbN0xhparHo7BmvN2Xr6QsI
         GZ1Es/VL4nSSEsy+vvxCRC6qQhvKaw2JOizVMRpqCDPxgemtpFTFXv5lKHqSDnCa/Yv+
         /pfWIPMAJ2atj+Fek3vk9Hxg1rJNbex3xk9bFh7zmR81sZVaiJUuYnYr9+lhNNJ4XbaD
         gA8ki7OfsGTJJyUGH/4Kt5MFzNqyW9fOrK4WgZcG4xA+r/oaKUs3DEMgt8Py4RbYl04O
         9os8Eed4tf1ENkoVZn+yJQyVHs6R3ibFpUGLZq9nYGoZKfQlH5oEQxBz+1h1Tb7LbK9S
         T6iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606529; x=1797211329;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+XMcLGniIokhS5GTgsast5LMUrzdDNXsgBzExzYACY0=;
        b=DShRXDUijLiUq0rPY28mA/ZpnY9qc7iP4ARa6mnEJZtaXeqzQRnQe6QdqkyGkQnx3f
         1PCXIeX65QOcfn9Jaanl01Ay7E/L/jfWKFA5qmeiea8+L95+Dfbi5IvmT5BDdtRniMO5
         +HCWKVWo9lEaFiLTrYtK3S/OsaVmNP1I3ioETlTqy417cfOM6Lf3l/2TE4nwWsIgEBwG
         vvMJTNLZg/nIWu8U91geAyMenJALS57aIz+LIZs7mHuooaDp1ESiX/IsuhLXHpBzPuB4
         6o1Puh7BNLOD272milrMLd8tp6vw7npc3yn1pCpIZcDKbTtlSRWkeGegCaYi3GO4TKPM
         1mPQ==
X-Forwarded-Encrypted: i=1; AL+hErE3r2xntWg45RirNQ95U1DGnSotg/a+Dg9fMENvgd+xJNTSsHLHYDA6E/zoj8w+iTnY8LIMlJt+3i8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCxu8Kk03ENyCRCYeuA0spVlakHuU4+Da6re6qRZBWtH2p04lO
	1aM9cuTocOJraysUdlLpjm1xY5e9EmdhSo/vrFfGR9Hz/JbxZyw3uNhe
X-Gm-Gg: AZFdTZdXtuiIpDFYqcRwKsqd3ah9Z/4qrxZWSYsJlDkvur79ncjedsmk/uiExGykHs9
	2dB1a4Cb5MWCau2lqM1mEvCoUft9EH9jq+AKKje+2kV0CEJquaY3OekLDclvyAhpwIffOTfhLGl
	2FtyMmYcxGWZ3D2JUq6e8KS4irwmHfkaQtXtmqYxhm0RHVK2cuORAXdYOaTaumMz1J4VpM925jP
	8+qWxvaHgAyrqcpJKQ7BZrkfBIFFKGfg7xCh+sqPfJhhfbuAPSiv0bUuZTMwKaTjGlNjagtCpgS
	xfqZcwY+f5oQ0xCjqmf3Jwz6MnczUD4wpkfaRo4vY2bHii6xUbMJYDrUuOHeRccH8W8Xg9vtMzC
	MSSG9iobNgK8s6oTD5+1Sowl0riXOX4YPeCxkc+J7EFDDZ3Jlst91TwxiMRLkKsj4s6FC8z3Z1X
	ZUVP8JqoEqT3Gx7sY0+nlhsK5QK4n52EJzM9pTv86hvlxkjeGhhItS1bQ3+DG5Pg2pbf6HZMhA3
	4sw9GgcM5bbWufJjjhcDKyE2PyNLBR/c5mGEqnIokidEPtRxLtCO0+VkEi7qR8CuT9r61IYstia
	skxngCqlEGLZ4Z6pmY31BJxFNPkzU7prhV0QCDa121j0iZmQbLbDdgKc8LXEgTMN
X-Received: by 2002:a17:90b:2804:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b5e063d909mr8551158a91.52.1796606528975;
        Sun, 06 Dec 2026 17:22:08 -0800 (PST)
Received: from DaejunLaptop.localdomain ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc16c86sm14345285a91.4.2026.12.06.17.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:22:08 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>,
 "Darrick J. Wong" <djwong@kernel.org>, Amir Goldstein <amir73il@gmail.com>,
 Brian Foster <bfoster@redhat.com>, Pankaj Raghav <pankaj.raghav@linux.dev>,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] xfs: skip the fsync flush when a later flush has completed
In-Reply-To: <20261204084516.GA19163@lst.de>
References: <20261126-xfs-fsync-flush-seq-v3-1-830f5dd79fae@samsung.com>
 <20261130125841.GB27971@lst.de> <20261204072352.4356-1-pdaejun@gmail.com>
 <20261204084516.GA19163@lst.de>
Date: Mon, 07 Dec 2026 10:22:03 +0900
Message-ID: <179660652311.4447.4478686023544145945@gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

On Fri, Dec 04, 2026 at 09:45:16AM +0100, Christoph Hellwig wrote:
> Are these tests on really small file systems, or using a VM with very
> few CPUs?  Because I haven't really seen 64MiB log in real life for a
> long time.  Including these numbers as a worst case might be ok, but
> I don't think they are realistic in practice.

Mostly the small file system. It is an 80 GiB partition, and mkfs.xfs
gives that a 64 MiB log. The VM has 8 vCPUs, but even with 32 the log
would only be 98 MiB. So yes, I agree the 64 MiB numbers are more of a
worst case than what people actually run.

To get closer to a real setup, I reran dbench on the same partition
with what mkfs.xfs 7.1.1 picks for a 2 TiB SSD on a 32-CPU box (32 AGs,
1 GiB log), in a VM with 32 vCPUs. There v4 (v3 plus the write cache
gate) is 2-4x faster than base from 128 to 1024 clients, and its median
max latency stays at 1.3 s or below.

I'll lead with those numbers in v4 and keep the 64 MiB ones as the
worst case.

Best regards,
Daejun
