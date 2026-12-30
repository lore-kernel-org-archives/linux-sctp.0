Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656219;
	b=pgF3/eScSOcKT7iZL61a7Vdym6xqyyVtAyySBxcZuqJPIDsBKCnQSIe3u35SpCeNcMxQ
	 p2qQelFM0G2PaCpOlXEwMU040ZXKxCHGNMoF5/jvrwxZXh2oALdQPu1Q0wKqGXVGzl2lK
	 Qvtc/0i9CJSLYY+r0Fa1nQ8rlzuANIwb6jsiHjsZ0U0RABh+ru0XwMy2K3g6KW9QaBkz4
	 bwwTTlacWokWNtoi3NGh3kAcBb4bgBWQloJX2cxCZcLeMM9xtOMfVnv4u8/nwyNzrUVzW
	 nsDoQPZCPNh6A7ydU2DDjbr9ZI4mqi4zMh8A0tZ3/TsfvoFA76ugVy89TaF7V3CL3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=nKn7Hb+sDltPw2fgrkb8rx2T3Fn+zQu2cVpNTOpGJRA=;
	b=iErZScADJZ/coHDx/LW6i/DA1OlzOhakKOjNabV3wX6M+88eCWgGGrBwa8RGAVDpIitO
	 luIYgifMFDYD2I+EDBt1PMp+xbZEYDqtpyDk7IqffJouYba02I74LxvPqnsG7xxy1qS7z
	 jnanpRLTmr7EfR3OFnBwAWMAvsZf3WIRfS5ArqWYcqNacT8sxjlmLL7XVTpGw13fIY8FX
	 qk0NpiKxd9Yk7mNOfgTchFob3WsZzUiY929KeVJZCtGabaP1E40+aBvuxiNc6BFKY14vP
	 VPperWbouabiAfJv6R/xsP8qsJnFSRnVHdO2kuSgg1yburKGB48yjZev5SZK2a+/laA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z9dkLAWZ;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450DA606A683
	for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 18:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450DA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z9dkLAWZ
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5608cd83b20so126041471cf.0
        for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 10:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798656218; x=1799261018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nKn7Hb+sDltPw2fgrkb8rx2T3Fn+zQu2cVpNTOpGJRA=;
        b=Z9dkLAWZSEZARgyymJwmx+vkslKQCnj6iJMgE3hIQ8a3MDhtZRR1ViMXA1cblEPPVB
         HiidpdC3YXJKwDJ7X+yEgJA1sNnJqeWX+K6LY/LBIAu6RdoOeHRkSRvrhQ9zWdQP2HfD
         Cb4Ji/3g5cxfT5JTW61bi+AenqCIOJ8NFCRJeuto9yOw46ZDDs2GRcgLCRr+mR4ugKOg
         Su7kYuuGBx/tVeWRisBO2ERzZ76kaaNzFnd+Usr+bouOHJFqefQFGJyI5SdxtTFsfhWS
         9mLW70at0i1YDVMuX/Rx6A70jmHNrmJCuxrEwiMUBQLLu3XpyIVORFLhWypfLdSlu9mZ
         taww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656218; x=1799261018;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nKn7Hb+sDltPw2fgrkb8rx2T3Fn+zQu2cVpNTOpGJRA=;
        b=MtNksdBtHUibTK6AG8k7kg6iQ/GwFCwo8y9aTyNk/kXUgleIuphwKsuexxRzUlwhJu
         WTSQzfQT1FMPXyJiPGQjBgPCbXNOsEAB4n8BwpsbL+fQZtNS32iETZpQCluUmmIfY+jF
         w96r0oyluC7x7s30gf0N+X6JY7N7x2+QwJYn2+g+ajlD7nXPlyM1G+1IuaB1NLI72z+i
         YemuP0L3S6BZWjrkfUHitNa0GJ5tGEyBtDKwj/d6zpbEsyXz+nGSgPs9jZ6iQjBfewU5
         pFqf62HFpIJ5yY+ahzCQVgz0/5segyo61cmbBAkUvJZGnG0SzzyHjXdTYXWYNIpgnJu0
         ebXw==
X-Gm-Message-State: AB4q+uHg7ZF4zScFgIAfj8H0HnA9wUSTvvfzYhN6w3Jw1BxtKEMymXT6
	q5BTYKk1G8R7O/PHt92iEGkkl0iaCHioWklml9iphbRIRI8xi8YZoTJqPnxeuIeczzmgLKYrOnn
	yL9TO+BvNnQ==
X-Received: from qtpd1.prod.google.com ([2002:ac8:6681:0:b0:538:3ce0:ecd2])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5992:0:b0:560:465b:8a7e
 with SMTP id d75a77b69052e-5608f42f248mr442762111cf.5.1798656217925; Wed, 30
 Dec 2026 10:43:37 -0800 (PST)
Date: Wed, 30 Dec 2026 13:43:37 -0500
In-Reply-To: <179833607844.179043.18280164425399343473@kernel.org>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223012403.3843534-1-zhenwenliang@google.com> <179833607844.179043.18280164425399343473@kernel.org>
Message-ID: <willemb.10e81cb3fdb4@google.com>
Subject: Re: [PATCH net] sctp: wake all asoc waiters when the association is freed
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, zhenwenliang@google.com
Cc: linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 (1) =C2=B7 Low: 0 (1)
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The fix does not cover a peer abort when the association is not
>   freed.

I suspect that the issue is real, but also pre-existing and as such
not a blocker.

Also, the Sashiko mitigation itself is likely faulty.

> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but a sender
>   blocked in sctp_wait_for_sndbuf() on a newly created association is=E2=
=80=A6
> - [Medium] This problem wasn't introduced by this patch, but
>   sctp_wait_for_sndbuf() (net/sctp/socket.c:9353-9381) can consume an=E2=
=80=A6
> - [Low] This problem wasn't introduced by this patch, but the comment in
>   sctp_cmd_new_state() (net/sctp/sm_sideeffect.c:895-899) no longer=E2=80=
=A6
>=20
