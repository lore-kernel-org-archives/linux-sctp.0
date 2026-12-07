Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648611;
	b=xBKTMbcKVSvPDyIcOOpmhGBfS1MiE8Affns0y0ecq9TycixETWdrIB5qeLbuA7JJjGRy
	 aICQTrXMwwwPIJUwtU6OnaLpQWVWxKAFEoCsZngTkBeBe41CSiZm5J5PRqjxG9wm5mEqe
	 KauJjX46i3EIY2ckJnpnPJF1i04LWPluI/K3Ma7CEY3/+R5fwkkujALhxV4Vh0I6G2nS6
	 KIxMBqhWTJ5fwPWy24r0fRlwETfINVAeJrDWjqQ61+DNmc74b6rppzwPxLcvxctoZCI+y
	 GEjAdvja5+spguxDTEEdlHwgae7OaPAFMYZRpvRK9ED8TPiZ4pI/yY7vvyHch54NbZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HnVxqopRxtuuADY1J6l51OssH6AFiKpRpQIg4IjUkdQ=;
	b=CZsK/FnW+aTBkmTkxnBOf4Lau4A9qBqPhRH8PXS7QHwfQWwQUnCdZD2cXozyyvGBlV3c
	 y5SWRIg4u/zwVxUm96IonPr/uUBvJdi5KQ78rMC6zhyVo/E8BXX7dtkflwEjCb/AswuAb
	 wyHOIas6I/9iwnbf0GqM9i6YQ0o8+q6kRco5VPHZV7EC866Jlm+Pf+QJoMJAH1IS8bl/c
	 5kkwNPQv22b7+CvMIrWqfpOFjPH6zRy+6zRpU3lLIBe6DK6NwQYRcToH4oa7gqACMidUb
	 wjMugaN2Ocr8LSvyt3flcrKLS3CtjADf93rn3JoTyF757nl5YfYLDErPHETaMf2K7iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qHP0hzkT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF843606A322
	for <linux-sctp@vger.kernel.org>; Mon,  7 Dec 2026 13:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF843606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qHP0hzkT
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so3905428c88.1
        for <linux-sctp@vger.kernel.org>; Mon, 07 Dec 2026 05:03:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796648609; cv=none;
        d=google.com; s=arc-20260327;
        b=tCQkARkAjWyZM/X/rtYVmbC3BiCA9dpbeWMtN3Zar62CfWGUer92t8ViJjJBaR778B
         uDJTPSzKLD1sgIfAlfWIqIEemVkN927U9A+0h9ccflmIZBG+emQNSGeWIx3s9U4YfeyL
         FJw9BafngC7MlGsfDYEXMgD/5Ewuw2HaLahnQnBdL2zMNEDSY36xvULTFcvuYYFSRUBL
         1onEsvEqutDhny1XTZ0hXcc5lJ7vaL54+bIb97fJKFYx7u4MoFf+VwGbkfMODqIwyDFq
         uc9rTdHCf4x+jDyZOxYfb5PTwWqZgro82fzZgap5YbSAanI4CDXCmI9A5JQvHRGaNMv/
         tQag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HnVxqopRxtuuADY1J6l51OssH6AFiKpRpQIg4IjUkdQ=;
        fh=gkhVcB71Vkg13AzbYC4cQ8g1Yea6bLr99Gie95mhlKA=;
        b=oYCcgJ3nWFMl04qjNUHaf78HMHjoaCEUX/Hdyg86jg5WrPxL4bgxFgqiy4d+u3K7J0
         2nXs4yk5wm3c5Skmf8hBaERCkliswapWXRaaXo00DQSg9jcrxhB/1KSNJRaNHIAr3JhI
         Lo5DxGKeuqHvewdp/vytAcrXp9rqHa+dy/nnzFAzZLd+E8HvFRJnwSOsOlLyr4HEFCGM
         yC++Pclq6+2oLuoD/vfipdwxhu3gDgZ9/wZhD0T8IfhEbp3HHOYf4aEPxf3tlsl6Nu+i
         2CeC3on3HfcSed7+MJvFG6nFccaV4PKg2fZDeQ8LiSc1PKKY8OllJOvEOc9r8AiHV/wL
         MHyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796648609; x=1797253409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HnVxqopRxtuuADY1J6l51OssH6AFiKpRpQIg4IjUkdQ=;
        b=qHP0hzkTe5/wpsPjR/OZWeVUcvBXObtoM/oj6yWd0GuRDnceo1g4LBbtRLpWfC8QCr
         K78DB2Z8t1WgM5nSbmpxa253lclidgkAxzjDsarkiXrqIbYevuo1wh3xp0OlmiTdsMLf
         K0RkE0P+f5S+vLjA0u/pvQDTKDqLGVfLS12z2RmZJiSlNJRhigdbscvU56R8q3hCcaPO
         FXPe5ZShsOCTU5JHK4SbqYqN3HEAOBHmTbrGGBnPrib3pVjKnFa/VR8qPQEUJSdW9YaV
         ZUf5tiCq93yWcGYngAVT3CpGquP8sqv5sab++TrGXuU5A1Nx2202GlaNebyC60hHfMAR
         Yxdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648609; x=1797253409;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HnVxqopRxtuuADY1J6l51OssH6AFiKpRpQIg4IjUkdQ=;
        b=D91FN3B/phtb+RpSi64e8Clm4KM7F+IlPY5cONjWHdZOxNmQS+wdmQookGLDECc9hv
         7GuhhfkdacJMm8ue5vIQCyxGb/3Iz53AqQWmwrk6rXHLe1AhLJa3OkYKHX7Fit/fbDQq
         GFy8nEh5S7noq0/FvAeXzdirGq1SE8YR1Avjr6mYoaNlHISBmQm69OPCcnI89J5C9d0x
         h8PwR8YHtgqEJIuPMV+4TwWZ7bl2g0D8V/hFQL5LrAzikODareCLbnABornbspN46pX+
         KSV81gMz9Er5d/+PeoJiqilOiSyV/X5F386YNPH7mTCtoJQnhq5RDVgWCSyqu1YcKh2l
         peSw==
X-Forwarded-Encrypted: i=1; AL+hErFpzpYq7QMi0Zwvs8RbSGNOJnPByQt95cvInkGQWWKvwc0NziWUjs74/SqYpfntbhf+mqIouN8GwJvZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8X6k9rn92RQsBC0wSIv62r/VwdNdHeVRa14rxHw9hh7LcqvOdC
	+8HynwaCWNMoL1EaHga/qjna+ru0qtoeFt68P6ZRHZVQGpbhPj54ypr5VHgtzW/Zu6GkowzXN5k
	DgfNKHM33b6ZMUE+dDZgTXEkENVOsRMcgXI3QrITI
X-Gm-Gg: AZFdTZeyLwlicUC3TEZkLx9FTRySh+4lSvrcSACrVb6xzkmbQOlUKmqAPqdIy5pZndA
	QFwiw8hPYqN8m6XkHI4Rw3o0Sp2n0zBxiXhBjI+OlIqTZeFG4XNu7zOQa0+l6uMVNOuOHkdK/X2
	vqhtKW6GelczFmFqF0dfXAYBOKzjo0gjtmmEguou3G/d55xu0mZV3cXTNR20PUi87+DH1QFie0G
	XnBb1mTIzh+o/3TTLyys5yNjjajRPj1A2TxzI/Qxxdmb55B6NtCl+u5vbtj1CDG2D5D+7YOfkDh
	2wmk9Fraysx00U+pqH2a767oBl2VLRJiI6zNTWkSStPja55UJjQIMrcZwOj/9wK2Ci8WgcAzbKy
	zIQv9ZJ9CdZ2zaV6QsTrrHTlYBItVJ2oGAkCkSMWKHsxT/tqEYe7Cs+SQIiib8yAa/Kr8MKSgKb
	kmvcHCF1DWXar6a+mLm+yXgkiQjU/0D2tk6AupHq7+DLLUXdXC
X-Received: by 2002:a05:701b:270e:b0:156:6676:d0e2 with SMTP id
 a92af1059eb24-1b5d70fb998mr9196249c88.10.1796648607310; Mon, 07 Dec 2026
 05:03:27 -0800 (PST)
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
 <CANgPUi0EoeBv7tukRpp6P6vMtU5Os5f20+TAWneQXM1ftu3NHw@mail.gmail.com>
In-Reply-To: <CANgPUi0EoeBv7tukRpp6P6vMtU5Os5f20+TAWneQXM1ftu3NHw@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Mon, 7 Dec 2026 05:03:14 -0800
X-Gm-Features: Aa3M54pPFsUeK6pEinmKhBjNA7gSIDQcQoW_2Phn6s7kSo6ZblTGO-UlbDi3CKc
Message-ID: <CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhpUkFV0=1QQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: init sk_refcnt, sk_state, sk_bpf_storage on clone
To: Weiming Shi <bestswngs@gmail.com>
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

On Mon, Dec 7, 2026 at 3:10=E2=80=AFAM Weiming Shi <bestswngs@gmail.com> wr=
ote:
>
> Kuniyuki Iwashima <kuniyu@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=887=
=E6=97=A5=E5=91=A8=E4=B8=80 12:25=E5=86=99=E9=81=93=EF=BC=9A
> >
> > On Sat, Dec 5, 2026 at 9:21=E2=80=AFAM Weiming Shi <bestswngs@gmail.com=
> wrote:
> > >
> > > sk_clone() allocates newsk via sk_prot_alloc() without __GFP_ZERO. Wi=
th
> > > init_on_alloc off, sk_refcnt, sk_state, and sk_bpf_storage are
> > > uninitialized in security_sk_alloc(). sock_copy() skips sk_refcnt and
> > > calls security_sk_clone() while newsk is still half-initialized and
> > > newsk->sk_bpf_storage still points to the parent's storage. Early BPF
> > > hooks can call bpf_sk_storage_get() on newsk. It shifts by sk_state i=
n
> > > sk_fullsock(), dereferences sk_bpf_storage, and calls
> > > refcount_inc_not_zero(&newsk->sk_refcnt). Uninitialized sk_refcnt can
> > > cause early free after sk_clone() sets it to 2, or refcount saturatio=
n
> > > and underflow in sock_put():
> > >
> > >   refcount_t: underflow; use-after-free.
> > >   kernel BUG at lib/refcount.c:37!
> > >   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> > >   RIP: 0010:refcount_warn_saturate (lib/refcount.c:37)
> > >   Call Trace:
> > >    <IRQ>
> > >    bpf_sk_storage_get_tracing (net/core/bpf_sk_storage.c:261)
> > >    bpf_prog_f686ef25e9cfe862_skst_fe+0x83/0xd3
> > >    bpf_trampoline_6442635922+0x4c/0xb4
> > >    sk_filter_charge (net/core/filter.c:1255)
> > >    sk_clone (net/core/sock.c:2594)
> > >    inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
> > >    tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
> > >    tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
> > >    tcp_check_req (net/ipv4/tcp_minisocks.c:934)
> > >    tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2173)
> > >   Kernel panic - not syncing: Fatal exception
> > >
> > > Initialize sk_refcnt, sk_state, and sk_bpf_storage in sk_prot_alloc()
> > > when __GFP_ZERO is not set. Remove the conditional refcount_set() in
> > > bpf_sk_storage_clone().  Move security_sk_clone() out of sock_copy() =
to
> > > after the clone is initialized and before it is exposed: before
> > > security_inet_csk_clone() in inet_csk_clone_lock() and
> > > mptcp_sk_clone_init(), and before sctp_sock_migrate() in
> > > sctp_clone_sock().
> > >
> > > Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM pr=
ograms")
> > > Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> > > Assisted-by: LLM
> >
> > This tag is obsolete.
>
> Will remove it in v3.
>
> >
> >
> > > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > > ---
> > > v2:
> > >   - Move security_sk_clone() out of sock_copy() into inet_csk_clone_l=
ock(),
> > >     mptcp_sk_clone_init(), and sctp_clone_sock() (Kuniyuki Iwashima).=
 Place
> > >     it before sctp_sock_migrate() in sctp_clone_sock(), since migrati=
on
> > >     already exposes and unlocks newsk via assoc->base.sk.
> > >   - Document the caller requirement in sk_clone().
> > > v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswngs=
@gmail.com/
> > >
> > >  include/net/bpf_sk_storage.h    |  7 +++++++
> > >  net/core/bpf_sk_storage.c       |  7 -------
> > >  net/core/sock.c                 | 12 ++++++++----
> > >  net/ipv4/inet_connection_sock.c |  1 +
> > >  net/mptcp/protocol.c            |  1 +
> > >  net/sctp/socket.c               |  2 ++
> > >  6 files changed, 19 insertions(+), 11 deletions(-)
> > >
> > > diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storag=
e.h
> > > index 2926f1f00d65..6435c319ef11 100644
> > > --- a/include/net/bpf_sk_storage.h
> > > +++ b/include/net/bpf_sk_storage.h
> > > @@ -29,6 +29,10 @@ struct sk_buff;
> > >  struct nlattr;
> > >
> > >  #ifdef CONFIG_BPF_SYSCALL
> > > +static inline void bpf_sk_storage_init(struct sock *sk)
> > > +{
> > > +       RCU_INIT_POINTER(sk->sk_bpf_storage, NULL);
> > > +}
> > >  int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
> > >  struct bpf_sk_storage_diag *
> > >  bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
> > > @@ -38,6 +42,9 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_d=
iag *diag,
> > >                             int stg_array_type,
> > >                             unsigned int *res_diag_size);
> > >  #else
> > > +static inline void bpf_sk_storage_init(struct sock *sk)
> > > +{
> > > +}
> > >  static inline int bpf_sk_storage_clone(const struct sock *sk,
> > >                                        struct sock *newsk)
> > >  {
> > > diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> > > index 1c59300af05c..02203b89e16e 100644
> > > --- a/net/core/bpf_sk_storage.c
> > > +++ b/net/core/bpf_sk_storage.c
> > > @@ -164,13 +164,6 @@ int bpf_sk_storage_clone(const struct sock *sk, =
struct sock *newsk)
> > >         if (!sk_storage || hlist_empty(&sk_storage->list))
> > >                 goto out;
> > >
> > > -       /*
> > > -        * The maps lead to newsk as soon as an element is linked, bu=
t
> > > -        * sk_clone() sets sk_refcnt only later.  Until then it holds=
 whatever
> > > -        * the slab object held before: no reference can be had yet.
> > > -        */
> > > -       refcount_set(&newsk->sk_refcnt, 0);
> > > -
> > >         hlist_for_each_entry_rcu(selem, &sk_storage->list, snode) {
> > >                 struct bpf_local_storage_elem *copy_selem;
> > >                 struct bpf_local_storage_map *smap;
> >
> > Why are these churn still needed ?
>
> Sorry, I forgot to explain this in the commit message.
>
> bpf_sk_storage_init() was only to avoid #ifdef CONFIG_BPF_SYSCALL in
> sk_prot_alloc(), and zeroing sk_refcnt in sk_prot_alloc() made this
> refcount_set() redundant. I can drop the bpf_sk_storage.{h,c} changes in
> v3 and use #ifdef in sk_prot_alloc() instead.
>
> >
> >
> > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > index 5675053625e6..a4c0075aa4c4 100644
> > > --- a/net/core/sock.c
> > > +++ b/net/core/sock.c
> > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const s=
truct sock *osk)
> > >
> > >  #ifdef CONFIG_SECURITY_NETWORK
> > >         nsk->sk_security =3D sptr;
> > > -       security_sk_clone(osk, nsk);
> > >  #endif
> > >  }
> > >
> > > @@ -2283,6 +2282,11 @@ static struct sock *sk_prot_alloc(struct proto=
 *prot, gfp_t priority,
> > >                 sk =3D kmalloc(prot->obj_size, priority);
> > >
> > >         if (sk !=3D NULL) {
> > > +               if (!(priority & __GFP_ZERO)) {
> > > +                       refcount_set(&sk->sk_refcnt, 0);
> > > +                       WRITE_ONCE(sk->sk_state, 0);
> > > +                       bpf_sk_storage_init(sk);
> > > +               }
> >
> > Same.
>
> I tested a kernel with only security_sk_clone() moved and
> init_on_alloc=3D0. security_sk_alloc() right below still runs before
> sock_copy(), so an lsm/sk_alloc_security prog calling
> bpf_sk_storage_get() hits uninitialized sk_state/sk_refcnt/sk_bpf_storage=
,
> or a dangling sk_bpf_storage on a recycled tcp_sock:

Well, simply block bpf_sk_storage_get() from the hooks
in the verifier side then.

No one has hit this, so there are no real use cases.



>
>   BUG: KASAN: slab-use-after-free in bpf_sk_storage_get+0x5ae/0x690
>   Call Trace:
>     <IRQ>
>     bpf_sk_storage_get+0x5ae/0x690
>     bpf_prog_1d4816f59791fee8_check_sk_alloc+0x43/0x60
>     bpf_trampoline_6442564797+0x65/0xfd
>     security_sk_alloc+0x168/0x230
>     sk_prot_alloc+0x122/0x280
>     sk_clone+0x81/0x1800
>     inet_csk_clone_lock+0x37/0x7b0
>
> Also in sk_clone(), sk_filter_charge() runs before
> bpf_sk_storage_clone(), where 22f100bd0134 zeroes newsk->sk_refcnt only
> if the parent has sk_storage. Our fentry/sk_filter_charge reproducer
> still panics on refcount underflow unless sk_refcnt is zeroed earlier.
>
> >
> >
> > >                 if (security_sk_alloc(sk, family, priority))
> > >                         goto out_free;
> > >
> > > @@ -2507,6 +2511,8 @@ static void sk_init_common(struct sock *sk)
> > >   *
> > >   * If @lock is true, the clone is locked by bh_lock_sock(), and
> > >   * caller must unlock socket even in error path by bh_unlock_sock().
> > > + * Caller must call security_sk_clone() once the clone is initialize=
d
> > > + * and before exposing it to concurrent readers.
> > >   */
> >
> > No need to add doc.
>
> Ok, will drop it in v3
>
> Thanks,
> Weiming
