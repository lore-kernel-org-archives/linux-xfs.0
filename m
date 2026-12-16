Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406532;
	b=v2s3GeEAqg2y1SHHmFEnzu0Akr0takDOCygZrSGkOu8i+7C18T+NCX5NCaJB7ZVzXdcc
	 lTAACMbTnbBmeeS6s5Z3PTHcUXjGDVAPFJMIaRBlu6tmSgIudzhQOUKdEPIvjsbBQM+as
	 pyehkWC7WxLnynflFmtNmFpNRyr8t2McQMCo4fZZTyUVU81i+uUnXBYU4Gbevq/8saK6b
	 aUGVBMQRXLAJC0/JieacDm9U2u75k2qI94kawfBGc9Oshu3EKDQzBUgrKYYwk17K6/ZUH
	 R02yPXRjIK00GPX7Rfx+HphjJPstL2q6S2RPD6Pa+2346nJsRoHtxclzjxAVyaMT/dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406532;
	h=DMARC-Filter:Received:Received:Received:X-MD-Sfrom:X-MD-SrcIP:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=VwdLdCNFga5LYbwJ1oRTVmpstftgyxEMr0Y5OEDjb0k=;
	b=shhzhD0nGwlm62tL95xA0WE/hTWBB31dN9ZC5SZ9LaP2PAHMLusTsgI8RDSqSOQ2zds+
	 WDV7QQB/NWFpGSyqQvVhia18c7odq8T6SCH/ik0yAXMdan7RpiLdnM3vWxT6cliGS9nDb
	 /L+MfHcW9AEG5tZsCEqW10NMGvMwrZkco/mmfFjx1icXN4+ZBbO6xCnlzZ1Ay4khdo4qA
	 GgWlwaY5skSJidEqU33KICoS6Vig6Oj39GWaygy22Dmo7/kR4st4WRLj2fta3dq4Z0JH1
	 0FDW9tQ6CUtwazPv/LB1MWAeffAVnqCLQxCRupWRKMmBdMCFBQKWbpo+a8xqPpwPv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=LxbfE0xw;
	arc=none smtp.remote-ip=111.202.70.124
Received: from mx9.didiglobal.com (mx9.didiglobal.com [111.202.70.124])
	by smtp.subspace.kernel.org (Postfix) with SMTP id CB6FB606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 07:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB6FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=LxbfE0xw
Received: from mail.didiglobal.com (unknown [10.79.65.20])
	by mx9.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id 1336D18912986F;
	Wed, 16 Dec 2026 15:35:15 +0800 (CST)
Received: from BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) by
 BJ02-ACTMBX-02.didichuxing.com (10.79.65.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Wed, 16 Dec 2026 15:35:14 +0800
Received: from localhost.localdomain (10.79.65.101) by
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Wed, 16 Dec 2026 15:35:14 +0800
X-MD-Sfrom: daikunhai@didiglobal.com
X-MD-SrcIP: 10.79.65.20
From: Kunhai Dai <daikunhai@didiglobal.com>
To: Brian Foster <bfoster@redhat.com>
CC: Carlos Maiolino <cem@kernel.org>, <linux-xfs@vger.kernel.org>, "Dave
 Chinner" <dchinner@redhat.com>
Subject: Re: [PATCH] xfs: make synchronous blockgc walks killable
Date: Wed, 16 Dec 2026 15:35:01 +0800
Message-ID: <20261216073501.20881-1-daikunhai@didiglobal.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <ayEwGDlBxQSheUR3@bfoster>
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
Content-Type: text/plain
X-ClientProxiedBy: BJ03-PUBMBX-01.didichuxing.com (10.79.71.11) To
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=didiglobal.com;
	s=2026; t=1797406517;
	bh=VwdLdCNFga5LYbwJ1oRTVmpstftgyxEMr0Y5OEDjb0k=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=LxbfE0xwUH83T1zZvGsC9zg1h2gO00ccqcnguHZ4eW02s3yLGG8R4WPk6J6Lj+ma3
	 7FQLvkL7DhTArPBg/ScrrgEw++JSIpe+izCMEiyrLNOQgnZuZqBGt78jLZK9igsaqk
	 DO/1jUBKpAFduAZ1imiixLLXTPDRaqyCO9YWVfz8=

On Tue, Dec 15, 2026 at 07:18:32AM -0500, Brian Foster wrote:
> Unless there's a good reason for that, I'd suggest we remove it entirely
> and allow the remount to fail more gracefully.

I traced this back to 10ddf64e420f ("xfs: remove leftover CoW
reservations when remounting ro"). We need to finish the cleanup
before going read-only. I agree we can just restart blockgc and
return the error if an ordinary remount fails and the filesystem
is still live.

One case gives me pause. On an emergency remount (SysRq-u), the VFS
passes SB_FORCE. If ->reconfigure() fails, reconfigure_super() warns
but sets SB_RDONLY anyway. At the point where blockgc fails, we
haven't called xfs_set_readonly() yet. Restarting blockgc here would
leave XFS running background cleanup on a filesystem the VFS now
considers read-only.

This can happen on a scan error independently of the signal handling.
For v2 I'd keep the shutdown only for SB_FORCE, make all synchronous
blockgc walks killable and drop the new flag.

Does that sound reasonable to you?

Thanks,
Kunhai
