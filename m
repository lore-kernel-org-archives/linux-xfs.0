Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.154.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099715;
	b=R2BAkSOIFBF+vB1oa4N6bC6RMQCp0C618VA4k3ixvkc56ENza87RN5nA+331K+uU3WlC
	 FPaWc943GjFPL3iWUcwBFXuLi+nXAdAM1Uu0AnDuq5a4sETTjRxs/mcWIXwVKTubN7dc6
	 7Hm3wbM7yzOYlXW9gV6XAyW07Q5FolrF80MpZQLIiT1ltjkxegr2YKQPduD6qBGE3Cibw
	 8paZ5eIGIXZFQ8cZ/di7KIy3jZb0N7E4Sn1xLskNxF8tyjBdFeGP1YfPMToRDptxo0QVT
	 6Fv0xViLTW35BWzKOAJLuKd+rRrJsExWo8kMdt9J1pGdHl6U1NC2VI8AjfUVW7/40kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099715;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 IronPort-SDR:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 WDCIronportException:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XCbRrQtFbLrN2nRAlEyq1sx/E3kmaY5A8uee4a6Mpb8=;
	b=vVwUPPWP4HvWQyOeVIEp1aONXIg1ZeenMUbEOxBouNUP4QXpadX0O2SKFJNV8mJ17zis
	 +g6OCkM7oGs+Z8H3kY2/aNAejkIuWTdW3iozu3/iUthUpG7TrBhsV8X4gbxx99hYbukDf
	 sxkrhmMsd7fdhSAzyyhNirtG2UicDWJnZxgH0sSyBCS/VZvvC6r89CuI+8PFRxBnOkzhf
	 1nBTcqrhlkxSGt4lgHbkEAY3nnQW5OEFTLNTG9uBN+hWrS7XkGaLBhKUKIcWUWu+QtryZ
	 V/i1xALi27InKFaVwnUkfGs6qQNjsZw+9w/55w7YCnT0LEMaM4z0PlX0IDOAFSmVHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=o3yD4V5o;
	arc=none smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB973606A31A;
	Tue,  1 Dec 2026 04:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB973606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=o3yD4V5o
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796099715; x=1827635715;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=JMmhwQB8OkZ6JA8s4L+5nl8g7EYstLbY9kZl7+tF9eE=;
  b=o3yD4V5otPSVzyDP9nRyaGvIUFa253mV5QcANBKa40SEAk+uUaM2iHbK
   d9dJA9cOlAFkik1M6Dbr/6CaR28zvWCX55VpIOe5+4GM/IQQ8v4FDodqW
   i61z0jtjbZ7sY4HLOvkfaI3J/B9LPpetpf5JKqqbF6heCs1mMZ7uagzhC
   sTgewcsHB0N9BUcnd9UaQDQQXuB4mONTfuhauis3grMdW377RARX74UEr
   zcjDjDxUO8QIIV0NrXnaEof4XCQ8nCL5HxlHPZz7x6/cw+g+q9u85k4Ke
   08v04LFl7t2zCEtu2G9v9k8VktuzrpAAnNOPqorqhqP9bfwCDTphFDrst
   w==;
X-CSE-ConnectionGUID: Q7mSphiPTkKLYgd1c+LgKw==
X-CSE-MsgGUID: K0x42FEfRP+2xNTu7zG8fQ==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; 
   d="scan'208";a="157926321"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 01 Dec 2026 12:35:14 +0800
X-CSE-ConnectionGUID: Yp45xLyWSvONspty4mZCOg==
X-CSE-MsgGUID: Nu3tdm4HTvaf9FcUz7sgtA==
IronPort-SDR: 6b0e4e81_fIoPgjsUmHWLANBK0Q0o7RDTPMwFrADLcswqAHB7/Vsibli
 vlpWuwFejRWVPoB2yv9VqIfYPtNt9fTYY0LWzXQ==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 20:35:13 -0800
X-CSE-ConnectionGUID: uic6Tea7T/q3IVZPXUA2/g==
X-CSE-MsgGUID: ZO31j8DaRAqNXm580H3eUg==
WDCIronportException: Internal
Received: from wdap-zlpaht3eun.ad.shared (HELO naota-xeon) ([10.224.105.143])
  by uls-op-esai2-o.wdc.com with ESMTP; 30 Nov 2026 20:35:11 -0800
From: Naohiro Aota <naohiro.aota@wdc.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	cem@kernel.org,
	hch@lst.de
Cc: ast@kernel.org,
	djwong@kernel.org,
	dgc@kernel.org,
	jack@suse.cz,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dlemoal@kernel.org,
	Hans Holmberg <hans.holmberg@wdc.com>,
	Anuj Gupta <anuj20.g@samsung.com>,
	Kanchan Joshi <joshi.k@samsung.com>,
	Naohiro Aota <naohiro.aota@wdc.com>
Subject: [PATCH 0/6] xfs: BPF data placement policy for zoned file systems
Date: Tue,  1 Dec 2026 13:34:46 +0900
Message-ID: <20261201043452.3866039-1-naohiro.aota@wdc.com>
X-Mailer: git-send-email 2.56.1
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

When files with different lifetimes are colocated in the same zone,
zoned XFS suffers from GC write amplification: once the short-lived
files are deleted or overwritten, the zone still holds live data of the
long-lived files, which GC has to move out before the zone can be
reset. This costs throughput and latency.

We can help GC by setting the file's lifetime hint, as zoned XFS
separates file data into zones by the hint. But most applications do
not set the hint, and changing the application code itself is often not
realistic.

This series adds a struct_ops, fs_dp_ops, whose file_open callback picks
the hint when a file is opened, e.g. based on its name, path, or project
ID.

Results of a micro-benchmark on a 32TB SMR HDD (fill to 80% with 256MiB and
1MiB files, then overwrite) where large and small files are separated
by setting the WRITE_LIFE_SHORT hint on the small ones, either by a BPF
policy or by fcntl in the application:

                     baseline     fcntl hint   BPF policy
  overwrite tput     157 MiB/s    179 MiB/s    179 MiB/s
  large write p99    17.3 s       13.3 s       13.2 s
  GC moved           14.55 GB     0            0

The BPF policy gives the same result as setting the hint with fcntl,
without changing the application.

* Interface

The struct_ops and its registry are in VFS core (fs/fs_dp.c,
CONFIG_FS_DP_BPF), so that other filesystems can use them too. A
filesystem looks up a policy by name with fs_dp_ops_get() and drops it
with fs_dp_ops_put().

** struct_ops

An eBPF program for the policy implements fs_dp_ops. file_open is called
from xfs_file_open() when a file is opened for writing, with the file
being opened, the inode number of its parent directory, and the file's
attributes as a struct file_kattr (project ID, xflags, ...; may be NULL).
It returns the write hint to set on the inode in struct
fs_dp_file_open_res; an invalid hint is ignored.

	struct fs_dp_ops {
		char name[FS_DP_OPS_NAME_MAX];
		int (*file_open)(const struct file *file,
				 unsigned long parent_ino,
				 const struct file_kattr *fa,
				 struct fs_dp_file_open_res *res);
	};

	struct fs_dp_file_open_res {
		enum rw_hint i_write_hint;
	};

fs_dp_file_open_res has only i_write_hint for now. It is a struct so
that it can carry more placement results, e.g. a write stream as in the
reference patches described below.

** Binding to a filesystem

A registered policy is bound with XFS-specific ioctls for now.
XFS_IOC_SET_DP_OPS binds the policy of the given name, or unbinds the
current one if the name is empty; XFS_IOC_GET_DP_OPS returns the name of
the bound policy. Without a flag they act mount-wide and must be issued
on the root directory. With XFS_DP_OPS_F_PROJID they act on the project
ID of the ioctl'd file instead; per-project-ID bindings override the
mount-wide one. (GET is _IOWR so it can read the flag in.) The filesystem
holds a reference on each bound policy until it is replaced or the
filesystem is unmounted.

	struct xfs_dp_ops_name {
		char	name[XFS_DP_OPS_NAME_MAX];	/* NUL-terminated */
		__u32	flags;				/* XFS_DP_OPS_F_* */
		__u32	pad[3];
	};

	#define XFS_DP_OPS_F_PROJID	(1u << 0)
	#define XFS_IOC_SET_DP_OPS	_IOW ('X', 71, struct xfs_dp_ops_name)
	#define XFS_IOC_GET_DP_OPS	_IOWR('X', 72, struct xfs_dp_ops_name)

** Alternative binding interface

A VFS-level hook attached by a BPF link with a target fd is likely the
final form, but needs more VFS and BPF core changes. We keep the binding
XFS-specific for now to get feedback on the idea first.

** Known limitation: FS kfuncs need CONFIG_BPF_LSM

A policy can call FS kfuncs such as bpf_path_d_path() (patch 2), but
only when CONFIG_BPF_LSM is enabled, because fs/bpf_fs_kfuncs.c is built
only with it. binfmt_misc struct_ops programs have the same limitation.
Most of these kfuncs are not tied to BPF LSM, so this should eventually
be fixed by building the file without CONFIG_BPF_LSM (e.g. under a
hidden CONFIG_BPF_FS_KFUNCS selected by BPF_LSM, BINFMT_MISC_BPF and
FS_DP_BPF), keeping only the LSM-specific parts under it. We left that
out of this series to keep it focused, and can send it separately.

* Write streams

The XFS write streams series [1] and its zoned XFS support [2] let user
space reserve streams and set them on files. As a reference, two more
patches on top of them, sent as replies to this mail, let the policy
pick a stream as well: the stream files are bound along with the policy
by XFS_IOC_SET_DP_OPS, and file_open() returns an index into them in
fs_dp_file_open_res.write_stream.

[1] https://lore.kernel.org/linux-xfs/20261103110640.1000095-1-anuj20.g@samsung.com/
[2] https://lore.kernel.org/linux-xfs/20261110103540.46876-1-hans.holmberg@wdc.com/

* Open question

Unregistering a policy only removes its name from the registry; file
systems that use it keep running it until they unbind it, as with
binfmt_misc. Should unregistering stop them instead?

This series is based on v7.4-rc5.

Naohiro Aota (6):
  fs: add fs_dp BPF struct_ops for file data placement
  bpf: allow fs_dp struct_ops programs to call FS kfuncs
  xfs: add BPF data placement hook at file open
  xfs: add ioctls to select a BPF data placement policy
  xfs: bind a BPF data placement policy to a project ID
  xfs: let XFS_IOC_{SET,GET}_DP_OPS act on a project ID

 fs/Kconfig             |  10 ++
 fs/Makefile            |   1 +
 fs/bpf_fs_kfuncs.c     |   6 +-
 fs/fs_dp.c             | 209 +++++++++++++++++++++++++++++++++++++++++
 fs/xfs/Makefile        |   2 +
 fs/xfs/libxfs/xfs_fs.h |  17 ++++
 fs/xfs/xfs_bpf.c       | 197 ++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_bpf.h       |  32 +++++++
 fs/xfs/xfs_file.c      |   2 +
 fs/xfs/xfs_ioctl.c     |   6 ++
 fs/xfs/xfs_mount.h     |   5 +
 fs/xfs/xfs_super.c     |   3 +
 include/linux/fs_dp.h  |  58 ++++++++++++
 13 files changed, 546 insertions(+), 2 deletions(-)
 create mode 100644 fs/fs_dp.c
 create mode 100644 fs/xfs/xfs_bpf.c
 create mode 100644 fs/xfs/xfs_bpf.h
 create mode 100644 include/linux/fs_dp.h


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

