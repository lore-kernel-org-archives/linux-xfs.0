Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201002;
	b=l+af4AJOZvOxdp4dUicxNkS/8fUFn9NJhWWipm6sFRdrsM2W6mYl4PsHBZ5iD2CcENP/
	 pXk5Rj3OF8sv8tHZGhEMAUFrNBHZ29ygXiEdbW9cgoH+I7SGQ/Z4EQ2uqFNCNM1AC92A9
	 mwW+J5LsPMsIumbWTgaLfHdek/TE0TLyYG8aK0rlH8tQeCRSF1Caf++1SnGSDNSJbs3Fz
	 8KgSE6ROGbZdWxeB5KJFpyUJF6loOZGZX7gg03Z7rY+NY5VeDXRo9Ve+KiSrUuC63tks5
	 NaT0GyIyFqzOzydqucNIrMYcsYqu5Nb22/0LsYYg/1LjGhqKkv+gd1KujMqHIN5VhWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201002;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:To:From:In-Reply-To:
	 References:X-Lms-Return-Path:Content-Transfer-Encoding:Cc:Subject:
	 Mime-Version:Content-Type;
	bh=XZAJ0H+BXu1J/JTQ99yoaBjILPRrIycp19nH/D10ZW8=;
	b=RD1/WKf0ZPXKF1TdxVknfNbau2wPcB5sud0cBoI/teS1qkFIuKynVkJ41n2/DRzKxXLM
	 Nw7jhaWOt6jBemhHda6AYFzr46L0cd/V5kNNo2lSpiJH6pCneOZV/Q32HpJ7f6GxHHKrM
	 Qt8Hu9FLfRcyZwJtR99nX9l4b2Qp+HdETzo0MxpN4fn2fblVYH4ycFYnOkQ2AO3cJcEQf
	 dO9QZXof7U7Z+KaEYDWPX7k6d4KD38n/erW8HgqYduC/HBR4spQmP5vJs55P06pkHwIoK
	 J3MfSx37WEMeKXRcn9nDuwYs9buD+F6MRMlr/jAYjrgh8oIntoh8/7N/Sq9GuRDlduQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ONLJxVVi;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8F0606A323
	for <linux-xfs@vger.kernel.org>; Wed,  2 Dec 2026 08:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B8F0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ONLJxVVi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796200996; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XZAJ0H+BXu1J/JTQ99yoaBjILPRrIycp19nH/D10ZW8=;
 b=ONLJxVViLRr/YT7LdM7RhujhYDtzn3Nj/mC6DL6iyNuHYJgsMLl9XNgQdnbzNR5aJcSArj
 CMbfS7JnCpks1X9WiQKNlUVKsq2BbU9pCo3eu8pmZqmfAm6PZ21g49xEKVvCFcHFkfWXQT
 g1WS7iLeSefO2p+MJAAsi2th5vCg75wjG33t1ZIEupniOYJM6ZwSeq/mg+WnEQLTLmXWys
 UybwvJ0WoBBCxU9tqvb1JxsPvGPmunE8/vqLy6UrCtLrlKwrQM42RLOr9uLB2r9dGcZDOG
 mDyBqlE9xkdc/ch4z7eUaaKYC1ivVwgtQvw0lBvJHTeGsvQCl/Cs5ZhsnbHQ/g==
Date: Wed, 02 Dec 2026 16:43:10 +0800
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.6411db7e.7bf6.49d3.9023.f6a26a2e93f0@bytedance.com>
To: "Christoph Hellwig" <hch@lst.de>
From: "changfengnan" <changfengnan@bytedance.com>
In-Reply-To: <20261202082008.GA5166@lst.de>
References: <20261201034922.203226-1-changfengnan@bytedance.com> <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner> <0afaa2fd-95d8-4b83-b863-bce2cc267ac4@bytedance.com> <84dd8106-5b90-4245-a44c-59375382e54f@bytedance.com>
	<20261202082008.GA5166@lst.de>
X-Lms-Return-Path: <lba+16b0fda21+ec1db6+vger.kernel.org+changfengnan@bytedance.com>
Content-Transfer-Encoding: quoted-printable
Cc: "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, "Darrick J . Wong" <djwong@kernel.org>, 
	<linux-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, 
	<linux-ext4@vger.kernel.org>, <tom.leiming@gmail.com>, 
	"John Garry" <john.garry@linux.dev>
Subject: Re: [PATCH] iomap: disable I/O polling when direct I/O must wait
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8


> From: "Christoph Hellwig"<hch@lst.de>
> Date:=C2=A0 Wed, Dec 2, 2026, 16:20
> Subject:=C2=A0 Re: [PATCH] iomap: disable I/O polling when direct I/O mus=
t wait
> To: "Fengnan"<changfengnan@bytedance.com>
> Cc: "Christian Brauner"<brauner@kernel.org>, "Christoph Hellwig"<hch@lst.=
de>, "Darrick J . Wong"<djwong@kernel.org>, <linux-xfs@vger.kernel.org>, <l=
inux-fsdevel@vger.kernel.org>, <linux-ext4@vger.kernel.org>, <tom.leiming@g=
mail.com>, "John Garry"<john.garry@linux.dev>
> On Wed, Dec 02, 2026 at 03:53:14PM +0800, Fengnan wrote:
> > diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> > --- a/fs/iomap/direct-io.c
> > +++ b/fs/iomap/direct-io.c
> > @@ -68,8 +68,14 @@ static void iomap_dio_submit_bio(const struct iomap_=
iter *iter,
> > =C2=A0
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0atomic_inc(&dio->ref);
> > =C2=A0
> > - =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Sync dio can't be polled reliably */
> > - =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((iocb->ki_flags & IOCB_HIPRI) && !is_s=
ync_kiocb(iocb)) {
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0/*
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Only poll a bio that starts at the begi=
nning of the request and
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 * carries all of it, and only if the dio =
does not wait for completion.
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Once that bio is submitted the iteratio=
n is done, so a short I/O
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 * can't make __iomap_dio_rw() wait for it=
 later.
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((iocb->ki_flags & IOCB_HIPRI) && !dio-=
>wait_for_completion &&
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pos =3D=3D iocb->ki_pos && b=
io->bi_iter.bi_size =3D=3D iter->len) {
>=C2=A0
> iomap_dio_bio_iter_one already has some of this just before the call
> to iomap_dio_submit_bio, and iomap_dio_bio_iter_one already has a
> slightly different check for a bio that covers the whole range for
> atomics a little bit above, which seems to miss pos check.
>=C2=A0
> Maybe consolidate the entire logic there, something like this (untested):

Moving this code into `iomap_dio_bio_iter_one()` seems much cleaner,=C2=A0 =
I'll
try to use=C2=A0 this way.

sashiko-bot also report a real problem, I'll fix it in V2.

Thanks.

>=C2=A0
> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index d7105b5dba7d..750c2a445282 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -64,16 +64,8 @@ static struct bio *iomap_dio_alloc_bio(const struct io=
map_iter *iter,
> =C2=A0static void iomap_dio_submit_bio(const struct iomap_iter *iter,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct ioma=
p_dio *dio, struct bio *bio, loff_t pos)
> =C2=A0{
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0struct kiocb *iocb =3D dio->iocb;
> -
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0atomic_inc(&dio->ref);
> =C2=A0
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Sync dio can't be polled reliably */
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((iocb->ki_flags & IOCB_HIPRI) && !is_syn=
c_kiocb(iocb)) {
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bio->bi_opf |=3D=
 REQ_POLLED;
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0WRITE_ONCE(iocb-=
>private, bio);
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> -
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dio->dops && dio->dops->submit_io) =
{
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->dops->=
submit_io(iter, bio, pos);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;
> @@ -342,6 +334,7 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_it=
er *iter,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct ioma=
p_dio *dio, loff_t pos, unsigned int alignment,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0blk_opf_t o=
p)
> =C2=A0{
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0struct kiocb *iocb =3D dio->iocb;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int maxsize =3D iomap_max_bio_=
size(&iter->iomap);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int nr_vecs;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct bio *bio;
> @@ -356,7 +349,7 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_it=
er *iter,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fscrypt_set_bio_crypt_ctx(bio, iter->in=
ode, pos, GFP_KERNEL);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bio->bi_iter.bi_sector =3D iomap_sector=
(&iter->iomap, pos);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bio->bi_write_hint =3D iter->inode->i_w=
rite_hint;
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0bio->bi_ioprio =3D dio->iocb->ki_ioprio;
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0bio->bi_ioprio =3D iocb->ki_ioprio;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bio->bi_private =3D dio;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bio->bi_end_io =3D iomap_dio_bio_end_io=
;
> =C2=A0
> @@ -368,15 +361,26 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_=
iter *iter,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bdev_dma_alignment(bio->bi_bde=
v), alignment - 1);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (unlikely(ret))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto out_pu=
t_bio;
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D bio->bi_iter.bi_size;
> =C2=A0
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0/*
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 * An atomic write bio must cover the comple=
te length. =C2=A0If it doesn't,
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 * error out.
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((op & REQ_ATOMIC) && WARN_ON_ONCE(ret !=
=3D iomap_length(iter))) {
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D -EINVAL;
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto out_bio_rel=
ease_pages;
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0if (pos =3D=3D iocb->ki_pos && bio->bi_iter.=
bi_size =3D=3D iomap_length(iter)) {
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Only async bi=
os can be polled, and polling is only supported
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * for single bi=
o per kiocb.
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((iocb->ki_fl=
ags & IOCB_HIPRI) &&
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0!d=
io->wait_for_completion) {
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0bio->bi_opf |=3D REQ_POLLED;
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0WRITE_ONCE(iocb->private, bio);
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0} else {
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * An atomic wri=
te bio must cover the complete length. =C2=A0If it
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * doesn't, erro=
r out.
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (WARN_ON_ONCE=
(op & REQ_ATOMIC)) {
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0ret =3D -EINVAL;
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0goto out_bio_release_pages;
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> =C2=A0
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dio->flags & IOMAP_DIO_WRITE)
> @@ -385,11 +389,7 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_i=
ter *iter,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 !(dio->fla=
gs & IOMAP_DIO_BOUNCE))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bio_set_pag=
es_dirty(bio);
> =C2=A0
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0/*
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 * We can only poll for single bio I/Os.
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0if (iov_iter_count(dio->submit.iter))
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->iocb->ki_fl=
ags &=3D ~IOCB_HIPRI;
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D bio->bi_iter.bi_size;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iomap_dio_submit_bio(iter, dio, bio, po=
s);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return ret;
>=C2=A0
