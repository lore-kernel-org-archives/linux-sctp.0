Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796220810;
	b=ii/5E6ULoLTkmRs2/8AXxWrusoquSogINsRtOABXaFd+Bi9nnJRKI/X3uCdm0zpHL5pC
	 5VU3YdoW2O9abC5yDq+YII0feO971kI0uq4JxREe3T6iFQQr5oNSuRHw7xBbPHSppbCMN
	 F5B/Y+3oxYhq0JRPiK8/Gu3lhCY7zp/bkcoASssRXMnWvNKb3hESNaAHFw7sIT5jaU8U7
	 pBlOL+NuhSx1tBJ/kzSJeTjib202VFagWwjJ5NjF73Iwo7L3J4cJp+K8B0VF+x8/A0T0h
	 DitW+4UMnwTYyTYT9oGVZnlo/RvnKydUnBlz2SBBYkt7xhVEvZQf0Uzgbm+L3qnoIDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gk1jmt7aUCHlPhFrwzKjb38f4Z3ENKyUVex4ZsiT5s4=;
	b=CCAyaripD9RIpynBhLqtcmyp+C3v+OhE5IX+N7ikOB2mp+D//zYLAvIR/+yCRBqN1HV0
	 aMt0K6G1jRtFbXa/UZfmDU0UdnpniOJmFzJy9K0PROdLMgk9uFOaCC9LF7B9twl0wvrvo
	 b7GdPMXyXunRIE5C8CRqEsUUHB2FXzC7jJhmV21fPBxdV18bOdvjaH0TPnwuL5Qdc0D5Q
	 gVi93IY6SdtpoBDsweAtOuP/XDwnHvH+DZYYAJQCkE3FIQCIQQTeaYXWEZrXEemPZgv24
	 gAa8cSuxU8CuFyHe+wriFCKNIF82TKxtfYuoSvfdXMAUvzXzcCdPP0SpAzrhP7NXAgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ey3Oo/8z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D10606A322
	for <linux-sctp@vger.kernel.org>; Wed,  2 Dec 2026 14:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D10606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ey3Oo/8z
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b600fae14dso5088729b3a.2
        for <linux-sctp@vger.kernel.org>; Wed, 02 Dec 2026 06:13:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796220809; cv=none;
        d=google.com; s=arc-20260327;
        b=OEuFQRGBhHMVdOAWQ7DtUK5KS3323r/ClQrcO4fMKS2n4pawEqUekWJNSRGne32TVK
         +VdSSsXHd6OBcL3Y0fogkeyV4mBr2zo+hxovo8xboJFrdgDdBrJyYzsMZ7MxdxfAtGc0
         4ijIpnud+NpDNPCs6KAYNFcVWp4IBj4HyMe7xfoYP7sZlkpJV80YmtJz/URVWDUXMiGY
         bbdL7n1WyQlqSWMX22ls5N617xhytNF/PtAdNaOO6+/LMY3OfrcvSXp1bQcz6+pIiMMg
         YWL5Q0WTn6q0IBMHbWxlspluKWd73a+MpqTN+edD81J/fozzC3CM3uc7S/N4i18Nhj6W
         fgHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gk1jmt7aUCHlPhFrwzKjb38f4Z3ENKyUVex4ZsiT5s4=;
        fh=pADMpos3Wm8U834FwxV3a6Gu+yI8PSfjv+QwenMvBKE=;
        b=Iq/Q1ZMjFN2efRqkv0UNgJYFTVpSeEYVA8UvUTOEELHSaABbZvgb+MlmUpWZvxw3KP
         9p04v9zG3BUMUo7NOvACafm9hcoR5Sd1k8J+lJ1nm67Ty1qlJu2UNGbgjs2vkOsl/s+j
         FTCvQHydO099+eXuZH+pKBYcFQ/2yai0G7W9C/OYsYBro5egIj17A8iNgOJ6pUFlDEJm
         6ofPFQ380WRTFv5Qz+juNeEkrWP6Oz/j8z32OW1fxEAIr0K8OLLS2evBhLD0BU815ygM
         F9UYFry/8lGHMURbY+bJvSmRCQa2/KIoFiodu0cmu3nYYEifQDGi/6Uf/V+MbJtjnZ7G
         KGvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220809; x=1796825609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gk1jmt7aUCHlPhFrwzKjb38f4Z3ENKyUVex4ZsiT5s4=;
        b=ey3Oo/8z/iQ3J2NP+aGIoeinDHRncTh9X9CB2yvK07r8jnNHZrhQN35/sUQpP3vem6
         kYUxFCondd3quZBIBEULmDxV+WPH0Oiq8rD4KUPAw/Set74pdcpzhVYMT64K2eUnWuwg
         ZuQP5UGOXeRIijsmu/txVaRj6f6qNi9vK6UKWR9VcYoDPrEbwd7NuS15Nzm9jU9CT7tG
         jvdQlP0YfhLUiD2dyGn3Vg+CyZi4SIvqWZBoz6SSmbXCpIhv8LkPzmLCJRJaRqxcjEMN
         IiMgm6aW6y7Fd9soDM82NiRm5rnJPkALq4JZaDKAk285w7eG/9tLAOiHDWDnWdDcwjTu
         KjaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220809; x=1796825609;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gk1jmt7aUCHlPhFrwzKjb38f4Z3ENKyUVex4ZsiT5s4=;
        b=Hog/wYpZYsD6cRT/XIbOEU2K+vilvMOw/XkCY7UbwV0Uji7Wq1GCaTNfM6us2ikYSU
         DflEWNVlLfgrlnKimHYUTwBNio2ZaXETwP0qTTh77qgHsW4/btaTf5hvxcBoi//3WEmy
         yDiVBJsV/Rt0fVzLTX+gpJhF6Km3Llzi50MJ0amdfjgQ7p7JV5FcojrTueoMB3JhPgWU
         KiGcLdfYjIpz4qCOrt7SOhY7nrCDR0CK4kI3H1TjaUU/bbDha0qTeOSLP/dChwUBMs2q
         Nnd2gzJJukGKMrQDeng9uD8Nuo+sRXeLMCskwZn0NvHmttd80BIIv3GDzb5taOpQKzba
         I6Jg==
X-Forwarded-Encrypted: i=1; AL+hErHAGDXg77vATqPvMcCP6TmMShR4NQT2Sy0E5BGudk4NnZnoxWXbXBnDknUMf/0ZCBY8NQrQeb/ANFnK@vger.kernel.org
X-Gm-Message-State: APuU4Z8lKXikEn1fx8gewN1mfsJTSUm0Ov9SSdhaRdr+iPjt9uJJ18F0
	ecrkeSOt633RKigxbkqVCmNzDwSFjo/xUQ1RR/g04B8J5V/fe0Qy+NuK8ge5xZlOBgMjsRRUbMa
	hjOXfHpK22sMwgXpQzv/oTl1rI9IEsgc=
X-Gm-Gg: AZFdTZcVio14lLg567NGPw4YJnXukhJh6UEo+yNC6Ad+GXEgYMd5kHfdKmFE0xDImRX
	JZqNNJfjZWO/envXXz035dJ4eBY5vrz3JRN/ctZmkg4goukMtLwppAvIJi136uchBwH9tMLYi6Z
	44BYitw3G9oJuZSz0zzcpSvBds6AwRaRNvj/16AnIYSLcTAvuWD0tz+o2YHyjIgrJTxRbMm3089
	/5UzgmEx0l7vkNpYvdc7hC8s1R2/hRU+ThlH0FWyzK1sIOB0cO57/i88VopL1H752XZSOERdLO0
	hStFsuv8mFGKklzfZW50n1c1dspWcfWja1dczs3qW6bIcv+18kOqMoZEVcztz4mGpdF9i4hStKd
	QuJZDrkLMMSapUpYXN6F8za6IbN7ux6wrurJ4+zDaJjiK2TbZEuinn71LfpHvkwMLst1UWRt9TL
	lhacrwNpd5V9FQWxwWoTLjmTw3Lk6MiR16tMfF
X-Received: by 2002:a05:6a00:1807:b0:886:cae0:fb6f with SMTP id
 d2e1a72fcca58-8c87bcbd126mr37831101b3a.14.1796220808870; Wed, 02 Dec 2026
 06:13:28 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <7cc69548f249ff63527a663c22d9dc918d3c3e84.1795621751.git.lucien.xin@gmail.com>
 <179570816138.3135.14968815049241245107@kernel.org> <CADvbK_fMso1BKZrdX54zph5ZbCgsmiecCm7HS88gA_PePPwRSw@mail.gmail.com>
 <f9f9fec5-e197-4d4e-808c-241b3ef6e499@redhat.com>
In-Reply-To: <f9f9fec5-e197-4d4e-808c-241b3ef6e499@redhat.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 2 Dec 2026 09:13:17 -0500
X-Gm-Features: Aa3M54ojeJRg5skw91T-14zxOjId9q7MD5Yfd1005l5fzf3_use6QQGVMIuqjaQ
Message-ID: <CADvbK_fVR1YrEGtD2jkOMhoBsPeEwFSgmB1HqnYX=SsbeS1xOw@mail.gmail.com>
Subject: Re: [PATCH net v2] sctp: diag: fix stack garbage in IPv6 scope_id
 during dump_one lookup
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, 
	linux-sctp@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	edumazet@kernel.org, horms@kernel.org, marcelo.leitner@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:30=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wrot=
e:
>
> On 11/26/26 21:27, Xin Long wrote:
> > On Thu, Nov 26, 2026 at 10:49=E2=80=AFAM <netdev-bot+sashiko@kernel.org=
> wrote:
> >>
> >> Thank you for your contribution! Sashiko AI review found 1 potential
> >> issue(s) to consider.
> >>
> >> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
> >>
> >> If you believe none of the issues are legitimate, please reply to each
> >> issue of Medium severity or higher and explain why the AI is wrong.
> >> If any of them are legitimate and you plan to respin, please let patch=
work
> >> know by including "pw-bot: cr" as a separate line at the end of your r=
eply
> >> (one such reply per series is enough).
> >>
> >> - [Medium] The commit message justifies the wildcard scope_id with: "T=
he
> >>    dif check in sctp_addrs_lookup_transport() already filters by=E2=80=
=A6
> >>
> >> --
> >>
> >> sctp: diag: fix stack garbage in IPv6 scope_id during dump_one lookup
> >>
> >> This commit zero-initializes the laddr and paddr lookup addresses in
> >> sctp_diag_dump_one(). As a result, sin6_scope_id and sin6_flowinfo no
> >> longer hold stack garbage. A zero sin6_scope_id then acts as a wildcar=
d in
> >> __sctp_v6_cmp_addr(), and idiag_if is used only as a dif filter.
> >>
> >>> diff --git a/net/sctp/diag.c b/net/sctp/diag.c
> >>> index c2a0de2adf6fd..564a5b51e6ce3 100644
> >>> --- a/net/sctp/diag.c
> >>> +++ b/net/sctp/diag.c
> >>> @@ -433,7 +433,7 @@ static int sctp_diag_dump_one(struct netlink_call=
back *cb,
> >>>        struct sk_buff *skb =3D cb->skb;
> >>>        struct net *net =3D sock_net(skb->sk);
> >>>        const struct nlmsghdr *nlh =3D cb->nlh;
> >>> -     union sctp_addr laddr, paddr;
> >>> +     union sctp_addr laddr =3D {}, paddr =3D {};
> >>>        int dif =3D req->id.idiag_if;
> >>
> >> [Severity: Medium]
> >>
> >> The commit message says:
> >>
> >>    The dif check in sctp_addrs_lookup_transport() already filters by
> >>    sk_bound_dev_if, so scope_id on the lookup addresses is unnecessary=
.
> >>
> >> Does this hold for SCTP the way it does for TCP and UDP?
> >>
> >> For TCP, connect() to a link-local peer binds the socket to the scope
> >> interface, so a dif filter on sk_bound_dev_if is enough. SCTP does not
> >> seem to set sk_bound_dev_if from the peer's scope. The scope is kept o=
nly
> >> in the transport address:
> >>
> >> net/sctp/ipv6.c:sctp_v6_get_dst() {
> >>      ...
> >>          if (ipv6_addr_type(&daddr->v6.sin6_addr) & IPV6_ADDR_LINKLOCA=
L)
> >>                  fl6->flowi6_oif =3D daddr->v6.sin6_scope_id;
> >>          else if (asoc)
> >>                  fl6->flowi6_oif =3D asoc->base.sk->sk_bound_dev_if;
> >>      ...
> >> }
> >>
> >> On the dump side, idiag_if also reports something other than
> >> sk_bound_dev_if:
> >>
> >> net/sctp/diag.c:inet_diag_msg_sctpasoc_fill() {
> >>      ...
> >>          r->id.idiag_if =3D dst ? dst->dev->ifindex : 0;
> >>      ...
> >> }
> >>
> >> For a link-local peer, this is in effect the peer's scope interface.
> >>
> >> On the lookup side, the call chain
> >> sctp_transport_lookup_process()->sctp_addrs_lookup_transport() passes =
dif
> >> to sctp_sk_bound_dev_eq(). For an unbound socket (bound_dev_if =3D=3D =
0),
> >> inet_bound_dev_eq() returns !sdif || l3mdev_accept. That is true by
> >> default, so any dif passes.
> >>
> >> With sin6_scope_id now always 0, __sctp_v6_cmp_addr() matches link-loc=
al
> >> transports on every interface. sctp_hash_transport() treats two differ=
ent
> >> non-zero scope_ids as distinct. So an unbound socket can hold associat=
ions
> >> to fe80::X%ethA and fe80::X%ethB on the same port at the same time.
> > This is very uncommon.
> >
> > I would rather NOT set sin6_scope_id from req->id.idiag_if to support t=
his case.
> >
> > Even if we want to support it, it should go to a separate patch in the =
future.
> BTW please note that this kind of changes - broken from day1 long time in=
 the
> past, with little impact, are net-next material at this point of the cycl=
e.
>
Copy that.
