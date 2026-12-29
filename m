Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798513543;
	b=eDuTJFAY0WrSitPYNponhfJAH7DyeMo2BBaWomClctnLSwiXdOekxmCBh8n1cnkh2fje
	 M3EwB7qqpwEGDS0p08du7rfd9zLgDThp7Xb1cLUQ1Axt1fWEshTTjebhAE3jZ0px6Pp4U
	 c8mjjzCqE8OMAbsScJYgXZy0Ld+muddZ+iKH1FRs6cxTDbiD8NxcE4rwpR2fvFZCLHdHM
	 Iw2gP1NTLcFUh0gI17fBo8yalmPNaSlqwTU2mNw4r/s0nTw6XazyVc3oQEUKO6oA3+OqH
	 vds3ycBHnjwr4Wkd3P9nsyee/JNhtWeUpQhsVDy2sywjZxgvOVcPr8jyLPyHijuXrRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DQnCoG5Ps1M6TOIXbISmNWgDm3fQRpejCpiae/saFS8=;
	b=vYTai9hXmJ+DmJpWh4L754+edaUvtr5IOSmHoSETMpRYbRqsEcXqh9pLxIAkcO8ulCa+
	 AowRpsA+toBVP5Otix9r5k1PTq/LgH2mxX9ID4kwVD6Qpp2wA0gIw+YAt2F4UtlLjCszf
	 HjSKnZJr82f9Bv7icwGgZKhJZeXD9XLvvjTbingbTXCOh9laAgaKdXYE9EZx58XyW/kT1
	 DxD/bfnb0Fmb94RhqfTu7EL7nk8ySS5QTyLVHbORdxJQQDS0gL8FrcaLre2CqFU2AI7v4
	 0g4o6SI8OE+RgsD4Hc+srttysZBUX4BXCUcgb1OznapKbxFAPvhDcQ+Z2oxpfquGa0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1odE2p0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870BB606A31F
	for <linux-sctp@vger.kernel.org>; Tue, 29 Dec 2026 03:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1odE2p0
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9265d3719feso41855676d6.3
        for <linux-sctp@vger.kernel.org>; Mon, 28 Dec 2026 19:05:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513542; cv=none;
        d=google.com; s=arc-20260327;
        b=bJnXwCmjH48a4H1/tk3hHL6HlCiEl2L2mKpxgDPjA9jXA7J1IxiWnj+FyvwQf/w2HU
         aaTyoQEzqL8URoBoVv7vAIrxbapm6ZsLtpJvUkiQ0btAbQqp3gKMhL3d3lGtkzs2KNj6
         RkdUfSvOg578zuMEXVYuJM0Ui5J2kovgHI/L5fFEBn2GkKc2A5KLs94t60/xI2mTUsjC
         KSnMk5gYRh4XUVsDmMDIZcqv9D8fCJTMs5AiN1PFZJ0taU0mWdhNqtK/Z2kRcY3vQ+vn
         t529FedBE+pYd77iOfQeRTKh/H+JqSHvuYvpqjZay4Y1Cfm4NAMNBmK0i87p8s4+eVXb
         +EYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DQnCoG5Ps1M6TOIXbISmNWgDm3fQRpejCpiae/saFS8=;
        fh=4qQT7709K1mEXYioiDHxcM60RdNUGJYoVlb1hyHvzEg=;
        b=kf/1LhtdNO6iW2E6yZTXauVrw+pNozntPIEb7NEOmrojSxt0cSc2wIvUcMkqNVIHo6
         c8lRj2MltWkZcRqeptSnauBd0cdAjnzoe6d/e1kIi/5j+v+WjmzuogcGLDGjcJRtshms
         cqe1eau/4J3A2sMxy1HgCwhXFNzBKn1MI0uL8xXDMwjDvSo+zYZJTuwH0sw8hT2b/PfD
         NOCtrUgJL3cGaVDHc01GB3naw6hR2cgzdKC1tum0i2oZx+4FsU9Bq3dFcaVdzx1aFfG3
         4iBFi8zLVNFKdxbRy6i9vV6lpJ2obgVfZBhl4j976AXJYAPEeUtljrXC/WWSymHEF391
         DNiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513542; x=1799118342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DQnCoG5Ps1M6TOIXbISmNWgDm3fQRpejCpiae/saFS8=;
        b=u1odE2p0SxT0uhWBexzAFt0zVszZceckRhpXLpnj6TUZfQpb4wxMDNulGlI3HhAf7H
         0+7kHTDXfEpHRXgygS9hcFokD8gdgUywWpr+7P9/QMQHIb/7oOzjc7fBF3pzfOfOe7+w
         yLzednoBBOxXMkQY8nw6xywlBnH+fwpsB8DuqyG617Qvz3M8IRVvQrskIRShzi7Q9fLa
         Km4kB6lq1aG0UgB68bsfUNDWCUkL0rV+cROIC7uu7hpyaLlzNJVAqvnMuqzWpvebfhMv
         l/vh4JLPkQEYi3eJmsW1SUvy+ku4F8KYGz/0CHIu8+KWNfGL1KgcB76M46U1fA+vWlU+
         IlkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513542; x=1799118342;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQnCoG5Ps1M6TOIXbISmNWgDm3fQRpejCpiae/saFS8=;
        b=seQHfWCY+5BubL7IFLwE7A3UQzircqSrCGRQerqq0Mj9SijxNhDqLpP+2wbCjVed2n
         CqC8pIsHG+Y05bXL76s4mvd8v/F47UEil6tWkRXwF5j/Wa3Iy+dF2yEWvrIb3i9JPC+A
         he3JiqY3CzmnknlOWEtUPSpcVp2Meb6HY2+PlsTzUZX5bZG+aPBJGDWcIbsuinIPvMf1
         9WvUOwN7rq+BFdrMEqxvJK6fhmuyerFIU2L4Wxudkmp4uoKOgdZsNwKzdZ711/G+W6sw
         03RKtYQ3bs6u+fPdviv+0fs76vWjYASAeCNcwVvAoNaZa1Iu9Fv4XYD5RgaPjftzq8+W
         vbUw==
X-Forwarded-Encrypted: i=1; AL+hErEuj0Vb6q6Y7UHxqaCoS+tIuMZERKyDW16tPnxshN1zYeb+N9FGHzjNqO3weDKzv1tyGQjFAkkjhIfA@vger.kernel.org
X-Gm-Message-State: AB4q+uE/SkhMoOrvq8bVG/srTzY7jYZzQUmj6F8C6DXsbhnwyyBy7etF
	snEJacHiLzqyJZyrFYo7bUUbvxJQRhC8WBHQcKaZdFb5qLs50OKbQxdWWSrgFUCbrk9T2mUG38Q
	QrloUzxPZSdKM29HY4/2XbTGtMDkBWyQ=
X-Gm-Gg: AZFdTZfJDW1Dmz7/iyGKD8bKrsf/8ow2pSRwQT25QrUSU1EF8zUJZvg529167TKLk28
	dDaUYjLgUyDPX4Etz5SDfaOlkgQXuFO88i6gTFdOZmn3CQjLaJDO+AI7abgU9JcX9ixEEz9FnvH
	fFcb3b/nxS86BwcctdeE3JyK1BH//2QNhHo+1OgRUAkwWi8RG+/qlcKqyE31FrOHGxqt0cr/051
	RZvhBOG1L47R0onlbZoF5c5kLkOdQiHCCIGdrLNgkThtc85tGhQEFN4jw9XSYnqvu2jVvROwJpv
	iFUlnWjN5ysThtU9obCg+EutjBNTnFGxcHZ2s8oYaqMLnV+7ASGGSfUyt+16sVEn/nizOK0untB
	7K70fSXI4AB9iAPpqsXSSzgYvlEDGHF0pKdbZvb9ZpezLUhio4BODx8Pfe41eqTQYofECahVoFJ
	oYJzr4RPM6Im5xJTBJPfk4vbAkV25Phg7P02/gXTwltp7gU6k/HBzzSgAvuCA8KpQDQzYrwkll7
	rzX4d7XEC2jA8UDuwttVamMnBZoCiv2oylZYwk=
X-Received: by 2002:a05:6214:44a1:b0:921:7f60:d54f with SMTP id
 6a1803df08f44-9249fc99905mr374673886d6.25.1798513542533; Mon, 28 Dec 2026
 19:05:42 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-2-valentin@devling.xyz>
In-Reply-To: <20261228221204.3204097-2-valentin@devling.xyz>
From: Austin Schuh <austin.linux@gmail.com>
Date: Mon, 28 Dec 2026 19:05:31 -0800
X-Gm-Features: Aa3M54qk561dAMiirrmLr2-9tN2OflTj45lQ8IiVAG69m35XdlaDYrDTXGcPOsU
Message-ID: <CABsbf=EY2_jpfR3q9L38NM0Tj13=kDhbYHPXgzGjckrcLtF1qA@mail.gmail.com>
Subject: Re: [PATCH net 1/3] sctp: copy a fragment for reassembly before
 acknowledging it
To: "Valentin D'Emmanuele" <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:12=E2=80=AFPM Valentin D'Emmanuele
<valentin@devling.xyz> wrote:
> A first fragment now holds its copy while it waits: a peer
> can make a socket hold up to twice the memory of before.

Tested-by: Austin Schuh <austin.linux@gmail.com>

The factor of two looks right to me from reading the code.

skb_copy() copies the whole packet buffer, while sctp_ulpevent_init()
only accounts for this chunk.  A packet full of small first fragments
gets one full copy per chunk.  sctp_make_reassembled_event() already
does that today, so I don't think it needs to hold up this patch.

I also ran my SCTP receive tests on this series, and it broke none of
them.  They don't make allocations fail, so they don't cover the bug
this patch fixes.

Thanks,
Austin
