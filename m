Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796641805;
	b=czDDlpsvsFEKCo4LIZT74YeInuGbsH3JoiuiUD/lQ8tNFZYJrQy1NzrO6xDAiLhnxNLj
	 F7V7Ir5aNIhQ+C4nXxvvfTRvs4FkJR9e2gdrPLXHUI9vFAs8wYjt5NHNAr2ui2eN7rK48
	 gGFK2B0RzsEPhT+4rS0dYouE1LWv4pT6Vp/08CispQtqah5q3pBndjLpI+AHsO4NeqYEJ
	 leDpYL8/ADC2mgarvKywRvYfo6IlC6LHJDJJgdTk0FNSaL2uQXACm0Di1/Q/cLN0zwTLF
	 w5ZFrMg5WKDncBic/t2t20SqFuRrbjITAcBa/NdCS6WVSd2/ghYBs7tvxWaP5sYcNlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x/EZYbITHQn6rOJ1J3X1u/92+zQpfQdYcpft9Y1+BNw=;
	b=b7Qr1bXdmuYQ8O9zjqfnp2HCm4kbYcIE9CzN6c+a/me9cwhEEZVtnI36tvRCVt05WR60
	 93GKVfajl65dbPAye/be58RmQGHF34jAzr8EDcwMUDJLs8mvDMlWd0uZilevGaXLeOpyC
	 awwa5BwrUw6jtkw9TbyMJhJNqBv+E6fWLD7PKGQ1qAY1uzsfVBtQyVvUw89MouUEfZzX1
	 P6rlXygQXDpjFUp3UDapH67zB8deAwBDjRw3VyiLW0uydw3WEKRa+tN7ybtUW6swPJl8f
	 Xyj3HeGf9NPv6tf/WwUArAjZ97KTOUZOBIjl01XsumP/dqcURfAr58XRI18jHKGcPDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pp52PMrX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3B8606A324
	for <linux-sctp@vger.kernel.org>; Mon,  7 Dec 2026 11:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3B8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pp52PMrX
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c554563b826so233177466b.1
        for <linux-sctp@vger.kernel.org>; Mon, 07 Dec 2026 03:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796641803; cv=none;
        d=google.com; s=arc-20260327;
        b=lnOj0QZe667+h2JGh1xkSjulilvy/SNBconocFseCOVUh8t4pfF8Mybencse7FbbKe
         V+iSaVv8iPVTpP8uX2LtZ0/lBDPcoCSjvbEB4eqJwIY9gOb0G5QlAUsD3yuBdQZmoQ+E
         FcxsIW+GDrjaG3r4hL24L+s+DEMDUvtCEsMaICGNd3V5Fwj25kpXKuRaCLGqdhkR+552
         4QYXXuFnLHRF+x4SOHb5NUipaue8zqjIdNZOjrHoP1PaZoyIOMWR/H+7V+MbLuaPWNiI
         aimsBAlVdjyOZdA2AqYwyu/TUbhKoS860WUk7dSrvY31jsgJbSfiQG8PGf7XIT186UoH
         STWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x/EZYbITHQn6rOJ1J3X1u/92+zQpfQdYcpft9Y1+BNw=;
        fh=VhoG0pxKntNz9n+qLeXR0pju0jQ9M0eLzuzbkCz0QVo=;
        b=YJa6r9jbV/6tkxc3QuZHaXusQQjR0d/kI1JBVYGXpH3/Hd/nJ/0txH+Ntht48RPzsx
         npsq4DKzbf2woQPpSvn7J8VeER/Wn5CGpa3bEGwWUtc8PB+kY5PvW1fnYgvCoyPNC31F
         SY4oLHR5acxMc247bXnv3TGuIWPDv8UTAaQ/R31jzrjT5MFPpNAQNH3rJtnOfbqyLwul
         NJOoebxjNhXZGAE1shRPLDq3bOI99QiF56QPNP7efWcI6cpTfRqRDfEYHeofXJJH/v9e
         VfnQ3ibFRlDk0w94fICWmtO5xLRMGDy5fmHYscGpMf6R+uh+T30FokJHb7QL9To0ywQY
         yyXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796641803; x=1797246603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x/EZYbITHQn6rOJ1J3X1u/92+zQpfQdYcpft9Y1+BNw=;
        b=Pp52PMrX2dt6V0ziFALszz29PsHbQjJgrBEYF8+quwsTgDugwEFUn5lhBoe7JdQ0Ve
         uzRsdfaAZTEefBvh5j5N9Q3mgUUyQc6RB3atZOLvWaVz5xWsU/9MIozC4dKXYGI27KpK
         4swHo1jhOYkZEVB0E1fP+QBJ8Ukx+JW5m30DpJ2wxgPFW9PUpUTcSn/r7eGIxr9nNaB5
         KqP1s3YfsGbPrnwLGfwoJJDsr9ItdJyoiKq1qUkoNxwaAgmCFgnVPNGnQpJ254KAwN6P
         REXcqyh9sOQMwy/ZOI8nNON56W3yTtiEgoQJ8Io1/vnnnHsX4Z8YHx51awwvsbRbqHet
         6+SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641803; x=1797246603;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/EZYbITHQn6rOJ1J3X1u/92+zQpfQdYcpft9Y1+BNw=;
        b=vJimvmi2m9Q97lr9vss1Rc1ORRzxMl5jLG4ECT2k3uXzje6QQlJwkt8LTWMyxtzkAO
         5BNj0fNgc4QKam/ZpM9YPk63A1QAXCfA+1pKzDHotwzlowqzxDXE282t5XCIheC9kstA
         NRsEyiShta219oqk188/N0z+RGaJ3SJ4Wv2nT5c24ZBKdvz2WpWWEArOBAcfnJ6M8lOW
         QilLFUITgjik6+9a4ZHNeXOcC4089e2CKKr5/vAACTW4UuDU5a5L/Gon4cfDs/I4DReX
         hauW48LcLi+fY38IoXK01l+mdBtvuSVvMTrKJwt/Zcv+5mgX6H9xP3zcASlVcFPI4hDC
         nlQQ==
X-Forwarded-Encrypted: i=1; AL+hErE8CBYbNIiLS6hmDiA0uealvYFxfLdBqN8/61rN7qSD6I8HtxTnh6MjeaIM63qsdXzcY52EASN+Ve7v@vger.kernel.org
X-Gm-Message-State: APuU4Z+mJBHKJrpl+2rvu64831Qrq44FuCcgnFx5TtcKVLCuu/xwddMU
	r8ve5rgGQXo/Y6jG5PdHSFyob4gtriptI+v8sWM2yrqcNZrU8R8+Llc1EKM1gEoJr5PUSxbSdXJ
	wf6rOz+5RMEPE15KU5AqVEMNeV7rtAOw=
X-Gm-Gg: AZFdTZdi8VY60i3rT0MdofHorBLgOn9N/D6+mscMGs+81kxeMiw8g2eZcr/CL1PoYHF
	RbhTMcgXl7kwbQXBnsVSN8OMLKFN2bHPuNSOU5dkIlFXbjBFZtB+aXVLhg+GMek2nC4f4o5dm4x
	tmSecUqm7NEFb4iViLU7aYlnqsVDs2KOKBGZuGXap1QpzDfP+dUL3dsynLuTyVIiMSuCuWAHRCY
	h1gVqrfHiazur6CVgVzALaq2yNEK+7LdeFPCGc86RwBeG5VBr7t5w/4iWIwvQOYVBP9iFneIADY
	TbuZoOWRvR+WqfNIuzYN1/VfcArVvSxbPYcgFArD/XFyYhQFIjFPsjUxURjFrDc4hn3Aukfi2fN
	ZScJ5pyTHNiRb/MFQtogZDS4wxNU+mXcbMpFN12fhMSJKy+4LJSx8TL/rS3rbmw6qzzVLGNBSVr
	553zddAh+tyLn1yOY=
X-Received: by 2002:a17:907:944d:b0:c55:27b1:2dfd with SMTP id
 a640c23a62f3a-c5527b1325amr341768066b.15.1796641802570; Mon, 07 Dec 2026
 03:10:02 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205172057.53933-2-bestswngs@gmail.com> <CAAVpQUDV5kNyQbcQk2RsOeR5h8xJiQMo0yEdU-2cvXpoaKxcsQ@mail.gmail.com>
In-Reply-To: <CAAVpQUDV5kNyQbcQk2RsOeR5h8xJiQMo0yEdU-2cvXpoaKxcsQ@mail.gmail.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 7 Dec 2026 19:09:25 +0800
X-Gm-Features: Aa3M54psPZ9Xq-SXfnPea0Ns1_WQVAegqq5I8Xgv4wnEEiEzAYjKhY0v-Mu3r64
Message-ID: <CANgPUi0EoeBv7tukRpp6P6vMtU5Os5f20+TAWneQXM1ftu3NHw@mail.gmail.com>
Subject: Re: [PATCH net v2] net: init sk_refcnt, sk_state, sk_bpf_storage on clone
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Xin Long <lucien.xin@gmail.com>, netdev@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-sctp@vger.kernel.org, bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Kuniyuki Iwashima <kuniyu@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=887=E6=
=97=A5=E5=91=A8=E4=B8=80 12:25=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat, Dec 5, 2026 at 9:21=E2=80=AFAM Weiming Shi <bestswngs@gmail.com> =
wrote:
> >
> > sk_clone() allocates newsk via sk_prot_alloc() without __GFP_ZERO. With
> > init_on_alloc off, sk_refcnt, sk_state, and sk_bpf_storage are
> > uninitialized in security_sk_alloc(). sock_copy() skips sk_refcnt and
> > calls security_sk_clone() while newsk is still half-initialized and
> > newsk->sk_bpf_storage still points to the parent's storage. Early BPF
> > hooks can call bpf_sk_storage_get() on newsk. It shifts by sk_state in
> > sk_fullsock(), dereferences sk_bpf_storage, and calls
> > refcount_inc_not_zero(&newsk->sk_refcnt). Uninitialized sk_refcnt can
> > cause early free after sk_clone() sets it to 2, or refcount saturation
> > and underflow in sock_put():
> >
> >   refcount_t: underflow; use-after-free.
> >   kernel BUG at lib/refcount.c:37!
> >   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> >   RIP: 0010:refcount_warn_saturate (lib/refcount.c:37)
> >   Call Trace:
> >    <IRQ>
> >    bpf_sk_storage_get_tracing (net/core/bpf_sk_storage.c:261)
> >    bpf_prog_f686ef25e9cfe862_skst_fe+0x83/0xd3
> >    bpf_trampoline_6442635922+0x4c/0xb4
> >    sk_filter_charge (net/core/filter.c:1255)
> >    sk_clone (net/core/sock.c:2594)
> >    inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
> >    tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
> >    tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
> >    tcp_check_req (net/ipv4/tcp_minisocks.c:934)
> >    tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2173)
> >   Kernel panic - not syncing: Fatal exception
> >
> > Initialize sk_refcnt, sk_state, and sk_bpf_storage in sk_prot_alloc()
> > when __GFP_ZERO is not set. Remove the conditional refcount_set() in
> > bpf_sk_storage_clone().  Move security_sk_clone() out of sock_copy() to
> > after the clone is initialized and before it is exposed: before
> > security_inet_csk_clone() in inet_csk_clone_lock() and
> > mptcp_sk_clone_init(), and before sctp_sock_migrate() in
> > sctp_clone_sock().
> >
> > Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM prog=
rams")
> > Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> > Assisted-by: LLM
>
> This tag is obsolete.

Will remove it in v3.

>
>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
> > v2:
> >   - Move security_sk_clone() out of sock_copy() into inet_csk_clone_loc=
k(),
> >     mptcp_sk_clone_init(), and sctp_clone_sock() (Kuniyuki Iwashima). P=
lace
> >     it before sctp_sock_migrate() in sctp_clone_sock(), since migration
> >     already exposes and unlocks newsk via assoc->base.sk.
> >   - Document the caller requirement in sk_clone().
> > v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswngs@g=
mail.com/
> >
> >  include/net/bpf_sk_storage.h    |  7 +++++++
> >  net/core/bpf_sk_storage.c       |  7 -------
> >  net/core/sock.c                 | 12 ++++++++----
> >  net/ipv4/inet_connection_sock.c |  1 +
> >  net/mptcp/protocol.c            |  1 +
> >  net/sctp/socket.c               |  2 ++
> >  6 files changed, 19 insertions(+), 11 deletions(-)
> >
> > diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.=
h
> > index 2926f1f00d65..6435c319ef11 100644
> > --- a/include/net/bpf_sk_storage.h
> > +++ b/include/net/bpf_sk_storage.h
> > @@ -29,6 +29,10 @@ struct sk_buff;
> >  struct nlattr;
> >
> >  #ifdef CONFIG_BPF_SYSCALL
> > +static inline void bpf_sk_storage_init(struct sock *sk)
> > +{
> > +       RCU_INIT_POINTER(sk->sk_bpf_storage, NULL);
> > +}
> >  int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
> >  struct bpf_sk_storage_diag *
> >  bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
> > @@ -38,6 +42,9 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_dia=
g *diag,
> >                             int stg_array_type,
> >                             unsigned int *res_diag_size);
> >  #else
> > +static inline void bpf_sk_storage_init(struct sock *sk)
> > +{
> > +}
> >  static inline int bpf_sk_storage_clone(const struct sock *sk,
> >                                        struct sock *newsk)
> >  {
> > diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> > index 1c59300af05c..02203b89e16e 100644
> > --- a/net/core/bpf_sk_storage.c
> > +++ b/net/core/bpf_sk_storage.c
> > @@ -164,13 +164,6 @@ int bpf_sk_storage_clone(const struct sock *sk, st=
ruct sock *newsk)
> >         if (!sk_storage || hlist_empty(&sk_storage->list))
> >                 goto out;
> >
> > -       /*
> > -        * The maps lead to newsk as soon as an element is linked, but
> > -        * sk_clone() sets sk_refcnt only later.  Until then it holds w=
hatever
> > -        * the slab object held before: no reference can be had yet.
> > -        */
> > -       refcount_set(&newsk->sk_refcnt, 0);
> > -
> >         hlist_for_each_entry_rcu(selem, &sk_storage->list, snode) {
> >                 struct bpf_local_storage_elem *copy_selem;
> >                 struct bpf_local_storage_map *smap;
>
> Why are these churn still needed ?

Sorry, I forgot to explain this in the commit message.

bpf_sk_storage_init() was only to avoid #ifdef CONFIG_BPF_SYSCALL in
sk_prot_alloc(), and zeroing sk_refcnt in sk_prot_alloc() made this
refcount_set() redundant. I can drop the bpf_sk_storage.{h,c} changes in
v3 and use #ifdef in sk_prot_alloc() instead.

>
>
> > diff --git a/net/core/sock.c b/net/core/sock.c
> > index 5675053625e6..a4c0075aa4c4 100644
> > --- a/net/core/sock.c
> > +++ b/net/core/sock.c
> > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const str=
uct sock *osk)
> >
> >  #ifdef CONFIG_SECURITY_NETWORK
> >         nsk->sk_security =3D sptr;
> > -       security_sk_clone(osk, nsk);
> >  #endif
> >  }
> >
> > @@ -2283,6 +2282,11 @@ static struct sock *sk_prot_alloc(struct proto *=
prot, gfp_t priority,
> >                 sk =3D kmalloc(prot->obj_size, priority);
> >
> >         if (sk !=3D NULL) {
> > +               if (!(priority & __GFP_ZERO)) {
> > +                       refcount_set(&sk->sk_refcnt, 0);
> > +                       WRITE_ONCE(sk->sk_state, 0);
> > +                       bpf_sk_storage_init(sk);
> > +               }
>
> Same.

I tested a kernel with only security_sk_clone() moved and
init_on_alloc=3D0. security_sk_alloc() right below still runs before
sock_copy(), so an lsm/sk_alloc_security prog calling
bpf_sk_storage_get() hits uninitialized sk_state/sk_refcnt/sk_bpf_storage,
or a dangling sk_bpf_storage on a recycled tcp_sock:

  BUG: KASAN: slab-use-after-free in bpf_sk_storage_get+0x5ae/0x690
  Call Trace:
    <IRQ>
    bpf_sk_storage_get+0x5ae/0x690
    bpf_prog_1d4816f59791fee8_check_sk_alloc+0x43/0x60
    bpf_trampoline_6442564797+0x65/0xfd
    security_sk_alloc+0x168/0x230
    sk_prot_alloc+0x122/0x280
    sk_clone+0x81/0x1800
    inet_csk_clone_lock+0x37/0x7b0

Also in sk_clone(), sk_filter_charge() runs before
bpf_sk_storage_clone(), where 22f100bd0134 zeroes newsk->sk_refcnt only
if the parent has sk_storage. Our fentry/sk_filter_charge reproducer
still panics on refcount underflow unless sk_refcnt is zeroed earlier.

>
>
> >                 if (security_sk_alloc(sk, family, priority))
> >                         goto out_free;
> >
> > @@ -2507,6 +2511,8 @@ static void sk_init_common(struct sock *sk)
> >   *
> >   * If @lock is true, the clone is locked by bh_lock_sock(), and
> >   * caller must unlock socket even in error path by bh_unlock_sock().
> > + * Caller must call security_sk_clone() once the clone is initialized
> > + * and before exposing it to concurrent readers.
> >   */
>
> No need to add doc.

Ok, will drop it in v3

Thanks,
Weiming
