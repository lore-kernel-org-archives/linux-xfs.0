Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445796;
	b=3V5SPNEMrrunC7mdkS19y7EidcOcJnydl14+pyTopHhsc6nEcNvQ/AdXWbIxFblboDMS
	 BLAg2ItMd2WmvXl+CY8Fc1dsXCmlQy6y3g+Vms/pvfkAAIVxRJv0WYNvt/NAyjlt73jL9
	 nSh1X0fvorDKpapYbyshcTl6JElFcaaOdRZ9lojbx71ZAwP7zd1k5YsWAmUeIC6zWl+ZT
	 LNa+CyG9Vm2RO2dR5qhCXMiISyrpAWYumvWXbCL8DoeQU+tYUAeQ18hwEEty/TSWPV0gq
	 vfng51Hv83kZ6pGjelW2zH+sA85v3d17tId9teEqD/FxVlphc4HZKYdPNnFwJHL/fig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445796;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=A/K6YY3+/M9O5I4MaSSxFI5YVQjl2asr/uYNaVy+LuI=;
	b=1IqDVIqoFuMk2YyFvflcn39hGgf2kWZoKJBgdbl+3eFX2K4s43FjdbdtViws4kcGdVD7
	 Q7gRMy0l8xK+ZLtTThIbUZfEPOVH6lkJp6MWhmQ5H2LO8k8XbIxbW5pmOInhbCZBilkIv
	 x33b+qHQYjlBh9xIpWbzoVVckUOj4aEzNUt3+0AaZlpHjcgowElAIGfZwE3abiZFY18Az
	 3ksfmdjRHc1r0EF+mTEW2KdQ/3bzKFxCLGZ98hRzlBaeGy4kg2gGbdakVfJ7+abuk87kb
	 vM5Ob7KgHnw0kpnyyVfH5216/tE0LVj+Xou8isaXHbgNNsn6tZo6HeW9GALV/i+7V3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAzrNEev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A67F606A321
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 18:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAzrNEev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F11AE1F01562
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 18:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445796;
	bh=A/K6YY3+/M9O5I4MaSSxFI5YVQjl2asr/uYNaVy+LuI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QAzrNEevDm5o50Yu6o+WiXfRPELQUSZYX3Syw6qOjdN99I5u7g77if/g/V4j7+sHt
	 D2Lw/AYv2Xd3nOw2eEapSOvfeDNclPX8FnPFWZsSznnYHCldTu51V8BM5TNVTsuB7E
	 fc3JqST4+sPBg+3lE/Vt5yF2evdAEiOXG3fW8RRq3folUYddNUbo6iLVtFzW3tCp5s
	 tVlUfffZvMMJbMgEN/PKBMxMt6vzHyJyg6uSD9VlPOzyvyRqUo/qKO63v8e67iiFkg
	 5B+Wi+IsRgQ2AZ2pQR/svJkqE03er2kwCnXIaYItm3A8A72BSdYBdc/PVTjYisDEi6
	 dFWhr+bzFmSyA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1668924e87.0
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:29:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZs5WQsLWf0DBCFqaQwT2TUuKyl4Dik+FJgrkT8mG/iyoCdrF8XFna7mV+ZrfdVRihPdMV61toNhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+xGkw2a4nGef/0XG1ORwYTW1sz92OcBsut9Ettp8hBKr6Mjq+
	ihUwLlnCtVT6W/YSAN0kwe1nV4i2zzmKpX/68P+8C5OUVW8rb+XfjUY/kuqwlnAhJirdqM/8hV5
	bqe1koHkhe9LZWLOCiFoxBy8PjzCOLpo=
X-Received: by 2002:a05:6512:753:b0:5c5:49fd:1b5d with SMTP id
 2adb3069b0e04-5c54dbc6460mr693863e87.9.1797445794371; Wed, 16 Dec 2026
 10:29:54 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796980162.git.wqu@suse.com> <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
In-Reply-To: <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 16 Dec 2026 18:29:17 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4_eF5t_YbmkwMdT38a3FiZcvNfWTQo6_r0hvNzHHF3hg@mail.gmail.com>
X-Gm-Features: Aa3M54qK-DbhOnJi_a_fT2Z1b3n93d7GGnVwJ_hMiIcagYw3DjTH0Yxx2iep9fI
Message-ID: <CAL3q7H4_eF5t_YbmkwMdT38a3FiZcvNfWTQo6_r0hvNzHHF3hg@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-xfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:17=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
> Currently btrfs direct reads go directly into the user pages. If user
> space modifies the buffer while the read is in flight (e.g. a Windows VM
> with cache=3Dnone), the data checksum verification may fail even though
> the on-disk data is fine.
>
> A false csum mismatch does not only output warnings, but also increases
> the device read error counter, which is persistent thus should be avoided=
.
> The write side is already handled by IOMAP_DIO_BOUNCE.
>
> Avoid such false alerts by:
>
> - Always bounce direct reads for inodes with data csum
>   Unlike the XFS lazy bounce, we can not afford a false alert to
>   persistently increase the error counter.
>
>   Reuse the iomap_bounce_read() helpers.  Their bounce bios are not
>   btrfs_bio, so the submit_ioend callback clones the bounce bio into a
>   btrfs_bio (sharing the same bio_vecs and folios) and submits it, which
>   keeps the csum verification and repair in the regular btrfs bio path.
>
> Some extra changes to support the bounce of direct reads:
>
> - Reject NOWAIT direct read which needs bounce
>   The same as bounce write path, as the bounce buffer allocation can
>   block.  Reads which do not submit any bio (holes and preallocated
>   extents) are not affected.
>
> - Skip the bounce if data csum is not used
>   Inodes with NODATASUM, or fs mounted with ignoredatacsums, have nothing
>   to verify.
>
> This will bring a small performance drop, around 7%.
> Which is definitely observable on modern NVME SSDs, but the overhead is
> still much smaller compared to data checksum:
>
>  Fio command line:
>
>  # fio --name=3Drandread --filename $mnt/foobar --ioengine=3Dlibaio --siz=
e=3D4G \
>     --rw=3Drandread --bs=3D64k --iodepth=3D64 --runtime=3D60 --time_based=
 --direct=3D1
>
>  The VM setup:
>
>  10 vCPUs (host-passthrough), 8G RAM, target storage has cache=3Dnone
>  option, is backed by a cheap DRAM-less 1T mainstream PCIe4 SSD.
>
>                                  | Bandwidth (MiB/s) |   Diff
>  --------------------------------+-------------------+-----------
>  Nodatasum, zero-copy (Baseline) | 988               |     0
>  Datasum, zero-copy (unpatched)  | 853               | -13.7%
>  Datasum, bounce (patched)       | 794               | -19.6%
>
> The difference between data csum bounce and zero-copy is only 7%, which
> is much more acceptable than falling back to buffered IO.
>
> Meanwhile just enabling data checksum, even for the fastest CRC32C, the
> read performance drops around 13.7%.
>
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>  fs/btrfs/bio.c       | 17 ++++++++++
>  fs/btrfs/bio.h       |  3 ++
>  fs/btrfs/direct-io.c | 78 +++++++++++++++++++++++++++++++++++++++++++-
>  3 files changed, 97 insertions(+), 1 deletion(-)
>
> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> index afff5811c8fc..7ae53f29ed90 100644
> --- a/fs/btrfs/bio.c
> +++ b/fs/btrfs/bio.c
> @@ -70,6 +70,23 @@ struct btrfs_bio *btrfs_bio_alloc(unsigned int nr_vecs=
, blk_opf_t opf,
>         return bbio;
>  }
>
> +/*
> + * Allocate a btrfs_bio which shares the bio_vecs of @src, the caller mu=
st keep
> + * the bio_vecs alive until the new bbio is freed.
> + */
> +struct btrfs_bio *btrfs_bio_alloc_clone(struct bio *src, struct btrfs_in=
ode *inode,
> +                                       u64 file_offset, btrfs_bio_end_io=
_t end_io,
> +                                       void *private)
> +{
> +       struct btrfs_bio *bbio;
> +       struct bio *bio;
> +
> +       bio =3D bio_alloc_clone(NULL, src, GFP_NOFS, &btrfs_bioset);
> +       bbio =3D btrfs_bio(bio);
> +       btrfs_bio_init(bbio, inode, file_offset, end_io, private);
> +       return bbio;
> +}
> +
>  static struct btrfs_bio *btrfs_split_bio(struct btrfs_fs_info *fs_info,
>                                          struct btrfs_bio *orig_bbio,
>                                          u64 map_length)
> diff --git a/fs/btrfs/bio.h b/fs/btrfs/bio.h
> index bbf362b8668b..f3dc97863828 100644
> --- a/fs/btrfs/bio.h
> +++ b/fs/btrfs/bio.h
> @@ -115,6 +115,9 @@ void btrfs_bio_init(struct btrfs_bio *bbio, struct bt=
rfs_inode *inode, u64 file_
>  struct btrfs_bio *btrfs_bio_alloc(unsigned int nr_vecs, blk_opf_t opf,
>                                   struct btrfs_inode *inode, u64 file_off=
set,
>                                   btrfs_bio_end_io_t end_io, void *privat=
e);
> +struct btrfs_bio *btrfs_bio_alloc_clone(struct bio *src, struct btrfs_in=
ode *inode,
> +                                       u64 file_offset, btrfs_bio_end_io=
_t end_io,
> +                                       void *private);
>  void btrfs_bio_end_io(struct btrfs_bio *bbio, blk_status_t status);
>
>  /* Submit using blkcg_punt_bio_submit. */
> diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
> index 14fefb08a554..47bcc0845a31 100644
> --- a/fs/btrfs/direct-io.c
> +++ b/fs/btrfs/direct-io.c
> @@ -433,6 +433,12 @@ static u64 btrfs_dio_cow_write_len(struct btrfs_inod=
e *inode,
>         return min(cur, end) - start;
>  }
>
> +static bool need_read_bounce(const struct btrfs_inode *inode)
> +{
> +       return !(inode->flags & BTRFS_INODE_NODATASUM) &&
> +              !test_bit(BTRFS_FS_STATE_NO_DATA_CSUMS, &inode->root->fs_i=
nfo->fs_state);
> +}
> +
>  static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
>                 loff_t length, unsigned int flags, struct iomap *iomap,
>                 struct iomap *srcmap)
> @@ -623,6 +629,14 @@ static int btrfs_dio_iomap_begin(struct inode *inode=
, loff_t start,
>                 goto unlock_err;
>         }
>
> +       /* Bounce buffer allocation can block, only needed if we really r=
ead from disk. */
> +       if (!write && (flags & IOMAP_NOWAIT) && need_read_bounce(BTRFS_I(=
inode)) &&
> +           em->disk_bytenr !=3D EXTENT_MAP_HOLE && !(em->flags & EXTENT_=
FLAG_PREALLOC)) {
> +               btrfs_free_extent_map(em);
> +               ret =3D -EAGAIN;
> +               goto unlock_err;
> +       }
> +
>         if (write) {
>                 ret =3D btrfs_get_blocks_direct_write(&em, inode, dio_dat=
a,
>                                                     start, &len, flags);
> @@ -903,12 +917,74 @@ static const struct iomap_dio_ops btrfs_dio_ops =3D=
 {
>         .bio_set                =3D &btrfs_dio_bioset,
>  };
>
> +static void btrfs_bounce_end_io(struct btrfs_bio *bbio)
> +{
> +       struct iomap_ioend *ioend =3D bbio->private;
> +       struct bio *orig_bio =3D ioend->io_bio.bi_private;
> +       const int error =3D blk_status_to_errno(bbio->bio.bi_status);
> +
> +       bio_put(&bbio->bio);
> +       iomap_bounce_read_end_io(ioend, orig_bio, error);
> +}
> +
> +/*
> + * The bounce bio from iomap is not a btrfs_bio, so submit a btrfs_bio s=
haring
> + * the same folios for the csum verification and repair.
> + */
> +static void btrfs_bounce_submit_ioend(struct iomap_ioend *ioend)
> +{
> +       struct btrfs_bio *bbio;
> +
> +       bbio =3D btrfs_bio_alloc_clone(&ioend->io_bio, BTRFS_I(ioend->io_=
inode),
> +                                    ioend->io_offset, btrfs_bounce_end_i=
o, ioend);
> +       btrfs_submit_bbio(bbio, 0);
> +}
> +
> +static void btrfs_dio_read_bounce_end_io(struct bio *bio)
> +{
> +       struct iomap_ioend *ioend =3D iomap_ioend_from_bio(bio);
> +       struct btrfs_inode *inode =3D BTRFS_I(ioend->io_inode);
> +
> +       if (bio->bi_status) {

We can have an unlikely() here.

> +               btrfs_warn(inode->root->fs_info,
> +               "direct IO failed ino %llu op 0x%0x offset %#llx len %zu =
err no %d",

We could add "read" to make it clear it's a read operation:  "direct
IO read failed...."

Either way, it looks good:

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> +                          btrfs_ino(inode), bio->bi_opf, ioend->io_offse=
t,
> +                          ioend->io_size, bio->bi_status);
> +       }
> +       btrfs_unlock_dio_extent(&inode->io_tree, ioend->io_offset,
> +                               ioend->io_offset + ioend->io_size - 1, NU=
LL);
> +       iomap_dio_bio_end_io(bio);
> +}
> +
> +static void btrfs_dio_read_bounce_submit_io(const struct iomap_iter *ite=
r, struct bio *bio,
> +                                           loff_t file_offset)
> +{
> +       struct iomap_ioend *ioend =3D iomap_init_ioend(iter->inode, bio, =
file_offset,
> +                                                    IOMAP_IOEND_DIRECT);
> +       unsigned int nofs_flag;
> +
> +       bio->bi_end_io =3D btrfs_dio_read_bounce_end_io;
> +       nofs_flag =3D memalloc_nofs_save();
> +       iomap_bounce_read(ioend, inode_to_fs_info(iter->inode)->sectorsiz=
e,
> +                         btrfs_bounce_submit_ioend);
> +       memalloc_nofs_restore(nofs_flag);
> +}
> +
> +static const struct iomap_dio_ops btrfs_dio_read_bounce_ops =3D {
> +       .submit_io              =3D btrfs_dio_read_bounce_submit_io,
> +       .bio_set                =3D &iomap_ioend_bioset,
> +};
> +
>  static ssize_t btrfs_dio_read(struct kiocb *iocb, struct iov_iter *iter,
>                               size_t done_before)
>  {
>         struct btrfs_dio_data data =3D { 0 };
> +       const struct iomap_dio_ops *dops =3D &btrfs_dio_ops;
>
> -       return iomap_dio_rw(iocb, iter, btrfs_dio_iomap_next, &btrfs_dio_=
ops,
> +       if (need_read_bounce(BTRFS_I(file_inode(iocb->ki_filp))))
> +               dops =3D &btrfs_dio_read_bounce_ops;
> +
> +       return iomap_dio_rw(iocb, iter, btrfs_dio_iomap_next, dops,
>                             IOMAP_DIO_PARTIAL | IOMAP_DIO_FSBLOCK_ALIGNED=
, &data, done_before);
>  }
>
> --
> 2.56.1
>
>
