Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797812267;
	b=tD84f07qHNlUWCKyu5DGZv5DnwmrXBfZGt3uZiGr2bofHPctII+ydfhQVzx2AfCY2o7w
	 a6LlaXMqMjXYq5kMjJUAr1Ua3ui1qVrSvIM95+oN7GojhPDKNnjt1gBBTrUELgEQxCHha
	 baffZI/L4k7TMrgX1nMfpO9E1EEi1JWNbjGFtUavWNh6yr5hpkmPBLR45pfbRJh81o67q
	 JypbBrLhW/SIytkQ7FMJXtgZ8visPx/M6hL3uqHYlPmxOelMsYkkVFXDoeEzqusD3ps5r
	 kgFwryyGOHkY+wlL0QzMK2wRiySqLEqMmvdFdq6D6DxU5GFqQWuy8AbYWYNnI47xScw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
	b=nE7JuXjY4Sycz44dnwe4bF9niz6hvODO73NouUt9ePqcxcx8kqaDVQQroyQOXUVvT/cK
	 /X5kkSRkM5h8GN8h9UnfDXXSYdyv3/hfRJPxnDfLS9nEU4Lra7jHj75Pm/Bi1FXbGyyV0
	 6LMQBqNEdZzgm5+/NgB/OrYXUsKwCPEc5yMsnXx+nmdT7NdW9bIrKQBVKa2AQHChM+K2M
	 jRYONoeIBOZwqYxpje2jKUkJTHMwEGIXOikk/ngtMf8HFVYYI0GEyaoUCauUIcXnncoA/
	 A2xotJDr4UzxPlY/tFFY6oM0A+tSk1qpuNIJJTBn9pjA1tzWgguffWJLn1GqDjBzwIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNZhjtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48486606A31A
	for <linux-sctp@vger.kernel.org>; Mon, 21 Dec 2026 00:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48486606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNZhjtT
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5602618c178so39655241cf.1
        for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 16:17:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797812266; cv=none;
        d=google.com; s=arc-20260327;
        b=dc5Hde8g9GT1i8cmlsdkMF52qvTXFbpVGkYRi8UNvBBTVJSTUHg3pgSTo0gye9CTeu
         okxWwPKIRqo8i0nOcZLvZy4jO1VAK68nJJfIoZbpe9gtIlYq0itf8oo9DlkIw5EbYQLJ
         HI7X1fqT17FUFEMJMkB14SsIhLuhfQ4+/pltapd28cCXPKNDrLuP6BqU1nrITHHvhJUe
         2m7jkPktnGVJMq7VzhyBBbWcWaOJZrsTHaRRu062BAvZz9Ci3b750/UiT2m5/RDGxt4m
         lyJ5rFjLcD3FM4YllPKgZDH/y5GqxSRFrwkJZuwGUBIn9RqA8uW17k5FB/0cqESy4Stt
         fxTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        fh=PCl3cXSF4bj/LTpAoAc8+J3jY1Qm+RMajoi0nlU4Kw0=;
        b=Fpa5L/4DM1sqp3I6KaSI0rAyDx2440zZ3mXZEe7cpRNcjOnn6fb+eNgFXiSsa2bI8W
         26MAsjX9nptwM48R7HLR60nptUT2LcCThhkhBAs6nBaY+dzmPX/i6+6ELliiC/zehy7/
         8revoF7bRdWZ3KQ3K4H0re9VXDNfgAwUkTiMh2pgY08ggKu2FaiPKcCR/S5BSYo/vMAs
         GHmTr6VhHh8S2MgBO3AhHYrvjomKL46iBWRv3tP0qB/nR3J6ye9kfT8fbyZWiHWuj5rZ
         I7uS4wUdAxupTIWPRsODNc9J2pCjpNLypi4qwGw+nBrwyuMCl0kd13YCDc8onZ4QoZz9
         cCkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812266; x=1798417066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        b=UpNZhjtTsSsBLXqnUUamK6XITn+WpwCwqPdGhCLoObTGBztrl2WTNBmOA436I1Hpop
         zXUU8ft+z47RroJtS6E8qRc+oMevLhWsBdR1aTnZBIWl5Os/TbDOGMn3wJjR5f1oppyQ
         XINzszZhQWIQ6JDaSu1Ow4F9ZK/zgYAiT0S+mgCnDlqkZ9OnYtjnCb5Jj8eFDQVwJKw8
         GYGjBfYCIKA0BmSMfSr9SQpBX7bTREWS3Fpo3k4Yoa93IpFNCzVBLumwPJPWuSI0SKjV
         nndDjgHJj0SWs5uGmxqFY9T8meYJXXcpxoinCkEVmnqqfPhSSWiH3Vn1HnTDNIpuDXPZ
         87oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812266; x=1798417066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        b=1Sp6qHPAFxa02UKsZxutbqmYCDEVDPb9mt+Ry+ZmZ8QuVUKAYo++mAe4ghlmM+gNdx
         0n1YvRlT/wPbomchq2/69wTf8geTKb5ScB1pswtNNTFV1xAbSPk9eFWdBcyPuFW8xyp8
         r9AZOftt4kaqpHpxcMuQopcX0FLVsWdj+Li36JLfh8qtApkfMqep/8lsKfbiVS79FxA8
         0c+/gX89V4XAqBClcuEdO5Y1BIVexcijDAYoL7yUx93lFVCHL010TtaF507IjHyQMjyJ
         50WY5wY2QpL+uGRyjouc87UESc7kUuLRznUi2v69f1OO2GGo+77jeflt5mTpoXisP3CS
         Sn4Q==
X-Forwarded-Encrypted: i=1; AL+hErF0idoBF3eKlRyBzM1jJ95aRLpQL7ihHCUeroh8iGk0d5qTymzk5yiJHFBCKNLaK0RdpLPyrm4ZsZA/@vger.kernel.org
X-Gm-Message-State: AB4q+uHmz6FOQ4IPeeWqAFWRfpuG5GlhNGeb0uSzBIoMxoeWWeCFcQTn
	RUE5pOYMgtrLpe2+9m8sLIn29zIHLJulTVR2RFVddAOq6dFAUJurIuFs0cmbrsN3qK8+vpQOxvG
	+T9x0vjovJL+eKTs1DwoZCFqFYayHhA8=
X-Gm-Gg: AZFdTZcpYSkZgwsGm5X5hPc70POM/lz28ORlEGtzuOjIb7qvvnL13OCle2ndKhkN/jE
	Myir8iKsyM5dC01QatyQYF38dP8YE1ulVTpnJkSvZKMrhhrIZJfRXn7MuDoDCgGtL1TMoA1VcNY
	01d1Qw6erbev7pexIGfaVXV5FpZQksPyLW51UK7BvMIdHEABvwhpJm1IS6Z7aFnTSJpqd2yJ+P2
	/s0WzBqrMNpDrsWTCGYP5u0tW6ThJNkYno52RRw3lZABhbq/zy0/49viJNnanlOWLtRI8UIRSFR
	GMeUpIKDESM07+xobC5Iqx2FeiTW3DDVMzxmpxiU8M620PEMU1vffPI2dO9TlLUBISlkR+bWvrU
	ZWzlHS/lfDxJS+NinDgVC1z6VhhKAKze91wSrJfNBx5jfZ8RQ+3coTB0M4MoxNbWOfSfinJBQJV
	asMiEr4zuI7h7xojF4E2D3q5YRnVstS0F0DRo2lziU6R8v/MV8jkTWhLPH
X-Received: by 2002:ac8:5a48:0:b0:560:360d:203 with SMTP id
 d75a77b69052e-5606a51150cmr99635461cf.13.1797812266087; Sun, 20 Dec 2026
 16:17:46 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213211121.1036527-1-austin.linux@gmail.com> <20261219123920.03e7d343@kernel.org>
In-Reply-To: <20261219123920.03e7d343@kernel.org>
From: Austin Schuh <austin.linux@gmail.com>
Date: Sun, 20 Dec 2026 16:17:35 -0800
X-Gm-Features: Aa3M54rfYGDWyX6VRjPsf4a-jEABu1MSJU_pN8JFP_gtQMdvUKkCDPFqjj0oQaw
Message-ID: <CABsbf=Gb7D+13jYRTP3y323t=QNJ-AW8Cb58-awVoU9CvjU3fw@mail.gmail.com>
Subject: Re: [PATCH net 0/9] sctp: fix abandoned messages, late fragments and
 partial delivery
To: Jakub Kicinski <kuba@kernel.org>
Cc: Xin Long <lucien.xin@gmail.com>, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:39=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> w=
rote:
>
> On Sun, 13 Dec 2026 13:11:12 -0800 Austin Schuh wrote:
> > This series fixes six problems in the SCTP data path, found while worki=
ng
> > on our userspace SCTP message bridge application, which uses PR-SCTP,
> > and adds selftests that reproduce each of them on an unmodified kernel.
>
> I'm going to assume without looking that at least one of the sashiko
> complaints is valid here since this is a v1

A couple were, for sure.  It took some time to process the results.
Everything should be addressed in v2 which I just sent out.  (I had
done a couple of rounds of local sashiko first and again before
sending v2 out, so it was close)
