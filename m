Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682588;
	b=e8by/j5GlS+Mk19wlQ/k9CyQfkTgPfiCPkrf8FbXkcUnettpROKZ/TTCLtj8axp5zEww
	 71R1y+TtCyfgRdaUPVvtfk1vikN7xcUX3ZpX52W5cOVLvn8EJV4+oIwj/QDKrsEKBMYGo
	 am3jZ1Ek8NxqsytA5Lq2BoNJMgd/q1jFnL9WmeBRQxal/yOI6m7Q63P8mfXSxeM/605Sn
	 hmIa9gurgCtO5aYYxjGd8Fu0HQgLfiMGZoixPoutHBilwy2xicQmEDUUega12m8PbkIoD
	 xde7uft+Xt5DyhYtwvWwKCnd0Q2adl4vzV5PFzD7V7KsGvSrOHAif58JRgd8V7NnP7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682588;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=8qy8DR4551IJ/XI775BjfADqVK9jzYH8Vvvu4WbQhmc=;
	b=Ha3BlOs9Pj8Q06lr9YhzMVnzKhPcTgJJu9FYTfDSQMOtYUEM9c2A3T0wfS3zzzQpR/q5
	 iGmVZ39DJPrBv6Yu+ogQv2bHeF0Aw3bF356nCLd965YgEqPNauQOpT1FwSyZNTLYtxQzr
	 M0uCiyw0Uz15RGuckw87CAOZ9Wi57XO3acx0hrup7kCHnahiBRoIqKz6krviP+aRZMtZl
	 2Pmh92IU5WXu9xhMCHbTgbBLCbGfHhDYEmwHJapztE+wwpY09zwX9T+ihtI+TY7CQlXu8
	 di+RihAtN2WM2gfzobZ3l0N1D5vfoVX4Hn2SewhxzOVCB1ZCpHF3t9G20R4eAdxGWrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kter9jaK;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196EB606A31F;
	Thu, 31 Dec 2026 02:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kter9jaK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798682587; x=1830218587;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding:in-reply-to;
  bh=8qy8DR4551IJ/XI775BjfADqVK9jzYH8Vvvu4WbQhmc=;
  b=kter9jaK7DuVneZdw1bEeJujO8b90xia0cdLkbqe/OQvUlhHWi5iEvQl
   FtSKK7U8sRLsl3uGwmNyHuWCqLVVgeYZgYgVKa0OrNtlVPO7ZTmb+0rfO
   +GLoih1b14nFp1VsRJ0PLJn5Fd3cFy/WSX6HiM+y48mZ//gXiZaXgRwKe
   vBM5spjE+k4yufeyo/iC/Xz8JQ/O9n7VDgJt83TvtB3ZDhLqNt0OYmR76
   FPGZ8uJgD1d37tnRcQ/TXLE+RgL2SUAgpn8loIhre1/Flte5n0MrjRn+p
   1l8p4f9xGRZJIn5q3dxvkYjVPKKbXtXWy0AnaJ42v6ys5Gc8rlQLdBrSA
   Q==;
X-CSE-ConnectionGUID: QuG2TIGSQzOsiMY8UoRqTQ==
X-CSE-MsgGUID: 6F0vdaMPTLSuvnRBgBzxHA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7519867"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7519867"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:03:06 -0800
X-CSE-ConnectionGUID: mX8CzV/qSk+fuKQslzONFA==
X-CSE-MsgGUID: CQng9aMtS6+QAKF/vsLr/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21315037"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:03:03 -0800
Date: Thu, 31 Dec 2026 10:02:59 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, Christoph Hellwig <hch@lst.de>,
	linux-xfs@vger.kernel.org, Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Brian Foster <bfoster@redhat.com>,
	Pankaj Raghav <pankaj.raghav@linux.dev>,
	linux-kernel@vger.kernel.org,
	Daejun Park <daejun7.park@samsung.com>, yi1.lai@intel.com
Subject: Re: [PATCH v3] xfs: skip the fsync flush when a later flush has
 completed
Message-ID: <20261231025347.6fd1450b-lkp@intel.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261126-xfs-fsync-flush-seq-v3-1-830f5dd79fae@samsung.com>


Hello,

kernel test robot noticed a 93.0% improvement of stress-ng.metamix.ops_per_sec on:

commit: 57c0ba754c33b2bb7a3445a9549c6deb2ed74f69 ("[PATCH v3] xfs: skip the fsync flush when a later flush has completed")
url: https://github.com/intel-lab-lkp/linux/commits/Daejun-Park-via-B4-Relay/xfs-skip-the-fsync-flush-when-a-later-flush-has-completed/20261126-172102
patch link: https://lore.kernel.org/all/20261126-xfs-fsync-flush-seq-v3-1-830f5dd79fae@samsung.com/
patch subject: [PATCH v3] xfs: skip the fsync flush when a later flush has completed

testcase: stress-ng
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 64 threads 2 sockets Intel(R) Xeon(R) Gold 6346 CPU @ 3.10GHz (Ice Lake) with 256G memory
parameters:

	nr_threads: 100%
	disk: 1HDD
	testtime: 60s
	fs: xfs
	test: metamix
	cpufreq_governor: performance


In addition to that, the commit also has significant impact on the following tests:

+------------------+-------------------------------------------------------------------------------------------+
| testcase: change | stress-ng: stress-ng.hdd.ops_per_sec 140.7% improvement                                   |
| test machine     | 64 threads 2 sockets Intel(R) Xeon(R) Gold 6346 CPU @ 3.10GHz (Ice Lake) with 256G memory |
| test parameters  | cpufreq_governor=performance                                                              |
|                  | disk=1HDD                                                                                 |
|                  | fs=xfs                                                                                    |
|                  | hdd_opts=dsync                                                                            |
|                  | nr_threads=100%                                                                           |
|                  | test=hdd                                                                                  |
|                  | testtime=60s                                                                              |
+------------------+-------------------------------------------------------------------------------------------+


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261231/20261231025347.6fd1450b-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/disk/fs/kconfig/nr_threads/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/1HDD/xfs/x86_64-rhel-9.4/100%/debian-13-x86_64-20250902.cgz/lkp-icl-2sp8/metamix/stress-ng/60s

commit: 
  5e7b6fe393 ("Merge remote-tracking branch 'xfs-linux/xfs-7.5-merge' into for-next")
  57c0ba754c ("[PATCH v3] xfs: skip the fsync flush when a later flush has completed")

5e7b6fe39324913f 57c0ba754c33b2bb7a3445a9549 
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
     26690 ±  3%     +90.8%      50928 ±  9%  stress-ng.metamix.ops
    434.61 ±  3%     +93.0%     838.76 ±  9%  stress-ng.metamix.ops_per_sec
   1105485 ±  3%     +87.5%    2072633 ±  9%  stress-ng.time.file_system_outputs
    166804           +28.7%     214715 ±  4%  stress-ng.time.minor_page_faults
     28.33 ±  5%    +164.7%      75.00 ±  8%  stress-ng.time.percent_of_cpu_this_job_got
     15.76 ±  6%    +162.5%      41.38 ±  8%  stress-ng.time.system_time
    341884 ±  5%     +96.9%     673092 ±  9%  stress-ng.time.voluntary_context_switches


***************************************************************************************************
lkp-icl-2sp8: 64 threads 2 sockets Intel(R) Xeon(R) Gold 6346 CPU @ 3.10GHz (Ice Lake) with 256G memory
=========================================================================================
compiler/cpufreq_governor/disk/fs/hdd_opts/kconfig/nr_threads/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/1HDD/xfs/dsync/x86_64-rhel-9.4/100%/debian-13-x86_64-20250902.cgz/lkp-icl-2sp8/hdd/stress-ng/60s

commit: 
  5e7b6fe393 ("Merge remote-tracking branch 'xfs-linux/xfs-7.5-merge' into for-next")
  57c0ba754c ("[PATCH v3] xfs: skip the fsync flush when a later flush has completed")

5e7b6fe39324913f 57c0ba754c33b2bb7a3445a9549 
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
      0.24 ±  3%    +141.7%       0.58 ±  3%  stress-ng.hdd.MB/sec_read/write_combined_rate
      0.24 ±  3%     +30.6%       0.31 ±  5%  stress-ng.hdd.MB/sec_write_rate
     14742 ±  3%    +140.6%      35471 ±  2%  stress-ng.hdd.ops
    245.36 ±  3%    +140.7%     590.53 ±  2%  stress-ng.hdd.ops_per_sec
   1887061 ±  3%     +29.8%    2448682 ±  5%  stress-ng.time.file_system_outputs
      3.00          +127.8%       6.83 ±  5%  stress-ng.time.percent_of_cpu_this_job_got


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

