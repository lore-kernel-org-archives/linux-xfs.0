Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319253;
	b=KTIxLenAsVFmt97NSLEfoNhTb5ymBlthvALkGq5dxJC6rlU2pmQUNOLyotNGMRxtSJZD
	 EC6NUoQ6WDPGFX35oN+om9d0c/ZqIERc+gJGJi+piWGdMUtq7e2NtpibfkIeeb9eztnEF
	 TybLTwAaN92agRbqgcSbDNdPbkxBX/VPqZMmyWvPRc2aFfTR0Ku5Vret2XMgWbpdJlGnt
	 vGwEiqcpFZ85qaa61YbsbLjsatbHAjZxifqu2da+eM+ULWoL1Hkpxdh+D4ipixXrQ9uTz
	 7Ijim2MmN3bYc78MHnYWDDncoEjq/J4R9PCX7pLSyUtyZiKD9YlihvX0GI20AzQ8EEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319253;
	h=DMARC-Filter:Received:Received:Received:X-MD-Sfrom:X-MD-SrcIP:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=Iszpm+E0TWUaxTc2XZ1QUFBeod7gXoS+/4W+55uJajU=;
	b=S0YD7sB0dQhEEfl14XU3I3GFjp+JDdpLofxTr8JixabUJx0QNAI2QDBK+BrrswHhmlmM
	 mAeHhaYNhMVYvqMrnqclkTlcVmrhV3Vv+TzFXWW3d1zgVRiu0+/Q88otLn37SdPR3Pose
	 UjAO5MPMGzfVX0cZ4mvToqKOfevfefGAX5SHHj3BMMCbEgDq6qg3eCtYOkQTTHOFkRxRr
	 8/UeyMYvUELQ/vU2fGduXk75S7UDn1ZWTQRDeuHv/V252XwizAtNXkVnLMd8Du2TXiT6G
	 mrInIZ6UrQUBxo2h6kdNJ/9nGMQlPKWg6UT/fluvPQ/zuDE1GvkRZhqAMrJXRTHJfpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=k77Jlki6;
	arc=none smtp.remote-ip=111.202.70.124
Received: from mx9.didiglobal.com (mx9.didiglobal.com [111.202.70.124])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 3181C606A31D
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 07:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3181C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=k77Jlki6
Received: from mail.didiglobal.com (unknown [10.79.65.20])
	by mx9.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id 09D4C18774086E;
	Tue, 15 Dec 2026 15:20:35 +0800 (CST)
Received: from BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) by
 BJ02-ACTMBX-02.didichuxing.com (10.79.65.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Tue, 15 Dec 2026 15:20:34 +0800
Received: from localhost.localdomain (10.79.65.101) by
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Tue, 15 Dec 2026 15:20:33 +0800
X-MD-Sfrom: daikunhai@didiglobal.com
X-MD-SrcIP: 10.79.65.20
From: Kunhai Dai <daikunhai@didiglobal.com>
To: Brian Foster <bfoster@redhat.com>
CC: Carlos Maiolino <cem@kernel.org>, <linux-xfs@vger.kernel.org>, "Dave
 Chinner" <dchinner@redhat.com>
Subject: Re: [PATCH] xfs: make synchronous blockgc walks killable
Date: Tue, 15 Dec 2026 15:20:21 +0800
Message-ID: <20261215072021.24065-1-daikunhai@didiglobal.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <ax_nOjjlD6A5L52O@bfoster>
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
	s=2026; t=1797319236;
	bh=Iszpm+E0TWUaxTc2XZ1QUFBeod7gXoS+/4W+55uJajU=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=k77Jlki6TVfFNsSPL5lOtsfTJMd+xf0NjZIb3p41ND7wvZm2FgTv6q0ShoOlwyYAI
	 FjrociSTXXv5xeFGyx6yleiprjWepmFSk8LuwyVMgCNDoYF8zz/mnfbmpcOsvUHnmv
	 YfCXgKNtsCCtVL3puFopHS8PLfFlfks4atUrCqy4=

On Mon, Dec 14, 2026 at 07:55:22AM -0500, Brian Foster wrote:
> This all seems reasonable to me, but is it worth preserving the existing
> mode just for remount? It looks like remount can return error just as
> well. I assume if that occurs there is either a problem or the user
> specifically tried to kill the task for some reason (i.e. spinning,
> etc.). Hm?

I agree it makes sense to let the user abort a stuck remount. I kept
the walk unkillable there because xfs_remount_ro() currently calls
xfs_force_shutdown(mp, SHUTDOWN_CORRUPT_INCORE) on any error from
xfs_blockgc_free_space(). If we just made the walk killable, a SIGKILL
could shut down the filesystem.

By that point we've already called xfs_blockgc_stop(mp). To abort the
remount on -EINTR and leave the filesystem writable, we'd need to
restart background blockgc before returning the error.

Would you prefer that I handle -EINTR in xfs_remount_ro() in v2 so we
can make all synchronous blockgc walks killable and drop the new flag?

Thanks,
Kunhai
