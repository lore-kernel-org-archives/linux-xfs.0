Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101012;
	b=hbWxgAXdwYaviB044odCVUb50l7vZv2MqcqFaKkVvVfqYxyjfilXnmN/6K9Fh4qotwBT
	 SDZphKGp+rM8n5TaRnuExsxHUNLi6UzXNq7MOykRA/yYqpcGLVbLOuWfCiHP1slvLkh0u
	 bzShMZXHMDGgskElwINK7EIUZjrlMc1Y+l4mqGPYXCl00yXkMHJP9HmuX0+F1bC32SFfe
	 xQ1IDmoAEcMcya9wkQFN8R/vHo92BDZM2/aDnVyxRglB40NfNMGBvfxMYEfh0yUROoJvj
	 l8VSgwWwYarr0A3UF0FtVu3Gko99zZjBPjiWf+DfyMngwDQ1QzsjssokaW7dU7GD4Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=FGKT9ChZb7WhrEMVqsSmd5I4ABpOcbDEQWGXPM/PImc=;
	b=IoyK81qZxnL2OxTrwUXTZluBBadF8oOmrchFBIz2MueK6jZSh9AxhVOiIB1G3mSOS/2B
	 N106NiVqhzdxhFxgb/Rq4q3bQLaLxUtT9zAg0f08jYCGcFWPtsejwrzRMU39pvuk+lfY5
	 ZwZ5eXGUCWzz/yP0YhTzr9xlhugQTWBYls8cS6F/owslCWgu7Fxp9hvWyAntOa+ejLUZL
	 +soHuMLFc/n5VvzNZBfr6OOvfMSaA7i/nDU2E/4GUPhkJoIduEmkwGsal+tjoC5Qx8bec
	 T678vvn8+9Bo6ubn5eVrc3RqHQRTB48YkGyzugEMJv0vL8O4S1Xobfa95FPqmjGBaYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZF+M/dy3";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADB1606A327
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 04:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADB1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZF+M/dy3
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1900702b3a.1
        for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 20:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796101012; x=1796705812; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FGKT9ChZb7WhrEMVqsSmd5I4ABpOcbDEQWGXPM/PImc=;
        b=ZF+M/dy3tQiw2azZ2HSWNEHhs/bWiWjH7h9l1DK16FndfOJeITq91p8TDNxZCYe1dH
         Vb60s1S2aq0hXwZtxifJMwOB9C4mnftu6JKtvvDHRLo3Wy3BxsrgYbe9goXqFFPUO/GN
         0jVMDiqK+IESkbrYw3+d9fINQAWdC8OiUF8C3viKIeq9qBFpeuTXfFLGp6HBRA+bFtI3
         T8iylJx3D/Rh7RuxzP0srrrz4P0N9C85s9U2XIg0WRHjXBO2cUK9rGcz1Depbc8ACoX7
         rvqHUsqgqlFwRzmYVIz6zff/YphRuaT7eE6N/ZLOp1pDHtQsf9+8ZthrFp9qH1wkk/bQ
         7/lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796101012; x=1796705812;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGKT9ChZb7WhrEMVqsSmd5I4ABpOcbDEQWGXPM/PImc=;
        b=zDwbLdOGX14Xq0ojPy70Ca7rXDL+NCjiOChbMG/yVKQdTLJWkHXR1jEiHDr+ypuKrn
         cu5CO+AwoG2djbhLiKlHqHweDfUZngqNyfqDkHolvSQwss6Zn2jhXusIIMAOOfvb2MvL
         BFKIiHUDgEs6cc70gKP7BnNzkoz1dbKL1LtHJ4FpUSGgymXloEKOBt3aq7BmJ4Vtvkau
         HGyh82GXpnYANdvTq/k2I2C3jS+UD9vEicYqepsKe6GkVqhYV7KffdjPD6nQsAXlQzv8
         LCqBrHAsfVi1a8JQ/N8VE9lKAdXHFUP71UJfHSZLV4WAeX9quOtz8ne3LGnScOuR7vTB
         Ul5A==
X-Forwarded-Encrypted: i=1; AL+hErHZ4xzJ/+sjhyUnQ7uRrGp+9Gs5lX/1bYd24P3IAZT9lmX3vsJjkjVCO1A+w8niV9PfXAX+SwNaXDg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vNC2jP/jJyHyoY3um9eyKEgm1xSlrh4aznndp3KeW+e+Uz26H
	WpviM+9Ji81FFPCDyBvmP4n4p+TXL94w4wGzUFpevpnVhD0LNfVK0gqZ
X-Gm-Gg: AZFdTZfLeMKknN4mQ5rJWGnpK9oHSnEF3NLnRwrTK6koSkhdau6iZTSLFVzASNbplzW
	6jbNZ0/zOnKBWaY18BIQwUHaYoT12c5f1Ef3bBuBfHnSC6otGOBuptY5UH74dC0Z0acp7LPNTiY
	TnP+wJQAcrgLnWq6AQQJWBsWzZHewsrr61DtKTc0yzAImUSwU/SxF3Uqq7auotzXoS8DyiJ2vN4
	/u/wu/dSltoZtBi8qYsKPDdcSoebtFmBc34dAmHNB5cWWX7Av0PIrBir2wM+K7EAq8eheHQCvWR
	Y1qLU/UyBuZD2vtaWB86C+2iIqDZ9iOZJviJgqMGj3vY++o6mXVVUP3ToP4Tc2o76L/o6xKOhGv
	7Lzkjv321WyixKyYCP1jQl2Y9HmQBxJ1IMGMeRg1Ns2wiB9lP7Hr4kZgrSvoZu3KnGoxj/PwOwV
	5Rm6NbZxdeLtRhM/f36Fwiqz+7C3ZZz2IipYNT2lHDSx+UXluM+8Wl3c0FFkIoDYa8DOS150BOa
	04HrPU8A624uwLo++6ojw71HvlarxeJVnucgNI1UaW4yBDNPSzWQLe7edKINJ8aeWh44haqdj1D
	4UkXuPVM3UbTbjJNPhTslvsHhWmkgNcR6nQsd3mRkppzSwrDB0/D0hDIicJg6DP7FoUV8z2NJxN
	ztz7KMj4fur3+UkCSrOLwwopoZOFbAI7BSIg=
X-Received: by 2002:a05:6a00:2e12:b0:886:d769:615 with SMTP id d2e1a72fcca58-8c8794b8e3emr32168247b3a.1.1796101011365;
        Mon, 30 Nov 2026 20:56:51 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87353b333sm18822170b3a.40.2026.11.30.20.56.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 20:56:50 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 04:56:50 +0000
Message-Id: <DN94O5A0VHG4.20DQ0YGD1VAAA@gmail.com>
Cc: <djwong@kernel.org>, <dgc@kernel.org>, <jack@suse.cz>,
 <linux-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <dlemoal@kernel.org>, "Hans Holmberg" <hans.holmberg@wdc.com>, "Anuj Gupta"
 <anuj20.g@samsung.com>, "Kanchan Joshi" <joshi.k@samsung.com>
Subject: Re: [PATCH 0/6] xfs: BPF data placement policy for zoned file
 systems
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Naohiro Aota" <naohiro.aota@wdc.com>, <viro@zeniv.linux.org.uk>,
 <brauner@kernel.org>, <cem@kernel.org>, <hch@lst.de>
In-Reply-To: <20261201043452.3866039-1-naohiro.aota@wdc.com>
References: <20261201043452.3866039-1-naohiro.aota@wdc.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 08:34 PM Naohiro Aota <naohiro.aota@wdc.com> wrote:
> We can help GC by setting the file's lifetime hint, as zoned XFS
> separates file data into zones by the hint. But most applications do
> not set the hint, and changing the application code itself is often not
> realistic.
>
> This series adds a struct_ops, fs_dp_ops, whose file_open callback picks
> the hint when a file is opened, e.g. based on its name, path, or project
> ID.

You waited since ALPSS to send this?
Sorry, but the whole thing is an overkill if 'hint' is the only goal. 
Here is a much simpler alternative:

  struct key {
          u64 dev;
          u64 dir;
  };

  struct {
          __uint(type, BPF_MAP_TYPE_HASH);
          __uint(max_entries, 1024);
          __type(key, struct key);
          __type(value, u64);
  } hints SEC(".maps");

  SEC("lsm/file_open")
  int BPF_PROG(set_hint, struct file *file)
  {
          struct dentry *dentry = file->f_path.dentry;
          struct key key = {
                  .dev = dentry->d_sb->s_dev,
                  .dir = dentry->d_parent->d_inode->i_ino,
          };
          u64 *hint;

          if (!(file->f_mode & FMODE_WRITE))
                  return 0;
          hint = bpf_map_lookup_elem(&hints, &key);
          if (hint)
                  bpf_file_set_write_hint(file, *hint);
          return 0;
  }


and the kernel bit:

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 35ccd98..937c278 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -498,6 +498,24 @@ __bpf_kfunc struct inode *bpf_real_data_inode(struct file *file)
 	return d_real_inode(file_dentry(file));
 }

+/**
+ * bpf_file_set_write_hint - set the write lifetime hint of a file's inode
+ * @file: file to set the hint on
+ * @hint: one of RWH_WRITE_LIFE_*
+ *
+ * The in-kernel equivalent of fcntl(F_SET_RW_HINT).
+ *
+ * Return: 0 on success, -EINVAL if @hint is not a valid hint.
+ */
+__bpf_kfunc int bpf_file_set_write_hint(struct file *file, u64 hint)
+{
+	if (hint >= WRITE_LIFE_HINT_NR)
+		return -EINVAL;
+
+	WRITE_ONCE(file_inode(file)->i_write_hint, hint);
+	return 0;
+}
+
 __bpf_kfunc_end_defs();

 BTF_KFUNCS_START(bpf_fs_kfunc_set_ids)
@@ -509,6 +527,7 @@ BTF_ID_FLAGS(func, bpf_get_file_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_set_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_remove_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_real_data_inode, KF_SLEEPABLE | KF_RET_NULL)
+BTF_ID_FLAGS(func, bpf_file_set_write_hint)
 BTF_ID_FLAGS(func, bpf_inode_init_xattr)
 #ifdef CONFIG_NET
 BTF_ID_FLAGS(func, bpf_sock_read_xattr, KF_RCU)
@@ -519,6 +538,7 @@ BTF_KFUNCS_END(bpf_fs_kfunc_set_ids)
 BTF_SET_START(bpf_fs_kfunc_lsm_only_ids)
 BTF_ID(func, bpf_set_dentry_xattr)
 BTF_ID(func, bpf_remove_dentry_xattr)
+BTF_ID(func, bpf_file_set_write_hint)
 BTF_SET_END(bpf_fs_kfunc_lsm_only_ids)

 BTF_ID_LIST_SINGLE(bpf_inode_init_xattr_ids, func, bpf_inode_init_xattr)

pw-bot: cr
