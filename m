Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300134;
	b=AhAg6A2S+xi9TPt4b1IsPRpKtSntpt8lhtk2RCLqE4IcrOIl+m89ZwERG7tSX1PbyftN
	 f5ac605SxfDREIo5pj9dCSHkLVaRr73Dk0Xhl9a//IK/ThLfxQlR4n2/WTpt8vvw2v2kL
	 u8eJKQXZVptx64SXBoDhDUH0xdWgxCdqJsK18Lmpd5t1G1xWnMhdd97MzR3dCLm30r4gP
	 cn6bFl1kUOYECq9ubdX2zkoGnrY96jHxKHxmQXULMQueDitgKZzG4ENZPITyK+LqbDPqX
	 nM2SeTcOGYEjlb9YI7lQsBqWkLFt2IqPa7Y+wH9iejjFlGvoP0gM8mqrhciUO0lernA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
	b=5E8sF/Nd1LVpPv1NbiR97r7bEvhb6S+jhctfY+Xf7uBk3wJszpdXXcQh9sYALmhyf9Jj
	 XwconAxXOBYgDuc7kcO0oJsc4zlHrhPeugJ5aN8nhWbr5ZPONSpd+//sy6rryFdI1Ioto
	 X2n+krGBwr3wV2GcIRTkTkpSg7Ryd6KFT/176NCXHN1Pwrf111iA4YSt+myASpTn0yWYp
	 dy+MMxRJTSlOSZVrfykgT/1EvH8gSk4ZOG4EBNnGnPjQoKWbEg2RqetEGM6IUrNRa7PJM
	 dbL5j7TQfrHXOe+sO3N2JqgLOIOO/zZI50P6MG9Q8MzqSZUkruzBOL9F0WSVvNE2j8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ou7HqjI3;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F15606A322
	for <linux-sctp@vger.kernel.org>; Tue, 15 Dec 2026 02:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F15606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ou7HqjI3
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so62491485a.1
        for <linux-sctp@vger.kernel.org>; Mon, 14 Dec 2026 18:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797300132; x=1797904932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
        b=Ou7HqjI3q2z7ptDuOCp3YPUUTDB4pxsGuZh/X+wtUlra82dZKZ3hAbZQQZfbzJV9Zm
         qQGN8ClkPdjRcr3NWibGbbkpaDe7x4cdBUR07bopKI2hSzIUWWmZsBLpDAoWNvMJKfbn
         MD3TdtE8iWBsqtj90Lv+8bsf/ENbzADScsL+VCtFHc73WnSbm8CVLzBKhTlDHqugEUHy
         uFeMAJe+KuX/5mPzotZwxWrtFZeeG0vljtiVc0mI0uUbL4sF5+bTgS79JKUugJQvqxNf
         PCHWN7DxLFB57yo7GAeRyTP6mH8LPmH+Nj28Ztq+CHN8fMF2e2pA+Bhr+bX1M6K82pme
         Xvow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300132; x=1797904932;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
        b=UMk0vTiU7LHx/C9suVcxV5ek/UuJ7E8YaT/mGKYpHVKEKIeEe9NXlcC5vtZlZxB5Eu
         n2dxb1bUiLtGzcOYi3eUOIJAi/pPsqVCa2ZSQdUm6y3v5HDnAlHIiLiR6Tltvmwsl1pn
         LYIqFtq4KPoAH/44+4qK5eUARlk/l82jYICgkdZDD+wmg/1BRVsbiKgY2Ey70fDg3/eW
         z/V4t7v/w5iLBreKK8OLUAR+pZWX9Br5k9Ph1zZ/c4DPAu9RsSIIwoKZngdCQ/LOcWP5
         Tj+vGCiv9oBldvtE+immn2nagRBiHsww1WSCqVvm9+fZo78JVkbM5c4JW4sGjNUeNoxv
         8CRQ==
X-Forwarded-Encrypted: i=1; AL+hErH8mrRBUQ8stmDS+IL9YZPiXSK5GQ2jrYt4JHvMVNGqOvfntOu4+UHPqHMfOmAyhPbWyr8+joLpmbm+@vger.kernel.org
X-Gm-Message-State: APuU4Z8ypruSLmBTHR5T1N07qaULFWRz4/DqJWD1CNuyS/mPMhSAXf2c
	aNi1mfBMxdDZXbnQ4Za8yNJHwj2dSJrIzcCEnUG0cIUeeA1ZOq124l08mDzTWsvHsSEQrHwCeJK
	lp3LRJW0ZNA==
X-Received: from qkgf23.prod.google.com ([2002:ae9:ea17:0:b0:94a:521e:4a3a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a292:20b0:94b:880:1cb3
 with SMTP id af79cd13be357-94b08802423mr1115162385a.46.1797300131703; Mon, 14
 Dec 2026 18:02:11 -0800 (PST)
Date: Mon, 14 Dec 2026 21:02:10 -0500
In-Reply-To: <179683635216.3148.3502435503695202801@kernel.org>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
Message-ID: <willemb.2173878dbfddf@google.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, bestswngs@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The patch moves only the lsm/sk_clone_security call site.
>=20
> --
>=20
> net: move security_sk_clone() out of sock_copy()
>=20
> This patch takes the security_sk_clone() call out of sock_copy(). The
> call now happens once the new socket is initialized, in
> inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). The
> goal is to stop a BPF LSM program from creating sk storage on a
> half-initialized clone, because sk_clone() later orphans that storage.
>=20
> > diff --git a/net/core/sock.c b/net/core/sock.c
> > index 5ed63d2d8976f..71096e2700317 100644
> > --- a/net/core/sock.c
> > +++ b/net/core/sock.c
> > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const str=
uct sock *osk)
> > =20
> >  #ifdef CONFIG_SECURITY_NETWORK
> >  	nsk->sk_security =3D sptr;
> > -	security_sk_clone(osk, nsk);
> >  #endif
> >  }
>=20
> [Severity: High]
> This moves the sk_clone_security hook. Can the same use-after-free still
> be reached through lsm/sk_alloc_security on the clone path?

Please respond to or address the sashiko finding.
