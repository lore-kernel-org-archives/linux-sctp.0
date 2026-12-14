Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797280973;
	b=F98uKd11iHiGZeJG+wWjAeDbT6FiOP3aqn26DR9TNhbQQJaOi94NH9JZEyILz8YLcr9D
	 qQUA49JDqfy92d7b1geKzSiHp482fRk2doIcEC92hBjzYNsDcxQ4dLPYVYzZQZ1A2Q2cq
	 gK7TiSRZR95SAaOqaAq9nieGwuOwbrgFUfi30352d++4AhOnxrU0JQtIt0nfICeOgUAc4
	 DLYQwca4W+wvneue/JiESlBRTP4sMt25IL0XvwzvbnYqk3P2FVArSXZyi9SU0ZyVc8Ele
	 WBggplo0uKnMmIPI6z3irDtCybGgIEXiK47HWA/wf9+LdH2zS2rLvXBxM49gsnchRxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
	b=5US4JinavfGx+jOhsSo1rhZjnEPXxAJbz0OmV0+6brveV0sYZ8eac3sWR9gkJrXJr2gO
	 C8YyWwEwquSms8ZomKhcTvTmho30BfL5pYrvIAwRvW5VaHyvU5eCeulbGNfrlNzZ4MuQe
	 YCkcnWYLX7g+kKKG6dt5O3Sf+HIppL/tXHhLB21q/iAKK7oNZ1YMCo7Q0hBwDo+o3qNbI
	 Rr4HWMlOB7oPWE3ZxBF59F+m47/+SohZJJZ6jJDB1uyqj3EORoY/1P18gldf06iGqeaMl
	 xZdnHerlsw2qMUvpe5Ya6d2JyUNM3qCoRznNj6a3MFtLbGUL9+YAkWYxF5VooL6FPuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuGEW+T8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3337A606A31F
	for <linux-sctp@vger.kernel.org>; Mon, 14 Dec 2026 20:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3337A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuGEW+T8
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e9316550d7so2973b3a.2
        for <linux-sctp@vger.kernel.org>; Mon, 14 Dec 2026 12:42:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797280972; cv=none;
        d=google.com; s=arc-20260327;
        b=IhKN6rVYRF0n91aCONPDo7tgF/v7WSzf0fSho1NIT5FUwrdvtUllRbPD5+TzCGoj9y
         yGWNfAtZGt8JjTGOiXJrTedrsUNNKMUaj9t4Erb7V9HqmOSky0KJ+80OWRMuUwSQxCMt
         hzejuhzFGhm5dWTbWxc8Id1nHD4kSTfNUAxx6hcW7O0CRt0zfawfq76creqH6T84ttzO
         SxUMgzxWhIfEourRa3KVA6H6cnM9aLz9ouTrougtJgicDjc2eyqWY29Befbtf79lP0wL
         Jmm9IHm+GnqPEZLC7ta+V/RReO7P6OVkX6sX9+bzR0dczgGsc++w8i4sJo0tK64w25xU
         ja8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
        fh=bTdEqeInE65ln5NT8cp9rzhrfO2OHcclD2Lp/MfeEw4=;
        b=bHcYcUgOcaETsU22iL4HFzMNYgFX3YBKJFRn9ZgEIDgXpbotm9OSBKwuwnofr2GAo0
         66gRPAPWnysjp0iT4Fm4nIybTZneMSQuO3l8EitjMfG6IQpVP45bRS2DawMvJAZg16qF
         iIDUB/bRnireG+RVaHQN1j5bPZnONLlUahHHV6KexRlaNPPS/gQJmS8RpAxanVV7xrs/
         yTGyrNAxwxCBbfGWu2j3oGP1JxuDjCMWKvzpwqurBWaonlH+JpOD44UdB2DhliQhTHaG
         zx5kJvPgqnRV4Aq2sZ90PksXn5UohqbDnkfVRX9L0ex0nImUYi5hlUlWMlOgmt8PUl1u
         /ClA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280972; x=1797885772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
        b=KuGEW+T86rg14BwXMBDsYXXU+kV13B+GWywZPzVtfM0dKdxKJ6/QHJSRwSVEjubhhb
         hR/oOZ+mZPSZ9uN/8/Fwg6Ax5/5ecPVXFmJjeiaSqSaf100j+W8VylrOcWGut0gQ82vC
         granVRDEYN4umBuQEZBZXtKYUCHo7/BaTknBraLWPXk3dIBC24H3EWVyOFWD81hPgCnd
         LF0Z9FtJ7CqKXhWv78DH1DEpjaq/WDc76N3C/JC0hIct+Fedtbi97V44ZpwNF9e4YPhj
         02R9W0B8IhY0pFByoLmM2ynewnWXu0XBlgXDmVDbBD5KmQUzqo5P+Pb7hWvbB1xziBxi
         1UhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280972; x=1797885772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
        b=ai1MXsRxxF+dHUkegXHiGJq9l3N4uF4m7UBS6Ik+7DhSOapwBRpSBAXmnncBE69BNo
         tnp3pgWcARiWg5aa1U67kLe7/Tx/VOpBXBrYJmluBeeuZOdrJvCWXGfQS++UdQjV722t
         6yM3OEtWWeKUiwyUgbyrD7+jhAWXGNi7G1fOfWS5WIu5s33FygtFrzo/XIHC0vmV345r
         rGpKWN1GiKsp5MLZKiFfNeqZEexMBVyP33Xx/XXf+4ox6ib/EnGLbmMMqaKAem6P5VVy
         rip78b5AaF6fmeh6IWysocuck2gtSazzUPpgNu28SEmOxRfHlTt+ZA2P5h5ekJfhPnpu
         TyRg==
X-Forwarded-Encrypted: i=1; AL+hErER+ElXRdTsvyuh5y913cRbZ3WKsD8djVDdDVwgLbN+zgJp2XNIV4E1fFksjg4L7aKSH7GqXAHyuxcI@vger.kernel.org
X-Gm-Message-State: AB4q+uHdHlQxGr8dauKDiSq+EYEJmWLZb1p8uaXPrtuyCc1RsdhKFCjL
	EFjgf0ldU68Teyq/+KfwNFj/COHv3cmXkOW8M3zKIFmT4HFkDm5FBQMKN+1V9eI98u89/+kyUFH
	wl68vd/Uqe0l4DwQu40VJuUhXAyJq0Wc=
X-Gm-Gg: AZFdTZfkIuqBPBcIJ69HYrK2YH0oP0PQGVmxc5e/XWQPUNOYxD/OhrnPK0D0zjOjw+L
	Z/72kx/0QhE6h0XcUMXpplLX+SsgmBcbS42ARt9og+zTUuAdW48toUmfmJLXH1qAk2yVEatL79Z
	VgRA+7Gr/fCUq6yxJ4iio4p1v+WTNZkrLgLLMMEXWMZmzCNunhVZ4QbTlIcGl/h0C+o/iFGlHGZ
	zrWppoC3LLdeswUnk20yS6XWwTmu8PtN0fFM1iA95ea/s3CSVarJz2+VVzbzfnIv+n1pYSd5Buv
	u6baA65JIgRTrquxzkZ+keXwy2MV5pO+6UvIgTeNkPzSMSf44fbrYzRDqyR5Nf9xJ5JeRHwEVpG
	CHKFRkkhHdmjmTOIdSk8OeZYSnclcujvAV1XzA8pSDB6/BnnPicljHQRXmyjxlEMw4REz+KuplL
	jXgJx0QTzzJNjJGMWYSVgDwJm42vWLzQ6Tw0Q+lA==
X-Received: by 2002:a05:6a00:4092:b0:8e2:4cfb:d156 with SMTP id
 d2e1a72fcca58-8e9ea6cd7admr5573841b3a.31.1797280972383; Mon, 14 Dec 2026
 12:42:52 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120035521.2098757-1-pkfxxxing@gmail.com> <20261211022642.347627-1-pkfxxxing@gmail.com>
In-Reply-To: <20261211022642.347627-1-pkfxxxing@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 14 Dec 2026 15:42:41 -0500
X-Gm-Features: Aa3M54qlhTBAK8Z3U4J8gVkdCR_e7i0usE-qesKoC7Lv__8vZpbatR1YWqN75ig
Message-ID: <CADvbK_eB-PFsfkXxnaGFJJT2DvH7bwQ57xzSafps_dEFSb62TQ@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: fix use-after-free after association migration
To: Yong Liu <pkfxxxing@gmail.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:27=E2=80=AFPM Yong Liu <pkfxxxing@gmail.com> wrot=
e:
>
> Hi,
>
> A gentle ping on this fix. Xin has acked v4. Is there anything else I
> should address before it can be applied to net?
>

I noticed that the patch is still marked as 'New' in Patchwork.You can wait
another two days. If there is no progress by then,feel free to repost it
with my ACK.

Thanks.
