Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797309347;
	b=x8+3OSAPlzpcRiP664D7W/tTuCjirf4ARNpmZ7V+OYMsNyEs4/NHO7tfCpFoeOK2VCX1
	 nAe3cT3fWC8sC+vDNCOTAIK49DtgoGnGqALza7HrAf4Upmd9HHHAMu3Mx4lk1FlDGOlbY
	 plMx9AR6UbqJYihbvtLVKIWQlU5PZWWR+w0dbJhSnpvfafxltJ2VLZqPlju0YEJtM/E46
	 Y614Knp4fHs8tGtCU2qFwCQ/mUiVGmV4tFksPLc92btWFFj+4fZw8dEnqofIrc6TZiNCP
	 DNBDg+n9mnWKF040WR8U6E4K3+hxn0IyTA0Ure6Y/5XR7hBH90iSHmDokBlHFZ44oTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
	b=K9BbkBEcEslzlyhdpxvjOOoJtj/Pb9GngORAxwLKGTeOIyrXaRtzCQt/zzczU+qnuJBM
	 ipXa8iOnFG2MQrOu+iMYlj+NqyS4vbg3cte9PBRx6o4YMCvM2ks/+5YCz16D7ehDa/lIZ
	 kIFF+79aCVBrNoiYB5xHwAKwnB5MqmZGzC1aDNN78w+k0bPALteX2pVV8MJBS4iIAYz9Y
	 ln/c1HE3DS/kiR4UguLXHkkIzVkoGS1uCmpnLo74RjVW2haYiAkg3aVVfpoSJUl+2NpyV
	 mTgwCmnw7WGLAPz7x4wddUnW3lQZAJn9HxbM6fe6z0HGAqAVJbcMTNNGs1PKpnCEuBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9jovpBc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD9B606A321
	for <linux-sctp@vger.kernel.org>; Tue, 15 Dec 2026 04:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD9B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9jovpBc
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b10d24345dso2871117b3.3
        for <linux-sctp@vger.kernel.org>; Mon, 14 Dec 2026 20:35:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797309346; cv=none;
        d=google.com; s=arc-20260327;
        b=ODTEjcp0hWcEaFJiL4S6xeGgL2RTBnkyqTFJlTxFVCbztut6BE79VXaUT2HV8yJ9/Z
         eTaWMX9aLKYXdaU2+w0ST3RGaFJfVQVUUaheKFt5EE9rfcBqMg6S90y4ipgDU0zqR66E
         dTzbzKqLRjBfhn0BDnrQElzzhOPUwNtUCKk9xWw5mTtgK3WeB1HGzxyjrEbapWvzIUC1
         H6+Pzid07yuWdsVCo1hGVlBgmMJryR1su2Er80dFBzNvXyhcadT63HHES+Ow3LlERYai
         epSmipx30CFGRJSjnwg8f3688b4yaSUpc1RvuVA9+iGgb/Wg4aCajVbxrUimC+stYhUX
         jADA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
        fh=E3z9CTqbukLAfFj9BZ95NEvw2+YkoaDz0PACDa6igv0=;
        b=CVhQbzikGEJskakdmiNyeA9JhQDGHVtiABMt2k2VAuzkY43Vp9bg9xvTTXpAKivJDO
         +HbQA7yfYHOL0t1Md2rBaxEZwYSJt2grN2af5/m0aCCGnsavwcyRMZgwRrXEzeZ9j+7G
         V5UUZ60BwrB6sTDCjx1pfApAclalWYZq6DVA0C6bCwCWi8Pgb2WGPU089pEnK73OQieB
         +Shm/Iyv2NYtApdltSroDdI2cvUF5ejqOFPkoMHAfA2DJW3EpZSzYkwg+US6f8gErS6s
         uuHrypFvm7QsB+OV/b+1ZDZ+s3Dc3WoV9e1XleP1hrG8n8L6oKwp0r5j/byoRopne2c8
         DM4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309346; x=1797914146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
        b=N9jovpBct71JQfVdqjbPzy51uAzCJ998IADNRnaSXEfuy6HuDXO9yaTAeGaZrQInRk
         pVma/qMl0+895V+Jnil4ZGio60X7vi6oEKcWjOTw1k1atZZ2/N6djWq+uwmTFwZK6Rce
         iqHonFWlsZKnPYzM85Km3E7KPM2M4wVIDdMnoZ5buqFhA5g5I1RxBcEBGL1DSO+2Cz9K
         iDmN3DdZ2n+yT1Ce/7iQxi9J52vqkDr3EHU7v5zOrxIeaYEU1rLueZcg4VZpYjD9OnH+
         EJQAWX2N2+6UIW72paMyFkfanhJhvpZr6+iGvYx6eFnGF20y4VOx8EP/+FinsH2rNGc6
         oYIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309346; x=1797914146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
        b=YeWRyEZ1mKSJq7+P3S6guY4FUTwcnaUpkj7zCQIJPdv3Nhrhs0bxBMoPeliWu6hi0s
         1tIHUzwVXkOOislgmXwwJQsCiVQ82YE9VVwdB+if4RFXjyvpZWj9+onzihn+Xx4p0lV7
         Ue3yF/px9bzPIM/rDXy/+MIeBdhiVGFcoMsbeWG469ax3yleA5j5uEHcaBmtL5jOMtQx
         nGKLRgOUq8E58kot6x/699wgpFO1WjveqYTH8HCvC6cCf2KQAzXwfXVwb9PRH7Kw3QJs
         jYUGZI0DkQvU9r4ObSEAHw4rXQlWInJPwj/fPo7/Ap6KT4fKeU/20nKidGEqZANrJZAk
         c0Kg==
X-Forwarded-Encrypted: i=1; AL+hErEgzj7+AVQl43TwNREJI+MCsgEAAh8waYeogIuHB5fDX3Inah8C4TzKyTw9PcpREud3ki2qCNPcRUtZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFQLFn7V1v6250RhYXS48+qsO1ljLr1MOfqLgdAm/hWDuvNxg8C
	w9frXVkTCKoCPJmlQO2WVrzGNY+7Q8z/o+K5ohHxr8vnqZApvmwJnWFcxGBy+R9jopi3ZMrY9i8
	XuS1xrWX+Ev6hpSp/USlX3672qfB7leA=
X-Gm-Gg: AZFdTZfyNka4gdByKphRzlptKigIbCGGcCt+5x8hnxN/7Vg0eLUZVYn8Y7WT+O4jlzd
	nZ4EFn+LPBE+C88FiWB0XS9Pi79es96EKMv9McAuGEb7hr0HX8lPc1sPpuZdUzNjZCmQQP4TJ+C
	gncjYu/45RzrWgsX5NGsWSmKnvis7GfFmf0rQlZzGKeojUfRv/VKS987xnUQ49Mf0uYHGtcXPdL
	qe+mOijRYO9Ny0LJGwfuNx8B0yw4rUMerrtkYjRW6VEWnpOwV3zeGC6jARjHmqrJPFBUYBZFTfT
	yb+SUoVRvluNvM00erwZS+76OnC0cwt27hAJvb7jwnhDCq2oX4wE1kyBUnKamtdsjbz+adM0tl7
	R4s+0/6vfSpoCCYKIrVwd1r0NX13h+5MIqjubF6NhpJwUVLd/TD67heghzKA+7C1X1zX4IZ6upr
	vKHbp+Hu4cP1Npxw==
X-Received: by 2002:a05:690c:38b:b0:8a8:6a39:37e0 with SMTP id
 00721157ae682-8b777580053mr44494647b3.42.1797309345740; Mon, 14 Dec 2026
 20:35:45 -0800 (PST)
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
 <willemb.2173878dbfddf@google.com>
In-Reply-To: <willemb.2173878dbfddf@google.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 15 Dec 2026 12:35:09 +0800
X-Gm-Features: Aa3M54pldJlrnQwomFzWcRhXoX0uAJP7bbsFkY2ReatRnAEJLuuLu_sKjCdb4Yg
Message-ID: <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@google.c=
om> wrote:
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The patch moves only the lsm/sk_clone_security call site.
> >
> > --
> >
> > net: move security_sk_clone() out of sock_copy()
> >
> > This patch takes the security_sk_clone() call out of sock_copy(). The
> > call now happens once the new socket is initialized, in
> > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). The
> > goal is to stop a BPF LSM program from creating sk storage on a
> > half-initialized clone, because sk_clone() later orphans that storage.
> >
> > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > index 5ed63d2d8976f..71096e2700317 100644
> > > --- a/net/core/sock.c
> > > +++ b/net/core/sock.c
> > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const s=
truct sock *osk)
> > >
> > >  #ifdef CONFIG_SECURITY_NETWORK
> > >     nsk->sk_security =3D sptr;
> > > -   security_sk_clone(osk, nsk);
> > >  #endif
> > >  }
> >
> > [Severity: High]
> > This moves the sk_clone_security hook. Can the same use-after-free stil=
l
> > be reached through lsm/sk_alloc_security on the clone path?
>
> Please respond to or address the sashiko finding.

Sorry for the late reply.

In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
blocking bpf_sk_storage_get() from those hooks in the verifier instead:
https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhpUk=
FV0=3D1QQ@mail.gmail.com/

sk_alloc_security and sk_free_security are already in
untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
bpf_sk_storage_get/delete for untrusted LSM hooks in
bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.

Thanks,
Weiming Shi
