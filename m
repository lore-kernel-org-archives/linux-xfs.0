Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087999;
	b=qLBoqAKSP3RFLo+Bot5GwhREls7ZP6xdyn92rrXmHMLGJn220yhWvuoZlKfvpP3IEeKd
	 VS8R8sMYMUUxk/iUrHi6rOFG6Lx5wgZyZHmzU/VNsi+B60xcuAiknHQ5a3E9DsfIGw9va
	 WAOpD6BkrXjNMZidWBd/Xpbj7CFu3yRFaj+JfyWVWDMWiiESffiWei22O3CXVtD1wzMgn
	 2NCJv5l0m1OknFEiCikxpmZWAVnreJVnL+AF8lKOeZkaIvJoUNDZlifh/r5QH72RFOItD
	 42mApHsrCQfCz5HaZbMNxRcw3qO3bxOYlfxW3hdbP9sXZakMgeFJDw+FL57iYOgn5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087999;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=31QwC807BYDfq6SExVgDFMvc4Ml7SHzW9QWzcKTH+1E=;
	b=vq0leAne8yuPFc4Zbzyy0ltLIXYO/7CEZfCleipNd/1Nf6OqXjwBlJBoGJkLSgp12qfV
	 woG0RMx9vmMDtYm6QjuW5LJLEJwj3y91fEkJbz3FZbGm3ikNC6sFa/T1N3zmla0Eo+e+q
	 4h6PFaMPukpO/DpxwDQstBCM/QP1ME1xjqW1s1gSdACXRHa3bB6uhYATjhPfECcewOsRT
	 39mKARTfgc1BrdKFU4YyJNZbSU81gbSMkfYFH7LLrJLjNIb0fbsX0dAfJdQEKtUUWgFZL
	 dFSI2yyoPLkMMMfYUmmMigw0Th/Uds9P+aXmb81Cm96PA05uk7U8A417a0OzD8ryvEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMlLssmp;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E468606A31F;
	Thu, 24 Dec 2026 04:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E468606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMlLssmp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798088000; x=1829624000;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=31QwC807BYDfq6SExVgDFMvc4Ml7SHzW9QWzcKTH+1E=;
  b=jMlLssmpwxWjpEzfdaCAVvsTOHBtmUtJEdIbiUwMhPVjK8zuiAVNeaXq
   eFIhPRmoDEXv3miRdxppK3Luw/jyqNjqtIoe8ib+lBmKqwy+2x+CsAO0E
   E66j9A7NFt7sjOlI8fVaqvT9p9ICW5Y2wKDSN3SFIwbD+HoU4zEm3cRAv
   jP7RUi/YoYOP7H3Ae0c8HWq4tRjA3qjSqVwlnD+cgex6ljCsUeVJCuKSi
   WqvpACHeYOhdRQ+a1GnNNNUeQIDt/STqpHwnV79XfEHKSDKwOcv24k9g+
   Zwls7iqXSnGOoZqAlPh+LrWhpgqOqa4Br0ndzv1nLAV9D4iVBG0L09vUg
   w==;
X-CSE-ConnectionGUID: G1Sw2R+GT7GgDXnN5eWMLg==
X-CSE-MsgGUID: kw1CGOlLSMeTktlMw6X1vg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7174175"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7174175"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:53:00 -0800
X-CSE-ConnectionGUID: TBKl5lOaSO+a67AKdvePGQ==
X-CSE-MsgGUID: ldi9NNSYRJeZ+k4/lnzopA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="20136947"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 23 Dec 2026 20:52:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgaot-000000001hX-1dcF;
	Thu, 24 Dec 2026 04:52:51 +0000
Date: Thu, 24 Dec 2026 05:52:50 +0100
From: kernel test robot <lkp@intel.com>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Message-ID: <20261224054920.lXOGDTsx-lkp@intel.com>
References: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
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
In-Reply-To: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>

Hi Ruofan,

kernel test robot noticed the following build errors:

[auto build test ERROR on xfs-linux/for-next]
[also build test ERROR on linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ruofan-Zhu/xfs-dispatch-zoned-write-completions-from-the-ioend/20261224-010207
base:   https://git.kernel.org/pub/scm/fs/xfs/xfs-linux.git for-next
patch link:    https://lore.kernel.org/r/20261223170207.76274-1-zhuruofan.zrf%40alibaba-inc.com
patch subject: [PATCH] xfs: dispatch zoned write completions from the ioend
config: sparc-randconfig-2001-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224054920.lXOGDTsx-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224054920.lXOGDTsx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224054920.lXOGDTsx-lkp@intel.com/

All errors (new ones prefixed by >>):

   sparc64-linux-ld: fs/xfs/xfs_ioend.o: in function `xfs_end_ioend_write_zoned':
>> fs/xfs/xfs_ioend.c:175:(.text+0x598): undefined reference to `xfs_zoned_end_io'
>> sparc64-linux-ld: fs/xfs/xfs_ioend.c:192:(.text+0x604): undefined reference to `xfs_open_zone_put'
   sparc64-linux-ld: fs/xfs/xfs_ioend.c:195:(.text+0x61c): undefined reference to `xfs_open_zone_put'


vim +175 fs/xfs/xfs_ioend.c

6b855256eb9e652 Christoph Hellwig 2026-08-11  148  
6b855256eb9e652 Christoph Hellwig 2026-08-11  149  static void
0c94f5499d694a9 Christoph Hellwig 2026-09-24  150  xfs_end_ioend_write_zoned(
6b855256eb9e652 Christoph Hellwig 2026-08-11  151  	struct iomap_ioend	*ioend)
6b855256eb9e652 Christoph Hellwig 2026-08-11  152  {
0c94f5499d694a9 Christoph Hellwig 2026-09-24  153  	struct xfs_inode	*ip = XFS_I(ioend->io_inode);
0c94f5499d694a9 Christoph Hellwig 2026-09-24  154  	struct xfs_open_zone	*oz = ioend->io_private;
6b855256eb9e652 Christoph Hellwig 2026-08-11  155  	struct iomap_ioend	*tmp;
0c94f5499d694a9 Christoph Hellwig 2026-09-24  156  	int			error = -EIO;
0c94f5499d694a9 Christoph Hellwig 2026-09-24  157  
0c94f5499d694a9 Christoph Hellwig 2026-09-24  158  	ASSERT(!(ioend->io_flags & IOMAP_IOEND_SHARED));
0c94f5499d694a9 Christoph Hellwig 2026-09-24  159  
0c94f5499d694a9 Christoph Hellwig 2026-09-24  160  	if (xfs_is_shutdown(ip->i_mount))
0c94f5499d694a9 Christoph Hellwig 2026-09-24  161  		goto done;
0c94f5499d694a9 Christoph Hellwig 2026-09-24  162  
0c94f5499d694a9 Christoph Hellwig 2026-09-24  163  	/*
0c94f5499d694a9 Christoph Hellwig 2026-09-24  164  	 * Zoned writes update the in-core open zone accounting before I/O
0c94f5499d694a9 Christoph Hellwig 2026-09-24  165  	 * submission.  A failed write leaves that state inconsistent, so shut
0c94f5499d694a9 Christoph Hellwig 2026-09-24  166  	 * down the filesystem instead of letting later writers wait forever for
0c94f5499d694a9 Christoph Hellwig 2026-09-24  167  	 * open zone space to become available.
0c94f5499d694a9 Christoph Hellwig 2026-09-24  168  	 */
0c94f5499d694a9 Christoph Hellwig 2026-09-24  169  	error = blk_status_to_errno(ioend->io_bio.bi_status);
0c94f5499d694a9 Christoph Hellwig 2026-09-24  170  	if (unlikely(error)) {
0c94f5499d694a9 Christoph Hellwig 2026-09-24  171  		xfs_force_shutdown(ip->i_mount, SHUTDOWN_META_IO_ERROR);
0c94f5499d694a9 Christoph Hellwig 2026-09-24  172  		goto done;
0c94f5499d694a9 Christoph Hellwig 2026-09-24  173  	}
0c94f5499d694a9 Christoph Hellwig 2026-09-24  174  
0c94f5499d694a9 Christoph Hellwig 2026-09-24 @175  	error = xfs_zoned_end_io(ip, ioend->io_offset, ioend->io_size,
0c94f5499d694a9 Christoph Hellwig 2026-09-24  176  			ioend->io_sector, oz, NULLFSBLOCK);
0c94f5499d694a9 Christoph Hellwig 2026-09-24  177  	if (error)
0c94f5499d694a9 Christoph Hellwig 2026-09-24  178  		goto done;
6b855256eb9e652 Christoph Hellwig 2026-08-11  179  
0c94f5499d694a9 Christoph Hellwig 2026-09-24  180  	if (!(ioend->io_flags & IOMAP_IOEND_DIRECT) &&
0c94f5499d694a9 Christoph Hellwig 2026-09-24  181  	    xfs_ioend_is_append(ioend))
0c94f5499d694a9 Christoph Hellwig 2026-09-24  182  		error = xfs_setfilesize(ip, ioend->io_offset, ioend->io_size);
0c94f5499d694a9 Christoph Hellwig 2026-09-24  183  done:
6b855256eb9e652 Christoph Hellwig 2026-08-11  184  	/*
90388d46b08ac8d Christoph Hellwig 2026-10-13  185  	 * Put the open zone references for all ioends merged into this one in
90388d46b08ac8d Christoph Hellwig 2026-10-13  186  	 * addition to the main one they were merged into.  If the submission
90388d46b08ac8d Christoph Hellwig 2026-10-13  187  	 * failed before xfs_zone_alloc_and_submit got called, there is no open
90388d46b08ac8d Christoph Hellwig 2026-10-13  188  	 * zone and at least in theory that could also happen for merged ioends.
6b855256eb9e652 Christoph Hellwig 2026-08-11  189  	 */
90388d46b08ac8d Christoph Hellwig 2026-10-13  190  	list_for_each_entry(tmp, &ioend->io_list, io_list) {
90388d46b08ac8d Christoph Hellwig 2026-10-13  191  		if (tmp->io_private)
6b855256eb9e652 Christoph Hellwig 2026-08-11 @192  			xfs_open_zone_put(tmp->io_private);
90388d46b08ac8d Christoph Hellwig 2026-10-13  193  	}
0c94f5499d694a9 Christoph Hellwig 2026-09-24  194  	if (oz)
0c94f5499d694a9 Christoph Hellwig 2026-09-24  195  		xfs_open_zone_put(oz);
0c94f5499d694a9 Christoph Hellwig 2026-09-24  196  	iomap_finish_ioends(ioend, error);
6b855256eb9e652 Christoph Hellwig 2026-08-11  197  }
6b855256eb9e652 Christoph Hellwig 2026-08-11  198  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
