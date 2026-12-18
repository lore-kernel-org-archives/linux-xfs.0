Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589442;
	b=fezRYoGLf6qn50EyOqLfefQI0h10pzlZzAw5pYVFmTks2BjHkLqSczvfmNP1C5EIVr6a
	 PJjZpHe2tltI2kp6hQAbK9QjW/3Xqoxxud+kkzLjpgcBJsiLpbHuIvzp/7CNX726oCxBp
	 lfMYLh7oyRHuw1OkObzdXbXFzSPNjNZf/NCoSr7JjZxKjE0aR8ZYVYUnRiFu1fKwi8xCA
	 TfGfDUsdhFHDHNzXX5uk5XR3T8DPy87EsoRSy9NtHuffnjIEpAlsQH4GkFakgVCMI19PW
	 VIjZXFICtMSJt9p3q3ZaHl4hg9mLjhbTxmi9aC47A1d4jNfmKzsd3IfK8mVFCQBgr0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=afhFuJJObyg6OlhgJHlSjlbI9pLBVruWymzJJwdOdqU=;
	b=OGnFEmEdWyE47AwDaX3b7aFu9EtcfYP5cYc6j7qqREemLvoSAadhmREeQhh25v6GkOv3
	 RGKcDIYZR+CX/CPRhXNi2M36qD6KYCjtmBV1Ef34pMFNUtFK8uYpKGjwyaIRULkLIglvf
	 PbbaZYKXA2FOadFwsJYcTgYJvW8fzPzbEvlRE+NoQ2a/iGzz9354eBHTu2gQUlWJVf+qt
	 y36uo6MfvlzH8fzkiyc+OmgqIC7Fte8GuvwYYBK9C4ai1zX08Y4+7B7vIWzGuWGTB8Ocw
	 9cNkV70wYk/o2cXl3K0g2doC3NwhM2NZYFmDc4J36rzoihdnvoydu+vneqqn2JVuCWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kp4d9jtS;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9069606A33E
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 10:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9069606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kp4d9jtS
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04bea9a93so14249245ad.3
        for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 02:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589440; x=1798194240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afhFuJJObyg6OlhgJHlSjlbI9pLBVruWymzJJwdOdqU=;
        b=kp4d9jtS9CpBPHgjwCoVKbwpFMuSoOgQ7DLfM6T4D7kHnnQFm5R0KKCdpphzmWji0H
         BQSjpjP7hOCIRp3hL1tcm3h/SM2A6pAwIUPpS4oAx3tlIxa7sKRG0Ek83H9ZajFuVv+O
         KvloVkKUwfg6c+Eq89oK2H6R3XEeJcNszBb9n8BDQwcF17Fik4KRPIT3zMYopFz2Fnxi
         14tn6QVeWph+YQp/oUDEifQvwW3cYbN4OcL8iV5nWXDlzVU9jbwOr9vvKlsiODQEsxsz
         RwT2505EuGp/r7N2IXX77JZQE+vQxMayuTHtrxSVPVwzldGUQlEYxzEJjfx27bOlDwgc
         K+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589440; x=1798194240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afhFuJJObyg6OlhgJHlSjlbI9pLBVruWymzJJwdOdqU=;
        b=ABIqGehOtvU58LllnyHxGCeF2SO3cAh6MzQV/iP5UDa6SlwoKzJiEs3D7x4mOePXrf
         dHtv4M/xDI1yzy/iza5dCMY1FvZ+n2iYbg4Cn6DQAgz/ArgPnfbdk9MCqYgwFZFFyeSJ
         Rcu9bpHT09SIRpGSKDUk2ivuvHp5P8Vd7HzLpXwCrgOP2SJ9ERu8K7Q6tkHnNSgN6C5n
         bu/FdkXmbJTzTleGSRCFKN90WpZAkLfazu2rAB03l2gGAWYEszxILMom2HS6SUmK3xDD
         wc3lSR9nocDiS33sx+APg7anNwKVRtnkmqllFdrStfNwlQq5V6F0AgnEsF9V+Krxx0lB
         ewHQ==
X-Forwarded-Encrypted: i=1; AL+hErEGXo4Obk0hgot9K8A6z7VwguezdCkKu64aLLlqnGtnfrM7eCBjOPGL5yELQ3QXVp/BwU0J7qJ7hMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTEIqi9TVS7kHm1q97JfjubCx98Ne+GHbT9GpeQ9kV5x4+QI/v
	FzjJso+UG6maF9v8M8KstoD8h6tGOcArxZ0MfiXgtGkXJP75BXnqBnFyCR16bBCxGXE=
X-Gm-Gg: AZFdTZeM5rZq+FHPqkdG3FuFPVenwGrF1MzxdsQq3wjX+9FSLVedgkmasuiuQ6YhyG/
	i+P4ciKWxdDbq/62C8rYZ1rN9IsQ2Zu93x6Bm9I2InNFMjws/1NZPFd/eROWrnP+yB2dBS/DFz6
	J0+VfpNd9dh0V73yvjG+//ZZrdPbzGAwvZvfK1MrQrCTybnS4TBfa+cRURnW09R/+IUQ2VotulJ
	ITGq00nKcQBe1AVZnL+auwjnMwS18ktH1OLzDwkzbNsoHR+0XIAFgnvO+ecltklmKyMVBGfCsBD
	M2o9sIBS/6n5a20cTxYXA5QcS9K34qK21SWua3+O+dPFfGdA131I3YeGb2Pmj29vV1tPDN7S1w2
	V7rezJYA0raJNVhzfgFqfh+91iX2RUdgdVRSXZ3AWnGPpRGVxPIBQTpkzEPoAy54Z3TwSRGL+xJ
	QntYO/zxGAOMN/ZZbPO1SqROZTKk6i1Wc3P8Vk4atP5Sp40aU5Ma6UymBtxThF4iG+hB5hxOfvM
	tME/Pq6oVX+4vb6BePFQmKFarDxcYSCKEiyk3TwKzb/SVt/zea9fdceEW5bgGT/iuZ9fy7NiDgl
	Gtngmmo9QiYLyUz9Utsw2/7M5MI5fyIrXiG0FLRxcj05mP7rCipsGwDy
X-Received: by 2002:a17:902:dacb:b0:2f3:fe85:1a2 with SMTP id d9443c01a7336-2f548c7792emr46201435ad.23.1797589439959;
        Fri, 18 Dec 2026 02:23:59 -0800 (PST)
Received: from localhost ([116.132.239.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba0d91sm96085765ad.53.2026.12.18.02.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:59 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 0/3] ext4: clear dirty folios during writeback on shutdown
Date: Fri, 18 Dec 2026 18:23:50 +0800
Message-Id: <20261218102353.2641547-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Following the recent discussion with Jan and Yi, this series clears
pre-existing dirty folios during writeback when the filesystem is in
EXT4_FLAGS_SHUTDOWN state, while keeping EXT4_FLAGS_EMERGENCY_RO
behavior unchanged so users can still read and back up dirty pagecache.

Patch 1 fixes a 32-bit signed/unsigned comparison bug in
iomap_writeback_range() where a negative error from ->writeback_range()
(such as -EIO on shutdown) spuriously triggers WARN_ON_ONCE() and
bypasses the ret < 0 return path.

Patch 2 discards dirty folios on forced shutdown in the legacy
buffer_head path (ext4_writepages()) so they become reclaimable.

Patch 3 handles the buffered_iomap path (ext4_iomap_writepages()) by
allowing shutdown writeback with dirty folios to run iomap_writepages(),
matching XFS's behavior.

Tested in KVM across default (delalloc and mapped overwrite),
buffered_iomap, data=journal, and errors=remount-ro mounts (verifying
that dirty folios are cleared and reclaimed on shutdown without memcg
OOM, while remaining pinned and readable under EXT4_FLAGS_EMERGENCY_RO).

Julian Sun (3):
  iomap: check ret < 0 before comparing with rlen in
    iomap_writeback_range()
  ext4: clear dirty folios in ext4_writepages() on shutdown
  ext4: clear dirty folios in ext4_iomap_writepages() on shutdown

 fs/ext4/inode.c        | 94 +++++++++++++++++++++++++++++++++++++++---
 fs/iomap/buffered-io.c |  4 +-
 2 files changed, 91 insertions(+), 7 deletions(-)

-- 
2.39.5

