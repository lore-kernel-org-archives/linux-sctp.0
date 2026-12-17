Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797502208;
	b=cTsCK4ipQ3hoNigBFL2pi3belaKnIG/jCS45BP6ekDc6KbhF4OHagETIktlsP3o3yxu5
	 GTSfNr4YYoTMD+u5TEGwQLwko640lCO1h03Xi5lIBjkdxT+GmgQGfeUn8cRk2ythVwdFW
	 bFsAw6wGEosf0p0v+Dfk1CcYxWpy+l2KljO3K9lLGW8NmCfw8Rs9KZpyG0ChK9Fijasfq
	 uzAUH2sG4pp2nQi+Hp6KNesDvQxWdeDka8B+AlsILgVfckadgJMxxMFrI4jRbXvHDsvz1
	 i629S3XCwUtUsL0cMlp1OfkWVQMCnnLs92wt4dbpqqiSJBapa+kPuve/tYT8y/GbHew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
	b=3f0cVS/5I9EaafKGHL6njeDK1gE288iqsBoxSi/gQ49UlgEgiIPvNpTC0CztGBS8nVtf
	 BU67/oiO0WdmsjbPz0zGdIMI8O2+XjMK+zbZ3QHSOwisZqgDxiNw2dJinCxn8oAslZ2UX
	 dMdfSHnWVp3EqaIz4XWAQxNDS0ZAmUbnaVpBKX5MP0ah+Z5bDeYAdjHsdsP0+KtrfuUJK
	 h+Ysrg7a1DOpNWAWxY6DER9tRd9TRvZLi+gNQJdNAm1xxfFQXVBTGHKhCfEC9so56hFml
	 ZIdMKRGfb+L8rozfgCBaPgLuXDHDWF56QB+yv+jjx1Pa3JNDtmTOL2pFoVvfXmhZWyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tccp6QC+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C43B606A680
	for <linux-sctp@vger.kernel.org>; Thu, 17 Dec 2026 10:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C43B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tccp6QC+
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5981c4834so4848537b3.2
        for <linux-sctp@vger.kernel.org>; Thu, 17 Dec 2026 02:10:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797502207; cv=none;
        d=google.com; s=arc-20260327;
        b=b+tc30bLUtkqwShIWGo/VfiU6EBQKEzYVz5KOkKxW7HcIPuuCgYktAS7ksgeJPYkuu
         kCRU0fy9KAoyfbeIhNlOZqd08GoHGiO6h3Y3EpOlsP6Var/TZUUxCIwzyiRJf6Tw3Ffp
         HS8Z2vDZ5X2Vm/VT0HI6YU4QwY+qtCGCzoyhT4nhoxisDfa6oIGsnYTPtqZGzE6bpfnp
         rlsXQZ9JvTgT7Dr9D3vrc+CSqVfhm6Y9cDqhtWQuyuElDAwqNm0HqE+eZGNDz72VqRkQ
         jIX7guDOb9bcFYvdZRr7C4eD6iEkcpS23vICYj4sMaSZgE//LvtKLBLJh8RiVaIa6quj
         Z6uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        fh=/HflyeI0HidiCpc/TOSXcRtHp5f0BkJtgN/0YNA/hsw=;
        b=NJeChjfNhlKHaJYBSYAYg2Z3fM2qqi81uH9u62M9j6zJ3s7T7kln1D8Xgnp4UKxnGm
         iZ6vgKFJzN3FgHnOnZEBaddN0dUYTLRZEvNaYdTR3X8GObAaDn2euTweYXSNqZwf9JY1
         5Y8YT1TwK/6AiL0F6HyL6ekKi5d6vr2TSFfSpDmudsXs+Eua4aqBX4dpa15wz8QGwvif
         mmaVtSXH3F39tGB0RsqQAaQxzHS5fofcRrUSZuJ000+6Q7fKMwicphhPw5WcRQHtbvQH
         lGxUuuXJ2qxdEVMKnTdfifoSxD4lVV+xsAWaGA/bsLJVby2GVAa0GXBvGMo0M+tvfIwo
         ZiPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502207; x=1798107007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        b=Tccp6QC+1uxFkcvrJ54maPuokzqbJCqgGOooj4oZopRr05QRrK/FjP8QvzFBLiZOoN
         oB/giblj8RmWM8A8F27ttGXXL0iCsfVFf0MJRuVfwKpG3H17vrULOgmpTiJSiMl+Ypfb
         ltp69zm5Rj9E9fTWF8x2ovDbksWxWB5v/+AY0E5JCzrv0igHPYXDbk9225ILED+kgfnS
         BfSi/Gf/tJtoeefjhUkQz29mmsCp+MRn75OO4mcVDq/nYgkSmgorULmx5ipiQFFH8p4J
         gLky9eetw4aJoaZIucSVvk7Wik/bX3k1UBLuaO6lhNGB56HK+Ol42+3DbFp1+geXVCnp
         8ZZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502207; x=1798107007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        b=M30HU+BLEHZ5KqTo/ZJrorLXL3iftTZeIQzK7dWOrofoqKtwVjagGponHncAf02Uww
         N76cDUSRCn67JoPbGlJxcWQB02gvnWqGzJcnkg5UjCqBcGW6Sz76fAI5SK177qFtrAY3
         CIp0h3wYx9EmKcNOZCqoYHdLR+KGFmp1GE5Rzt+BxCmmfVLcyAVCc2yOQDeL+ahIzknk
         rFyd+2KzMQQr7anz2gRMnOKVbBM4bsfWW/8HG+xiriS5VWdNBZtXATq6meeuAPRmCRkF
         LSjzwbPWolnFNkNOKO6sY2Ovs0KAj1pUCj/dzYd3gh7uCTvfOxnPxw6Gd0spjol+GgpT
         TDKA==
X-Forwarded-Encrypted: i=1; AL+hErE2TA4pPnXP++DJYeCcYwmQ7RBmx5Hm+DwdBKyIJfPG6ulbKebe85fGq4glf0IkmTrbTtbQCFic7Xn2@vger.kernel.org
X-Gm-Message-State: AB4q+uGGoFNj2EMFwB7Cm6JB/YoH68p8gohhSCN7GE2spRLAvkm3A1H5
	+I/s7dIu8STTHKouoxIjbhj8i8ZT1yfnFbBz//+7Run8a7Xx7ln4v+MXrzY9B48v5W5XeUuNCRZ
	4CmAnzqf0Ksal/1oRS+36545UuyPvmFg=
X-Gm-Gg: AZFdTZe0HTIc2hK39t5q06Bgz80H6PEL8s2ixJp5XIn/TaKO87fv2A84+UJ4K+fPX7T
	Os6sFUi4/XqJAWzTMsS2lBSpGmw3NnUXFJd/x09k8zxhSRcTDtImbPci5+EBRpMOikUR/bN5ay4
	R8/Iy8VK0uzWZTLUgm4Vt3MveZNHGCP2nGfA0/VBqE04SwZJpfiiYF5r3N5CkM/b0Yyv0DjchbU
	+E56Ee9YyBqffSFBm5A+SLvtucUIFg7vRwps1a/CJ8bgY8LAGPqv6aMR/cLg1HhP7oCW9uIPkZJ
	TWkVc0hbB7kwUlox92/W207+7cUUTrZGwwZ+7DGlMCVrap4QwoxCiwQDCbtHUlBxGU52C5Qai1h
	wAcOfuBt7npWdEubwQYn22rqG/bd7dz/tBYvv6XcJSQ6O74i1g3VtSR8dtv8h4UvURgYKgwJOJD
	19iHTuP96ptKhhlB08JuK6dJMeFttKv0amaaJN
X-Received: by 2002:a05:690c:e3e2:b0:8b4:deb1:4b19 with SMTP id
 00721157ae682-8b7d88cfb15mr4296457b3.7.1797502206897; Thu, 17 Dec 2026
 02:10:06 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
 <willemb.2173878dbfddf@google.com> <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
 <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
In-Reply-To: <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 17 Dec 2026 18:09:29 +0800
X-Gm-Features: Aa3M54pMsTnZ1MN4GIrw9jhXAmVYCOrllEsJSzrIavm7eiha-FtugwNVryNh22o
Message-ID: <CANgPUi2uD9SnDWVg5d7=PL7FO0nBBr7yWkZm5tT5HeBt63wPtA@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:42=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.co=
m> wrote:
>
> On Mon, Dec 14, 2026 at 8:35=E2=80=AFPM Weiming Shi <bestswngs@gmail.com>=
 wrote:
> >
> > On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@goog=
le.com> wrote:
> > >
> > > netdev-bot+sashiko@ wrote:
> > > > Thank you for your contribution! Sashiko AI review found 1 potentia=
l
> > > > issue(s) to consider.
> > > >
> > > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > > >
> > > > If you believe none of the issues are legitimate, please reply to e=
ach
> > > > issue of Medium severity or higher and explain why the AI is wrong.
> > > > If any of them are legitimate and you plan to respin, please let pa=
tchwork
> > > > know by including "pw-bot: cr" as a separate line at the end of you=
r reply
> > > > (one such reply per series is enough).
> > > >
> > > > - [High] The patch moves only the lsm/sk_clone_security call site.
> > > >
> > > > --
> > > >
> > > > net: move security_sk_clone() out of sock_copy()
> > > >
> > > > This patch takes the security_sk_clone() call out of sock_copy(). T=
he
> > > > call now happens once the new socket is initialized, in
> > > > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock().=
 The
> > > > goal is to stop a BPF LSM program from creating sk storage on a
> > > > half-initialized clone, because sk_clone() later orphans that stora=
ge.
> > > >
> > > > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > > > index 5ed63d2d8976f..71096e2700317 100644
> > > > > --- a/net/core/sock.c
> > > > > +++ b/net/core/sock.c
> > > > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, con=
st struct sock *osk)
> > > > >
> > > > >  #ifdef CONFIG_SECURITY_NETWORK
> > > > >     nsk->sk_security =3D sptr;
> > > > > -   security_sk_clone(osk, nsk);
> > > > >  #endif
> > > > >  }
> > > >
> > > > [Severity: High]
> > > > This moves the sk_clone_security hook. Can the same use-after-free =
still
> > > > be reached through lsm/sk_alloc_security on the clone path?
> > >
> > > Please respond to or address the sashiko finding.
> >
> > Sorry for the late reply.
> >
> > In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
> > blocking bpf_sk_storage_get() from those hooks in the verifier instead:
> > https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPj=
hpUkFV0=3D1QQ@mail.gmail.com/
>
> Sorry, but I meant to forbid both _clone() and _alloc() hook"s" ;)
>
> Since sk_storage_get() has never worked on the hooks, no reason
> to support it unless there arises a real use case.
>
> >
> > sk_alloc_security and sk_free_security are already in
> > untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
> > bpf_sk_storage_get/delete for untrusted LSM hooks in
> > bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.
> >
> > Thanks,
> > Weiming Shi

Got it, thanks for clarifying. I'll drop this net patch and send a bpf
series rejecting bpf_sk_storage_get/delete on untrusted LSM hooks
(including sk_clone_security) and on sk_clone() tracing hooks.

Thanks,
Weiming

pw-bot: cr
