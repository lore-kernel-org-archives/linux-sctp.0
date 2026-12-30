Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798653068;
	b=zbLcmndHw59IctDlY0pz8KjbqPdOQWeYKgfVDn7EN+nVa79NSrilElzAWQGYHF7DyQ+A
	 hGukpmn9sTlBDp9Gxg3RNUo+ovTZRnDjfKXlnu3oIJOlc+A8pt6+HnsoMT4/VdkYEmJaU
	 K0Wa9Gmvxxih+fFEssrIHH9U+DwB5vN4nDVu35l+FFcAitgkgUkUsXGzThQohwQ4+dnjA
	 x6g/xRu0xITgb6jVyxFRm1yc0HpBTUhmoehJyqRxj2YkYHNYP5nPIF5aLF4Yvv35IFjSo
	 6Wi7tH6qssxxtUyoeE57wwkOClN+ZtWNvs/24Afx1Uc88BM3y18/KBP5HO9QakOAcgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=grImjRXC/bPnNi1Lq8Zhr1bmZpJd0QqLBf1P3Nbkta4=;
	b=gNFzgrBLOt6EMbx58W0GAUw4G8ShnSz8dV1anppq1lLNGSqvWJE5WrLIQsdwXGFMRaTS
	 ZjrcEPKf4yHl4FPqjUjTgThHr8EFpCIS/iH+ub67kriGtD7ZpYUiFSRymgg51srTvRYG6
	 faCp0VRWfWWxQ5apMFj9FlFWiafSC0ywgizwvum9+hzCyR9Wm+5vH81rPGTtIAEsVp9fj
	 P18dMzahQHga7QPgX/W7ph9a4UU+cycRlS7d56HpYWB/KEMcIUZDO0cU9mxI2ZeWYOlV3
	 oFyBkzwNoxIyOth7Y8eZprujLgb392cK5PZLtQztUuZ98sTOU6cSDIBUCTCUfljjr3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JwXCv+d/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7173606A683
	for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 17:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7173606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JwXCv+d/
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f23caebb97so4896927b3a.3
        for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 09:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798653067; cv=none;
        d=google.com; s=arc-20260327;
        b=MWbhB7XOTd/yu16OAw0X83Qfyb+tDH9n0Ts3gD5931isLKrv1YwP15MZIFOWLtqgj4
         +PBPhK2lJqtK5QzqeVYc8bGik+v+5tFxZ3iadxk2ywsYoA8i9bMQuUU9sHRh5cNjOi0D
         A9hcKi7X0i0DMNQxcumYDiGPtd/LXjcqjjDz1h2zDOauXvVY0KUU50kvWatA41o0eR8d
         mKhSRTRJ6kJ4OGoKl/L+Z2ld5ZkU3r5dGxpsLOqfjvn8vAyW3hlf0zHc07By2gA7aTHk
         4vPAfEQKR/tjOAxEWMkK+Mb29CsnDpU/PXR0HWCkEgat8ryv8lvlhFFo1oHjI20kj69s
         TsMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=grImjRXC/bPnNi1Lq8Zhr1bmZpJd0QqLBf1P3Nbkta4=;
        fh=IUHoU/2ZDEvfG5Zz/h4FQH8xj9Ucl3ByUHdJ8ZsVvHI=;
        b=GG6ThVrPuFBqTqpZJjXWxxGCVO/HVyJ+4lblPk0/lzdC2yzll83LParNO26niX761Z
         B8XFecuA9ylB1GbHOvFMQVLWmxKqz6v0JCKTaLquxmXggMTsnluwUVuI8aqEpG8ODNCq
         H3LKjaHickIUpDWRng8P7f8BJctJkKEW0R4QoqrbRP8Ddf18Ujz1BUBik5klR1C80NZk
         DpN13ZQ7RZRJxI7SCITAoaRmkzIFt0K+lP3vuh4+P5suFdEjzcKjBgJZio2P9UhNTVxe
         kKjm9YJYLlP7sFxCTFpETqzKD94uk536BUVmDluLfjdDLchtavx9olTTE7XpxkI3a/Cr
         xIxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653067; x=1799257867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=grImjRXC/bPnNi1Lq8Zhr1bmZpJd0QqLBf1P3Nbkta4=;
        b=JwXCv+d/iDEebn9ooNRf48tpUqZa1G2XzxhR14JENaaugxaMly1Zl+gDxelpx8Tt/w
         BVpsKrKM7jGS277s769zRRLWPioEc+ju5BfZrJhpNQOIhukiuKynRtxb5oPKCLyk7hAr
         CWUFkSaF12YPQjnon3/1dXPqcWqNqzpr23UUlbuY6wrxHr7mAsPIGW+jV50XPMlBy+CJ
         JnDoJkt9wArGHcwboPwT8eSuMGQAL3/v7ADZ47Vj8f4kSeJTiQ04oF2mvFv310DTEG4b
         YfPbNY/FaPRbyX5jGBPjBxviqs1SpLqyzvXRZGeetJ0tFO2lt6mQVE51iHYGhFI2wSrS
         iWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653067; x=1799257867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grImjRXC/bPnNi1Lq8Zhr1bmZpJd0QqLBf1P3Nbkta4=;
        b=ILZu0eexCwtK9mB8v57XRSv2+tSOrU/wdrhipjVkGST+OHJf46o2VWGYJKBE6fZpNM
         LIr4TEvgOQMipju2d2QvkneEavCqPryXhjYd0ag1ho/KOZtnDbUWsdMuqendpQOmToQU
         TZbkosJqxr8DsLixS+usx9hYDNH9iwUmHtF43nTn6tpQL9Ox+oZsTDrrq9nUK6nE92wi
         rJaErgjX1CV/fvJqAoXplmWiYUQPJ2J5k9tSnU72dTu8HydfZHByAP1VmAz6P2hgsJBv
         OFtLJIlwXkrBvGPtl/4m9qNURgXNLjb6udOEO3mHSF1z0upqjk//V9CnpMo2HoVLqRXN
         C11A==
X-Forwarded-Encrypted: i=1; AL+hErFAr7ig2rnmvtM7d9djh8jM7WcX2a46hhhAKohSRFBBUMEHcnXyW/GTwm3pOJQoxHMXW7EMtunnYoui@vger.kernel.org
X-Gm-Message-State: AB4q+uEXYmdpq1pj3dZqxu5vwJ24BFj4b/3ureA0YIlNCGt6GZJN6htf
	1v0cundq/xgJIHIQXet6513oPuemEPi+3TYy4OltQrZsqx/qELwPyhDP6NbfWYxINid5yMU1czI
	XjxCwF2BfVdrnk/MUSICKno3EfxSpFmE=
X-Gm-Gg: AZFdTZc6u/weTTzjElVg6ZQRiAB/m/kNnmo+e5+KHZZlWpyFaE6EaH13JBfnwMciR0F
	u19ZkBPnosW9ArvYSjYSJOMFlZnei/oES9/4IxAw3M+q2SC/BPHmTgLR6VbynZc+heTOpppTm62
	v/5/d8rMTjcWNcIKfQCZpIQuzEkJ+Z0wSG6kuL/ITPPcf+rqRodh4f0OdOGrkJ8JgBP88TP65aT
	SaVsO8p+mkJwLU8hnM4qEfdNfocQRJMDmmHDxVLY8ew+LVapX+qRfqq0t8IEJu+iYQkACoqj/FU
	WLOT/I26Y7ajJerFqTHo6/hKJuxMAEkBfeyB5QgQG+d5oZfqhJ/h7uYma9Xfxr0Rx+gurjRuL+h
	3nBB9jSukQt23PoWiurEE6ZG8OvsaD6F7PpwKfZ82mW1hx13JCM3mHeNGW7hDXDUVCcPL46TH/k
	8ifFeCpsXsqdPVdJiKthJkoTbw/Hmk1ozhKSAtuel3bUw0KusqgJSB0kUoZA==
X-Received: by 2002:a05:6a00:800b:b0:89e:9084:b02c with SMTP id
 d2e1a72fcca58-8f274e38ea8mr20454131b3a.48.1798653067009; Wed, 30 Dec 2026
 09:51:07 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221180749.3849350-1-zhenwenliang@google.com> <willemb.2ffe834fe93cc@google.com>
In-Reply-To: <willemb.2ffe834fe93cc@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 30 Dec 2026 12:50:55 -0500
X-Gm-Features: Aa3M54pH3gjDoXpzkSdHOTX46N9IkqrG907Vh2oUwsDY7nd0NEtT-pl3J_aAD9A
Message-ID: <CADvbK_eSB22dYv0bKJsp2kRN_K2PcVGt-5Dg7xcQgC0EVOY99g@mail.gmail.com>
Subject: Re: [PATCH net] sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
To: Willem de Bruijn <willemb@google.com>
Cc: Zhenwen Liang <zhenwenliang@google.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Warren Briggs <wbriggs@cellusys.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 10:25=E2=80=AFAM Willem de Bruijn <willemb@google.c=
om> wrote:
>
> Zhenwen Liang wrote:
> > sctp_assoc_update() copies peer.auth_capable from the restarting peer
> > before anything that can fail, but sets up the association key last.
> > If sctp_auth_asoc_init_active_key() then fails, the association claims
> > AUTH without an shkey, and the ABORT that sctp_sf_do_assoc_update()
> > sends for the failure calls sctp_auth_shkey_hold(NULL) in softirq.
> >
> > Set auth_capable only together with the key and clear it on failure.
> >
> > Reproduced on next-20261210: a peer restart with AUTH (ABORT in its
> > chunk list) and failslab on the key allocation give a NULL dereference
> > and panic on the first attempt. With this patch and KASAN, three
> > injected failures, the teardown and a new association are clean.
> >
> > The problem was found, and this patch prepared, with the help of a
> > formal analysis tool we are developing that uses AI assistance; I have
> > reviewed the analysis and the patch.
> >
> > Fixes: 5ee8aa689780 ("sctp: handle errors when updating asoc")
> > Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
>
> Please respond to or revise based on the Sashiko findings.
>

Acked-by: Xin Long <lucien.xin@gmail.com>
