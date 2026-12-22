Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934611;
	b=wfUyPWjW+ychBu6htSOfr7jOmDw5JSUj3llnFTQOTc63k7gCfcUOVkswP81UDoOA6piY
	 v4KkviA72bf2DH2BI/seNo2VYwqeLobltZzAUs3gGHi6aJ7f7b539vuUZ1s0MFsIDQm6v
	 TAfOFKZEQbCh3HheI9UnZcrlwgpWJ3Ljn6E32Br46brHOHRHChWNDnji3G4nwMexS1Pal
	 0LPMz466UXFVaucVG6KGhdW8VsfCJbz+7LcEZF1fRTmlxIMFRXDJuqVsatHfcvFxjHdCx
	 C+R9RdDTm7dwZBiH7VjfUR283PjqH6uZT9SGCu0vmAOgYNtMO7x3Q+eYlpLv4uQdXDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934611;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gpNCp64gQw9xENpD0tqGuk8izoBREj9j2UDwlBwUDoM=;
	b=fDVB2fnmC+fNYMTyJt+f+2RYVSo0STStLBWrH5lurWb362J0ORbbrRgIWeQS8KOP63eu
	 wS9L1PrMLmnBwPsEFmAcI1JhfJranLqpLCuLB8kaHiGdiWoiOHoVz6cu5+EL7ZnoaSKDB
	 BzfigqUr5e60PZLVYFhsTZfGzoR7vAeB7T0toUwt6lWIvMCxwf84329b9rpvVDLJDtpXO
	 dPt8p62gUYQZnaJK8lehYhxon26zMhioSUbuMVFAL8cNw8Of0IF+EZA7t9WovatJPR9lC
	 wfLxgiOB/qPVGtxEGhODpX7YjTEyK/5bC2go1og4nXQjkkWrpmb2o60i3IxoCZxH60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HPUldcGU;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FD5606A338;
	Tue, 22 Dec 2026 10:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FD5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HPUldcGU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797934611; x=1829470611;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gpNCp64gQw9xENpD0tqGuk8izoBREj9j2UDwlBwUDoM=;
  b=HPUldcGUSiIKyFxgZOAl8zymNRFJwDxd71iFbyByi+5TwS1xomG8KUMo
   h7BgvEYZHOSk6cdE/B+5VMK0x0AjCO3Y4myrkgciXc2U6zVyllTZNIHTu
   jxRVwuXTd/w/ZvK0k9TFhv9S4I4GvoT5biyJmqg4YzWLwjX0aj/pywArY
   Qus0srE9Valu7T1Q0ZOiQqBifUZt6Sa7JtDjgnYozXpdKoED4AUYiXfIf
   puJ9kdqHFfh5yvJ246edS9b+G0bXmhdyQy4syfmioF4ya6xT27ivyKkKF
   c+EDmLiCOz1QVLztOsPSDkbjA8yCwpAhPtmnU1NskcA0AfGYBoqn3OuRS
   w==;
X-CSE-ConnectionGUID: TdvRukH9Rk2Im8XnxtLxcg==
X-CSE-MsgGUID: PvSFGw9pRjSzB7+R3nz4rQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7045491"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7045491"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 02:16:50 -0800
X-CSE-ConnectionGUID: KdgrFEVERiSKvdRuDvMjyg==
X-CSE-MsgGUID: N7ea8qXCTe2ejD4wzhsWRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19098591"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 22 Dec 2026 02:16:48 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfwvG-000000000m3-1GRN;
	Tue, 22 Dec 2026 10:16:46 +0000
Date: Tue, 22 Dec 2026 11:16:05 +0100
From: kernel test robot <lkp@intel.com>
To: Xue He <xue01.he@samsung.com>, bhelgaas@google.com, logang@deltatee.com,
	brauner@kernel.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Xue He <xue01.he@samsung.com>
Subject: Re: [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file
Message-ID: <20261222110835.r7Zy7IbL-lkp@intel.com>
References: <20261221112449.1079529-1-xue01.he@samsung.com>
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
In-Reply-To: <20261221112449.1079529-1-xue01.he@samsung.com>

Hi Xue,

kernel test robot noticed the following build errors:

[auto build test ERROR on pci/for-linus]
[also build test ERROR on brauner-vfs/vfs.all linus/master v7.4 next-20261221]
[cannot apply to pci/next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Xue-He/PCI-P2PDMA-Add-interface-for-GPU-DIO-of-sparse-file/20261221-192449
base:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git for-linus
patch link:    https://lore.kernel.org/r/20261221112449.1079529-1-xue01.he%40samsung.com
patch subject: [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261222/20261222110835.r7Zy7IbL-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222110835.r7Zy7IbL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222110835.r7Zy7IbL-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/pci/p2pdma.c: In function 'do_p2pdma_hole_iter':
>> drivers/pci/p2pdma.c:105:25: error: implicit declaration of function 'iov_iter_extract_will_pin' [-Wimplicit-function-declaration]
     105 |         bool will_pin = iov_iter_extract_will_pin(iter);
         |                         ^~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/pci/p2pdma.c:115:31: error: implicit declaration of function 'iov_iter_extract_pages' [-Wimplicit-function-declaration]
     115 |                 extract_ret = iov_iter_extract_pages(iter, &pages, remaining,
         |                               ^~~~~~~~~~~~~~~~~~~~~~
>> drivers/pci/p2pdma.c:116:41: error: 'UIO_MAXIOV' undeclared (first use in this function)
     116 |                                         UIO_MAXIOV, ITER_ALLOW_P2PDMA, &offset0);
         |                                         ^~~~~~~~~~
   drivers/pci/p2pdma.c:116:41: note: each undeclared identifier is reported only once for each function it appears in
>> drivers/pci/p2pdma.c:116:53: error: 'ITER_ALLOW_P2PDMA' undeclared (first use in this function)
     116 |                                         UIO_MAXIOV, ITER_ALLOW_P2PDMA, &offset0);
         |                                                     ^~~~~~~~~~~~~~~~~
>> drivers/pci/p2pdma.c:129:25: error: implicit declaration of function 'iov_iter_revert' [-Wimplicit-function-declaration]
     129 |                         iov_iter_revert(iter, extract_ret);
         |                         ^~~~~~~~~~~~~~~


vim +/iov_iter_extract_will_pin +105 drivers/pci/p2pdma.c

   102	
   103	loff_t do_p2pdma_hole_iter(struct iov_iter *iter, loff_t length)
   104	{
 > 105		bool will_pin = iov_iter_extract_will_pin(iter);
   106		size_t offset0, remaining = length;
   107		ssize_t extract_ret;
   108		loff_t total = 0;
   109		int i;
   110	
   111		while (remaining > 0) {
   112			struct page **pages = NULL;
   113			size_t cumulative = 0;
   114	
 > 115			extract_ret = iov_iter_extract_pages(iter, &pages, remaining,
 > 116						UIO_MAXIOV, ITER_ALLOW_P2PDMA, &offset0);
   117	
   118			if (extract_ret <= 0) {
   119				kfree(pages);
   120				break;
   121			}
   122	
   123			/* Calculate page count for this batch */
   124			int nr_pages = DIV_ROUND_UP(extract_ret + offset0, PAGE_SIZE);
   125	
   126			if (!device_could_do_p2pdma(pages[0])) {
   127				if (will_pin)
   128					unpin_user_pages(pages, nr_pages);
 > 129				iov_iter_revert(iter, extract_ret);
   130				kfree(pages);
   131				break;
   132			}
   133	
   134			/* Call device fill for each page in the batch */
   135			for (i = 0; i < nr_pages; i++) {
   136				size_t full_len = (i == 0 && offset0 != 0) ? PAGE_SIZE - offset0 : PAGE_SIZE;
   137				size_t this_len = min(full_len, (size_t)extract_ret - cumulative);
   138				unsigned long page_off = (i == 0) ? offset0 : 0;
   139	
   140				/* Call P2PDMA device fill API */
   141				int rc = p2pdma_fill_memory(pages[i], page_off, this_len, 0);
   142	
   143				if (rc < 0) {
   144					if (will_pin)
   145						unpin_user_pages(pages, nr_pages);
   146					iov_iter_revert(iter, extract_ret);
   147					kfree(pages);
   148					return total;
   149				}
   150				cumulative += this_len;
   151				remaining -= this_len;
   152				total += this_len;
   153			}
   154			if (will_pin)
   155				unpin_user_pages(pages, nr_pages);
   156			kfree(pages);
   157		}
   158	
   159		return total;
   160	}
   161	EXPORT_SYMBOL_GPL(do_p2pdma_hole_iter);
   162	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
