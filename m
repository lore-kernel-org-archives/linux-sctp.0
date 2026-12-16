Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797385329;
	b=mxl69rGc91qZJ/MozbJ2k0Lu0IrXcsKw66FIVRcCS7YuQDym0gQmXGtqcFtHai1SjRex
	 DdsCDk1BvFyDDTvXdH0Gs9rOJ1WHkNh+hgKq2ETLvfC2+auJry1CWzx9jj5PIlo4Sva3E
	 rL8YMMbWnvcagskBrGcKF9k/BSX6lRVkUd2nTZKhimB63Uk4+guZMmhwcEzpXcsYABzqe
	 xF6rhXCB/U/0qYNf6Huq2+4BXyb3qBFW41+Re7zXxlLZin33SkNTycC2WFTJxj6h5tbgG
	 N7XOzNUl873XR5hG1tQ+TibwMRNxPS+DD7I4By9mnCEul7mMXCxdPnZ5UKm5ivdew2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
	b=InZB5qL9v1M2O+enzabAEEwute8+Z2MxyPuCYehbeM0dg0XPQxOeK7aUsAaNJoil/XWa
	 a8/sXtADFOI8nq5yxI/m62k9D1sQ3xqz/BFbsOPg2FGX+AKn1bHyhAiIIQIzrFQK8ZOrd
	 81nQGh4Kvzy7KyUg+VTJsiVebGUXSbWdVbuXDksGHRH5uEH881uS866f4exVxaTaMLoA3
	 dzASuM8hjjCTe66Ok4u5EBVJYE7KZplg7osw20VbBL215whrWGZNRtOHHHtim1E7eifCK
	 WGzj1l/ozecVE5ee+PiTIuqa4IUQsY4NOs3BgyLhyO1sm9n1NpCxNyP3KJEyKXl0BSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnaWBPE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C97606A69A
	for <linux-sctp@vger.kernel.org>; Wed, 16 Dec 2026 01:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C97606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnaWBPE4
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1564620c88.0
        for <linux-sctp@vger.kernel.org>; Tue, 15 Dec 2026 17:42:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797385328; cv=none;
        d=google.com; s=arc-20260327;
        b=Xp0OpA49zgKUNgFXP0ZdemQKBMfzI2Aa49nw8qviVILxGoi6JzNcnM1sifz9Yo8Wbt
         kQtWYen/Tsl3ViBASjc4NJR8blwvwHa2Dqksm+Dw1B+va+fDeL6PBC3ulQqlmf+NinU+
         AAzxe0prcANq9uLnC3+ugs6LWggWRGRXRup9U23fJdqiyrfOhukxl4/8Sd855HGuvyoc
         bCAuoH+Xrxn27VGveprdB5MySKULv50f+KcmmBJxnXomq7rFqTaiNLftW1ML8QGpgoyj
         Bn2XEsNdzxu/a7WsR3T9bj2+OuJjL9U+s9B74LjJSJuxindcmErpP6d0qoS7JD8Im5eK
         bsEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        fh=MHiL4DdaPMdWDaV2wfpcSJ2icktssQNhCCHOGslQPjE=;
        b=gCzUpjGMzuzYFeFrMzTp1EqmrRT2c5f/tDoKnYweRu84QDFqtprYcZqSGdY+LAdNuJ
         yK01Es9exWRdEtaAwrpr/tDBvDAAMq8Aj5Zmd0dzYFtglIjqeRqROTPVdIOgA9GGgmr0
         feq28oQSHbKqnN277wULhf8Hgk8Yup4DHDv3KHmITdQQcrnIHmJpcZeLm9lpwcBsOBta
         B+sBjYSe/CAvGfdEGq8tW0OKE++biTXX44irQw3bNzJg+xTQ9uCfRHaYFLQYEOKmYjKL
         sHPFuiJwMrI8gQw6fo+Vl6AxhIsjotJsifoXxG2SxTHvqHim7L67lt3fDsJzA8qFp2jJ
         lX/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797385328; x=1797990128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        b=SnaWBPE4etOZVU94R3BE5owS6529nQC3GOMesZ3zuLXvZQiYfBtksRfmR5xFup0Le4
         iMRkjz5riQc6af2k2EYqOMSPCiwGGHJFNvJHNvSJYyzoBx3eIQJ5UFJ6d+3JneYuWM53
         5ritT667wbJ43yVW0aKLklZW0WKPZUVeF9dqg1+loS5dZ9Q0kTT3JKLNZvb1ubGS6tRG
         b4rKk6GkEfSDoUnE/2bQzmGcGjO50R/jM9prbsENeIy+LQ9RfniL6cCOxraiddlizUKZ
         0tzTDKaSYbOS78DR8hLhz+1N7S0Q+QFcf5TTm2JT2v063YT8FFWLsT8Fhz4ydH+tDPCP
         +rUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385328; x=1797990128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        b=XdD4YnqqbaOGjoKaQrVWp2nxLFMUKc/EM+KbW3U4P7rGqfMqXxMGth2LTy+xhzQ9cI
         5Q4tnzYbh3jwu+lvT42YUDg42IuTbZmRju5f1WNdxpVubwVvjSCA5WJLfK0nh2P24a+g
         QSSK+VS3SJDGm5Bc9Lt7GsEeH6/eu/DrkGx6xX76r0G5W6uMshntnvMKTgxRas0DxIo+
         c5G5YlXyQwE7sxxzG7Y+rLclKiiP8ZdiAGffkWt+MqPbjMfUNiqmhbKhtlA9pT00lEdi
         H6GOmW2ihZUkUrVhYi7pxwHcijUBXEmfx79wTiTJNaJ0bTvuyFxgOSjR6XxOSsBnU8II
         VN4A==
X-Forwarded-Encrypted: i=1; AL+hErHgd3D4qmvUTC52QmG/h54LvBguZLDEi3/+xV+T6g+ViT+YeNKiYJ5ns8xHAN/aDL+O5XwMlbT6yj1P@vger.kernel.org
X-Gm-Message-State: AB4q+uGleA7jAsxZvm+qcfzprpZoGOO7gdmz1kq6S9CdxA6RvbI54lRp
	6wKwOPOMdrQJUDQh4KnVxtLsKNsmrrrKqnjfq/jm3URYr7tsca78RQmRLZ9Mv8hWBT8zSZg0klE
	iMTRqjv+X1e5QTFXgko/3KYL8IGadgkfPDgJ3TwHF
X-Gm-Gg: AZFdTZeF7/eOQaRUSNyg4ymb8qi47I8xQ45SUq6f7bzKs1u24C7Qv2D5uvqdvyNycxF
	EyuFaCvtw8N6FwYCLR1oLTHtxtMUkEjyzycqOJslt6SBqAA/nmVaAMYB52/HMCb/dlpyRlHsQNL
	nb6sNjStPWKegvZ3D9sXifr+7vcwo2NIlOq7i2ZGnq/bpNkk4NWH0eh9xsAplE12G+SbL5jAdW0
	B/NZu6vhErIcSJeI+q/D7HP0l/GYaFfuTS4Iktg2XguBozMb3hIUa+UthSEt0O5DYnqU5Jrs3sJ
	Ed3kKCOXpECwmljTrhX/HEq6rw8fB2Yci65LQ1MaOGil9znBrzirksbJ5czrRdoo1x2tlonYaWn
	qvcFwwnTEoDBKqpVErSoFwbYEPeGX4lrtkQ3W7DhBnbOPbyUTslao1RRgQIxbb9eRE2VxCnEG45
	KTPbhXsd8Q35bCe3ZgPdl5dyZpGt98yAIUeHTv52jSxl7TYimNkN52Ju5zuek52Vxxl6/XQGCA4
	WIjsiwoVtlkOvOeCcD8KDrfxYc7a8o=
X-Received: by 2002:a05:701a:cb8d:10b0:1b6:1ee8:4460 with SMTP id
 a92af1059eb24-1b8eaf7073dmr617477c88.9.1797385327151; Tue, 15 Dec 2026
 17:42:07 -0800 (PST)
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
In-Reply-To: <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 17:41:55 -0800
X-Gm-Features: Aa3M54qQ-srwkFBuypkbOQ0ktK3lHbXT7DawZpwg2XpklE34VbQ4U2cRbO4n2F0
Message-ID: <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Weiming Shi <bestswngs@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:35=E2=80=AFPM Weiming Shi <bestswngs@gmail.com> w=
rote:
>
> On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@google=
.com> wrote:
> >
> > netdev-bot+sashiko@ wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [High] The patch moves only the lsm/sk_clone_security call site.
> > >
> > > --
> > >
> > > net: move security_sk_clone() out of sock_copy()
> > >
> > > This patch takes the security_sk_clone() call out of sock_copy(). The
> > > call now happens once the new socket is initialized, in
> > > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). T=
he
> > > goal is to stop a BPF LSM program from creating sk storage on a
> > > half-initialized clone, because sk_clone() later orphans that storage=
.
> > >
> > > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > > index 5ed63d2d8976f..71096e2700317 100644
> > > > --- a/net/core/sock.c
> > > > +++ b/net/core/sock.c
> > > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const=
 struct sock *osk)
> > > >
> > > >  #ifdef CONFIG_SECURITY_NETWORK
> > > >     nsk->sk_security =3D sptr;
> > > > -   security_sk_clone(osk, nsk);
> > > >  #endif
> > > >  }
> > >
> > > [Severity: High]
> > > This moves the sk_clone_security hook. Can the same use-after-free st=
ill
> > > be reached through lsm/sk_alloc_security on the clone path?
> >
> > Please respond to or address the sashiko finding.
>
> Sorry for the late reply.
>
> In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
> blocking bpf_sk_storage_get() from those hooks in the verifier instead:
> https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhp=
UkFV0=3D1QQ@mail.gmail.com/

Sorry, but I meant to forbid both _clone() and _alloc() hook"s" ;)

Since sk_storage_get() has never worked on the hooks, no reason
to support it unless there arises a real use case.

>
> sk_alloc_security and sk_free_security are already in
> untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
> bpf_sk_storage_get/delete for untrusted LSM hooks in
> bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.
>
> Thanks,
> Weiming Shi
