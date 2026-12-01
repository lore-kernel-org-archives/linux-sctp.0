Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160477;
	b=m6hDFsKDnN9ou/Mi/uOabl5tX8rw6gc3RkpziEk+pup3KjJKL0Mxu6ne+RdJhlut+mUO
	 PJzFRhto8qiTG7gfCjvZC2VgbHkVhlRPhtT/kP/+mfpNcka6tybHJCze1NLnD8tmxnh2O
	 Mi+cC1ryTzQjPAB3M4VbfY6H6US4QqfJeOBNEkGk2rn5OsgTmfQdTPVqD/G4J1NvVEKYE
	 63iNDdvEG4NkDvouZQKyr54W9wnG22HpazYmCbyrDSAMKjXhWWMXySgp32vvPI/AOAuk+
	 jN/7VuFq+y+Xxp71nemkV7Na7fjegoV2fQOuG264olBnPrJ2J00YQPi4gM64u6PV/4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
	b=3CAeGluHtNH+zCdUE2Uka/OWM4W3KDtYoBChyiyPufjYRqdEbKKsKJ/2TlOo60QhB1+/
	 oRnL6MW006oqlFu0YVpRHpItBzlgnEOTacKP5N4f1jTuKumyOxySRTVynuK2T7ymrthjA
	 HGGAjc+xOYXrSF2aKYCXtR1l4dMtd7DxCTFiRDmQd+ISFp9q9HWyeogsD0P3EMbytZ+K5
	 jywWbZ8EjRZVxeYE1vb4F9Nd5ipExTcJn0iKC7b++1Jj7I72sbTu/EaWcWra1scwZBrHi
	 ImHflZprUr1x1S95eeptIMEPe/+R2iux+HTBS0t67tv/IeOjhi8Msqk5pQLE+w1OIHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJX76FR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A70E606A322
	for <linux-sctp@vger.kernel.org>; Tue,  1 Dec 2026 21:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A70E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJX76FR4
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2274173b3a.3
        for <linux-sctp@vger.kernel.org>; Tue, 01 Dec 2026 13:27:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160477; cv=none;
        d=google.com; s=arc-20260327;
        b=stP+EEJquM3nJfO8mgMqM8sjR974g9xBABRlEOy+SPE5bFXdFBL3ukVYS0cC6AmAVv
         Mg8wv39dY7b2cC/mORGMo2WvNgW7OAZ9ObDDCII2iE1sJ5PcUJ7BU55sv7OUsJUnBZYr
         nkljRgRUbnZvueV17vzagIBNQz5aZAw1ILcIzpZQ+jrJuQVfyDDUn/HO9UzvHdLdW0Tp
         1oZ2fzLN73V26Sxqk7dqvfzVk6hKTm04rd3vArxWrO27FwvDW0Wy12VuokzvHCmhvgL0
         OiPfI1Hf23cOgv4EzjKVENPon9Ad7MbybqsP7ZU7KRNd/cL2hP0izpGQPSwWAp97GO6u
         MpDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
        fh=mzUqpNXdsIOxAzl3rKCORgpcLEy63HVKWG/ZuOFbbMI=;
        b=mROyq7JXyqZl6daYeMqNMNmT2pHxXYHvaIoKzv1LCoX46OkP2OMtjaYxWXFYMpmELn
         qUlU3nP9spI+lqEGVWe9vbElU+VyiDVMmR4gjFEvQiMFdsoMzhbnsxiwzKUlfCfxD+dy
         n/Q7CNZBSmo4B6RI3Zc5hLNQucVOHWefju8GycEXBEEASLE/ix90Baumn9NbjCe/Fk9B
         8XNE43LuMaqLf72NofMI0mWRn3tNgAIMn41R1kh77UBdtvdyUIms71XGsp+F3i4ROQqW
         QZ0kzQ50Bv1FV2Q0SIxv3jkysAEc7GaSxZn/5rKKNVvhaHnrC/z8XNZjxVgZvORAHzHa
         SS+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160477; x=1796765277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
        b=bJX76FR4NJo1eL6k2gkg4C9X6v0eNgpkJiQjuHTY/Zvyoh4cCBK5UDaipZavMqxULN
         6KxFhln/xd/B87uTXPCKKRBoXeTHnOKgnSXokWU/PFRJ+dQ1GINv9NQg1W+NTJo8LvWb
         Z06LHg/vf8qrtZwSi7zXiClEPZbIUkw1Jt1dRSoTBfYyLHY2ynbbBENhvihWBvYEzLau
         tvl8ismI8nHgWWJry4d309KJMWWcyAvokciA9gG4aBp138g8YPll/xNuYIfR1kJhc2I3
         uY5Xv0oghp7wEjBh1gdqU7m/Xcym+4J/qnO1oIcOgvQeLdqTe3GjY5mbv9teznXEuAWp
         Bmcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160477; x=1796765277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bN3rEzkb9DTJW/qzlwcI0LaAxhoChSGnGzmsSonYbWw=;
        b=DQhtRHpDk4XnHmdQs2gfpNRMHyxwD/Vsuc944xeKY5RjkDfebDkAFjv0CA5s9UIrPf
         5OkwHJfaTV+YjKYhyXqho6XoAUBEnreDHMKUJKti4b0wd8L+7aU6XvnmnuHJ18Q8YrJT
         lx+Re4fVBFd9s7WFxQw8hcFv0HFU/OgD/BWIxgShLmdUqzXaRX8kfcrRnxkBcPQ6CT5F
         g4u1DGbri9YBvwf2sgp3yR1KtY7FkYVKwFE2iyYymvvrfg7oKfL3jYPXZX563S7bGhJc
         R869VToVUpYZPA8lfWlkhdVj6JSe/PVRrKVIYgwe9GBIVGzdJb6mjRUIfW8viTpCWKGk
         Ti2Q==
X-Forwarded-Encrypted: i=1; AL+hErGHcdmTesQkxwJEjiFV9tACaDaSYns4vF7PlVQN6AgvfLjQ58uwENzL9HiPXEGs5mWTDS3xQsHkaBCe@vger.kernel.org
X-Gm-Message-State: APuU4Z+MvymwRHsZzketw/X16C+Vkh/zt0FP5+77JU4ENii1adu1BESZ
	znbY2DfItyrSCO5VM94ehprFIqe1r89ai134nq5i58bga9w19hKIRPY4/mUquC1jqBeOjrVd2FA
	Fj6VMDvOHQ8Q/H7aIpYkxV0MfgH4R/uw=
X-Gm-Gg: AZFdTZe3KFqSkLwdLXHJ40ZaRXc4/nx50ZSJNQ9k32Y+6f1mPnBvLhwdC4aosW4sHod
	Cqgiwj/dT47I1osg9Nroy1Ilg6BIP5wgkD4dJO8hK610P5MBz7bedKFzQsxAyN8IoZlXVg5x0hk
	+Bs7Hgcm8CpIHNqbmJ2KaWNqShU8bREv5sE6Yd2tAChUpfVjP/fROvtApRzhI3nvWVjKV60I500
	a1RtA5tlhoFcwp5G94G9Cz0i2ELVVp+Rpn7khPCfqADoUt2o/f5he3D6hDHWO4uUZP5mpZ5OW8r
	M1Phm6LO7OFWzeIpNeVa3KKMtmC6s0hU662ZXlZYFraaYq/yYxPvc0GBeoFyHbutnwRaMrafYK6
	laenM3rebdPTjv8tKLrNSWe2zpnN8A8PJfuULq1V5ewsWkplInlEs592tj9SGPdQqrOJV2a8YDz
	x5XrM/wGPnGwz9YeBophg3az7hrfcM8eeRa80=
X-Received: by 2002:a05:6a00:b43:b0:878:38af:1970 with SMTP id
 d2e1a72fcca58-8c87dce532cmr38173401b3a.60.1796160476748; Tue, 01 Dec 2026
 13:27:56 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
In-Reply-To: <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 16:27:44 -0500
X-Gm-Features: Aa3M54qNCgAf3bXpjoEKvHEwAcaUdkfFZwDfErlLKevqjmEuFW3oLGvjjR0ONRc
Message-ID: <CADvbK_d9ZcdX-3ZNMBRynG0FC0LLPJceXGSfYv0+TtGcGs16aA@mail.gmail.com>
Subject: Re: [PATCH net-next] sctp: improve memory allocation patterns
To: Jamie Bainbridge <jamie.bainbridge@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:42=E2=80=AFAM Jamie Bainbridge
<jamie.bainbridge@gmail.com> wrote:
>
> Much of SCTP was written before helpers such as kmalloc_flex() for
> safely allocating structs with Flexible Array Members.
>
> There are also some instances of allocating an object using the object's
> literal type as the size, rather than dereferencing the object type.
>
> Use modern alloc wrappers and dereference types where appropriate.
>
> Annotate sctp_auth_bytes.data[] with __counted_by() to enable checking.
>
> Use a macro instead of magic number in endpoint hashtable creation.
> Only set the global hashsize if allocating the hashtable succeeded.
>
> Tested under KASAN with tests confirmed by gcov to exercise this code.
>
> Signed-off-by: Jamie Bainbridge <jamie.bainbridge@gmail.com>

Acked-by: Xin Long <lucien.xin@gmail.com>
