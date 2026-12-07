Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663527;
	b=Gx+dvgwAeWlEqai/q+NxgnObjRz3kmhMZO3iTjkt6ny5BNeTtDWXOPJGhun3BMiqaVR7
	 pqMMruLTkoJ9x8xnkeRqWtPHh1emMHKaZQTuAy3FYisXNvWqrifSDIi9+1WVqMO0sxpv8
	 tyRYkbftDQERMuMnMG7Wtv7lgFzTnyHUWQSXOebus18a85pdDX+2CPZwfoiZZU77QajZ/
	 vvN803wRjgipK6B/RDtG04G2WmhFYnAAlRn403aD+lE/z3QBKYZZWKOTGHkLbQlPwWm4u
	 Fqbfmw7hQhT9avBssxUMaEwDTjO0/atRKQzhRkUF2nqK4mDa5NC5frbcnrwwIzIq9vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BioyjFelribluqkKczakTnhdbO8SEN90LlXGvT3+ky4=;
	b=GRR7IslFexitbOgcysRDjDk9R8KKVlq8FKq29hOHoHeEbQptVNuoPk1wQJPMgCemzaE4
	 TAAiqI/08FBjxDi0CTuW5PKeVXerxlrQ7JHHsIe2ebZusKTdaqdZUwU5yGWaA2pEI5vAW
	 YTfz4Dl3UljrCOmEJGWlujqzkiRj6tJo42vusPuYnSmaIK9Y7x5v1Z/TN3nWFEcry28lj
	 tgOE7Slz5KLPRS2RRM5x2GPebmifXO6fB8dktXxRnG6Th6Su7o3wdC1Xj1nDu28s6+7SW
	 +ZRKIf1oTxsF/PAr6FM5x3HCaMaDLH97LNP1hPamrFN1UpumjGi5bddHvYxxvYUtA3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwz9SIiM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FE7606A69B
	for <linux-sctp@vger.kernel.org>; Mon,  7 Dec 2026 17:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2FE7606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwz9SIiM
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a440c3a02so320868585a.2
        for <linux-sctp@vger.kernel.org>; Mon, 07 Dec 2026 09:12:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663525; cv=none;
        d=google.com; s=arc-20260327;
        b=CBMLn51AyWJqOTKSwchLye4ljJImAd/fq2ezuexhcm/bxkKX5mfMX3TtxI/5um14xk
         CKEw8CcCg+VropSz2dHyTkf2sBHchsgNWGjrVlPLvLWGfsELMT4BRjOErfIxYTPtRmRP
         Gm4EnIcfVoFgbk4gyPuzTTGmJmYxDBGz0ZF1H52v8eEyTQre/CDa9byjV4dINthUQHqZ
         ARHvfgVRuzagwIXqXxNsFayzuAXZckm96HWMHxy53lxRksuwaD3tjBhB1kMyuUgPLSSA
         64VGzpmNgort0dwR9mNb8tXsWSy4AeCZCvyTCoblOS1QygrznJdA341yds4LYizZIoUb
         iPZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BioyjFelribluqkKczakTnhdbO8SEN90LlXGvT3+ky4=;
        fh=ObE0efhoyeVNNUMe7w4mrGpQHoC9iUgDJXQ+vHkW9rk=;
        b=m35OWw4ebDquX8Qemo8TImRz7Rpxdd816QfXUjVNHUhisg2gFFmDsi0I1Wq3LCtnTH
         bg/kh5aSqYhS8px8rAg3goVx6rgd00IsKnJUV6gksI5WbdkejTJW3GDzZFEIJte/lXhS
         QhrfcmZXIVliHgPyXjBtaYfnW8TMxw+Bj9LIRZ412WJtrH4iR9klaz5LMrN4tYTrj9c2
         FTdGOO+e0MKoi/hWTiyJs0idswqCZYRS+9qlt6bTCassw6WDnXwlj0spWT/w+XZsASXK
         hI7sZZx0LDQqMPl6RoiW6cSTntYQGLT9LYOajOOC9Jgx3ejgSI9akW94ymTciCHnI2q2
         k1ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663525; x=1797268325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BioyjFelribluqkKczakTnhdbO8SEN90LlXGvT3+ky4=;
        b=uwz9SIiMkXr6IrKp5ftrdY0SimsDPAOsVa/0Tl/tcOHFav7u5R4k14dTD54gb0NFKD
         G7xSXpwOK6pxqbSBamqx0x/3O2QvuTv26cIyaQ+E3gElX+OLs/6fvnrI96tYngzlT3kh
         sfx/QqZAfO+KsmmDBhDPaIVvXooZrIN5KX/2S4dqczu2EcChCDDbSKMSH/9LceEcYqGp
         vDhnYFOtP7ShQqtAXHMWwgBLfiLN13ajxDK66cGWC10UK6WvqrUGkSdyriJktVeFSVTT
         0YR3Q59zJKDK4E+UuxIIHbtX5fDj9x3Ng5klbwufmT/HPUUeAotYOeuMs3RvBbWBZmxp
         JJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663525; x=1797268325;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BioyjFelribluqkKczakTnhdbO8SEN90LlXGvT3+ky4=;
        b=cA6h3eVf9wXYYDExmf+FIOsVtBI30vWDT5H1OHMdusBeLJijARu36qPTgCS4gBUBmd
         FHAMSzLOXCWYTGrAA0YNjqosrc9L1H4OCgMo9h13q2CgGvTMFzgu4MI6vbsOr4pRKJrv
         fah6BGOjQ6g82EUlXauAJ5m770fNy8xLz+gCtdOAcdAnm7ck6hrhT79XoKiIuTCxOhJO
         iyP4+oqcJ0uULU0W6KxjYTSp1S8/zDJraNNy2mni57g8Xo7bBbBiekeKWJzsYoNvdLap
         +XiEL5JkOiSVPYJxfUGMqKncH0/cfJBTTd0jj1idaipyDvClNXipVYhMwLv0KBYwREHk
         exBg==
X-Forwarded-Encrypted: i=1; AL+hErFyTW+xj7X+KZmHpE0+brzNjGV70156cydgtBW3zxEEd5THeDzeiYDD7EVjuWeq0GTI+9br6e5Gql1o@vger.kernel.org
X-Gm-Message-State: APuU4Z/W0LHOdGTSKc4ZSO6+hFjqVazJ5jTGG/17RE+6DHDzv/OC7ido
	5RDTTVgIWtMIXt7V+ZXO9ScSt0GoiCOcVayNg2hXSaiOk4PjHqeCQjmYesz6JYxnC6Lvitzwmvj
	w/fVXij+hthEzPncZmuKcJuk4yOQC92I=
X-Gm-Gg: AZFdTZe1Rmm/JOf0mbXUTVs5bjm6dr2kDztDaNN31Lmi6KHDQD9wNKU/5iIxxQ6SJRp
	qK/l149qaSmaEq4oIrk00TOrkfU4jVifq2Q/6D4D99ktrFhCubGnfSaly95ZAqiQW0ELAWtTp1F
	bMwgACAr4AgnQJbHKoaqC9nkzefy6baVcWa2eHKge4m9ZxShy2GotSuVd1gQAbIKa9uCON5fN9x
	h5O63aCh0roC6N3R+Nb9aPQohczPjNwLiPFWQUUllj7znaU+R3W7FY5qujXFbKpQT17NOhs5H79
	OLKa5U7w6ci0uDiVU8h++mzg5PfaGKVv1D2FEMRtPB5ooSonyqQg8f5H9hhNrttuRRUKmtLBRqj
	umYsl9oZKLH2PsN0sN9Et1YDbOC4iePLXGppeyPtnDRr41F/puOTfurRvVdehOKn1lIwtr2zrqr
	MdslAEXfeGaNkjdbQ=
X-Received: by 2002:a05:620a:461f:b0:949:75de:b223 with SMTP id
 af79cd13be357-94a82dee1a1mr1531798985a.66.1796663524801; Mon, 07 Dec 2026
 09:12:04 -0800 (PST)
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
 <CANgPUi0EoeBv7tukRpp6P6vMtU5Os5f20+TAWneQXM1ftu3NHw@mail.gmail.com> <CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhpUkFV0=1QQ@mail.gmail.com>
In-Reply-To: <CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhpUkFV0=1QQ@mail.gmail.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 7 Dec 2026 09:11:25 -0800
X-Gm-Features: Aa3M54qVZ5DXJYrMSIvyYo1K0SYhwYGGqewrT_-t8MC8u1h6AVzOqpXxjmSnGFA
Message-ID: <CANgPUi3gwCcJbq7FPh0HyoEzWxm9T9-RYxyd+f-Fm+Exn0ge5w@mail.gmail.com>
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
=97=A5=E5=91=A8=E4=B8=80 05:03=E5=86=99=E9=81=93=EF=BC=9A
>
> On Mon, Dec 7, 2026 at 3:10=E2=80=AFAM Weiming Shi <bestswngs@gmail.com> =
wrote:
> >
> > Kuniyuki Iwashima <kuniyu@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=88=
7=E6=97=A5=E5=91=A8=E4=B8=80 12:25=E5=86=99=E9=81=93=EF=BC=9A
> > >
> > > On Sat, Dec 5, 2026 at 9:21=E2=80=AFAM Weiming Shi <bestswngs@gmail.c=
om> wrote:
> > > >
> > > > sk_clone() allocates newsk via sk_prot_alloc() without __GFP_ZERO. =
With
> > > > init_on_alloc off, sk_refcnt, sk_state, and sk_bpf_storage are
> > > > uninitialized in security_sk_alloc(). sock_copy() skips sk_refcnt a=
nd
> > > > calls security_sk_clone() while newsk is still half-initialized and
> > > > newsk->sk_bpf_storage still points to the parent's storage. Early B=
PF
> > > > hooks can call bpf_sk_storage_get() on newsk. It shifts by sk_state=
 in
> > > > sk_fullsock(), dereferences sk_bpf_storage, and calls
> > > > refcount_inc_not_zero(&newsk->sk_refcnt). Uninitialized sk_refcnt c=
an
> > > > cause early free after sk_clone() sets it to 2, or refcount saturat=
ion
> > > > and underflow in sock_put():
> > > >
> > > >   refcount_t: underflow; use-after-free.
> > > >   kernel BUG at lib/refcount.c:37!
> > > >   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> > > >   RIP: 0010:refcount_warn_saturate (lib/refcount.c:37)
> > > >   Call Trace:
> > > >    <IRQ>
> > > >    bpf_sk_storage_get_tracing (net/core/bpf_sk_storage.c:261)
> > > >    bpf_prog_f686ef25e9cfe862_skst_fe+0x83/0xd3
> > > >    bpf_trampoline_6442635922+0x4c/0xb4
> > > >    sk_filter_charge (net/core/filter.c:1255)
> > > >    sk_clone (net/core/sock.c:2594)
> > > >    inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
> > > >    tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
> > > >    tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
> > > >    tcp_check_req (net/ipv4/tcp_minisocks.c:934)
> > > >    tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2173)
> > > >   Kernel panic - not syncing: Fatal exception
> > > >
> > > > Initialize sk_refcnt, sk_state, and sk_bpf_storage in sk_prot_alloc=
()
> > > > when __GFP_ZERO is not set. Remove the conditional refcount_set() i=
n
> > > > bpf_sk_storage_clone().  Move security_sk_clone() out of sock_copy(=
) to
> > > > after the clone is initialized and before it is exposed: before
> > > > security_inet_csk_clone() in inet_csk_clone_lock() and
> > > > mptcp_sk_clone_init(), and before sctp_sock_migrate() in
> > > > sctp_clone_sock().
> > > >
> > > > Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM =
programs")
> > > > Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> > > > Assisted-by: LLM
> > >
> > > This tag is obsolete.
> >
> > Will remove it in v3.
> >
> > >
> > >
> > > > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > > > ---
> > > > v2:
> > > >   - Move security_sk_clone() out of sock_copy() into inet_csk_clone=
_lock(),
> > > >     mptcp_sk_clone_init(), and sctp_clone_sock() (Kuniyuki Iwashima=
). Place
> > > >     it before sctp_sock_migrate() in sctp_clone_sock(), since migra=
tion
> > > >     already exposes and unlocks newsk via assoc->base.sk.
> > > >   - Document the caller requirement in sk_clone().
> > > > v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswn=
gs@gmail.com/
> > > >
> > > >  include/net/bpf_sk_storage.h    |  7 +++++++
> > > >  net/core/bpf_sk_storage.c       |  7 -------
> > > >  net/core/sock.c                 | 12 ++++++++----
> > > >  net/ipv4/inet_connection_sock.c |  1 +
> > > >  net/mptcp/protocol.c            |  1 +
> > > >  net/sctp/socket.c               |  2 ++
> > > >  6 files changed, 19 insertions(+), 11 deletions(-)
> > > >
> > > > diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_stor=
age.h
> > > > index 2926f1f00d65..6435c319ef11 100644
> > > > --- a/include/net/bpf_sk_storage.h
> > > > +++ b/include/net/bpf_sk_storage.h
> > > > @@ -29,6 +29,10 @@ struct sk_buff;
> > > >  struct nlattr;
> > > >
> > > >  #ifdef CONFIG_BPF_SYSCALL
> > > > +static inline void bpf_sk_storage_init(struct sock *sk)
> > > > +{
> > > > +       RCU_INIT_POINTER(sk->sk_bpf_storage, NULL);
> > > > +}
> > > >  int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk=
);
> > > >  struct bpf_sk_storage_diag *
> > > >  bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
> > > > @@ -38,6 +42,9 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage=
_diag *diag,
> > > >                             int stg_array_type,
> > > >                             unsigned int *res_diag_size);
> > > >  #else
> > > > +static inline void bpf_sk_storage_init(struct sock *sk)
> > > > +{
> > > > +}
> > > >  static inline int bpf_sk_storage_clone(const struct sock *sk,
> > > >                                        struct sock *newsk)
> > > >  {
> > > > diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> > > > index 1c59300af05c..02203b89e16e 100644
> > > > --- a/net/core/bpf_sk_storage.c
> > > > +++ b/net/core/bpf_sk_storage.c
> > > > @@ -164,13 +164,6 @@ int bpf_sk_storage_clone(const struct sock *sk=
, struct sock *newsk)
> > > >         if (!sk_storage || hlist_empty(&sk_storage->list))
> > > >                 goto out;
> > > >
> > > > -       /*
> > > > -        * The maps lead to newsk as soon as an element is linked, =
but
> > > > -        * sk_clone() sets sk_refcnt only later.  Until then it hol=
ds whatever
> > > > -        * the slab object held before: no reference can be had yet=
.
> > > > -        */
> > > > -       refcount_set(&newsk->sk_refcnt, 0);
> > > > -
> > > >         hlist_for_each_entry_rcu(selem, &sk_storage->list, snode) {
> > > >                 struct bpf_local_storage_elem *copy_selem;
> > > >                 struct bpf_local_storage_map *smap;
> > >
> > > Why are these churn still needed ?
> >
> > Sorry, I forgot to explain this in the commit message.
> >
> > bpf_sk_storage_init() was only to avoid #ifdef CONFIG_BPF_SYSCALL in
> > sk_prot_alloc(), and zeroing sk_refcnt in sk_prot_alloc() made this
> > refcount_set() redundant. I can drop the bpf_sk_storage.{h,c} changes i=
n
> > v3 and use #ifdef in sk_prot_alloc() instead.
> >
> > >
> > >
> > > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > > index 5675053625e6..a4c0075aa4c4 100644
> > > > --- a/net/core/sock.c
> > > > +++ b/net/core/sock.c
> > > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const=
 struct sock *osk)
> > > >
> > > >  #ifdef CONFIG_SECURITY_NETWORK
> > > >         nsk->sk_security =3D sptr;
> > > > -       security_sk_clone(osk, nsk);
> > > >  #endif
> > > >  }
> > > >
> > > > @@ -2283,6 +2282,11 @@ static struct sock *sk_prot_alloc(struct pro=
to *prot, gfp_t priority,
> > > >                 sk =3D kmalloc(prot->obj_size, priority);
> > > >
> > > >         if (sk !=3D NULL) {
> > > > +               if (!(priority & __GFP_ZERO)) {
> > > > +                       refcount_set(&sk->sk_refcnt, 0);
> > > > +                       WRITE_ONCE(sk->sk_state, 0);
> > > > +                       bpf_sk_storage_init(sk);
> > > > +               }
> > >
> > > Same.
> >
> > I tested a kernel with only security_sk_clone() moved and
> > init_on_alloc=3D0. security_sk_alloc() right below still runs before
> > sock_copy(), so an lsm/sk_alloc_security prog calling
> > bpf_sk_storage_get() hits uninitialized sk_state/sk_refcnt/sk_bpf_stora=
ge,
> > or a dangling sk_bpf_storage on a recycled tcp_sock:
>
> Well, simply block bpf_sk_storage_get() from the hooks
> in the verifier side then.
>
> No one has hit this, so there are no real use cases.

Ok, v3 sent.

Thanks,
Weiming Shi



>
>
>
> >
> >   BUG: KASAN: slab-use-after-free in bpf_sk_storage_get+0x5ae/0x690
> >   Call Trace:
> >     <IRQ>
> >     bpf_sk_storage_get+0x5ae/0x690
> >     bpf_prog_1d4816f59791fee8_check_sk_alloc+0x43/0x60
> >     bpf_trampoline_6442564797+0x65/0xfd
> >     security_sk_alloc+0x168/0x230
> >     sk_prot_alloc+0x122/0x280
> >     sk_clone+0x81/0x1800
> >     inet_csk_clone_lock+0x37/0x7b0
> >
> > Also in sk_clone(), sk_filter_charge() runs before
> > bpf_sk_storage_clone(), where 22f100bd0134 zeroes newsk->sk_refcnt only
> > if the parent has sk_storage. Our fentry/sk_filter_charge reproducer
> > still panics on refcount underflow unless sk_refcnt is zeroed earlier.
> >
> > >
> > >
> > > >                 if (security_sk_alloc(sk, family, priority))
> > > >                         goto out_free;
> > > >
> > > > @@ -2507,6 +2511,8 @@ static void sk_init_common(struct sock *sk)
> > > >   *
> > > >   * If @lock is true, the clone is locked by bh_lock_sock(), and
> > > >   * caller must unlock socket even in error path by bh_unlock_sock(=
).
> > > > + * Caller must call security_sk_clone() once the clone is initiali=
zed
> > > > + * and before exposing it to concurrent readers.
> > > >   */
> > >
> > > No need to add doc.
> >
> > Ok, will drop it in v3
> >
> > Thanks,
> > Weiming
