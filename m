Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659917;
	b=yoKj+NxPKWKUvpSP0/O/JKrZueSW3XCir+Z0vSAX5TAzHfZNuR9n2tHCk9GbMrvg3vG5
	 02viuKMxU4Ek858aNqtK4J3TBsO1UvfczSsrSXvUCb7oWB44AMxS7ToUIIp5ReY6Blx+1
	 OOyhS7+5aK5/n197y5lou3bhjQgsX7T6rfa8tF19h4qExH0ybCl0pu5iRVnyRLqNe64zp
	 C8iFyWUsuzqZJPGQnfJ4sXlhKnPxL2ZaR/2ZUG4Jm0jeQOUW1/5NfEAFxw9KUhnGttQOD
	 aKPttcLdyxw4t4IlmsfVy7MchowvHi8gRr9LvWtb8HncpRBTv7OmoOiu6hYjBZXb+Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dYtzk1kQGoFVuPme87msDkmzeuB2Gxp4ijJ5Zhjilmc=;
	b=m7B9lPyNWiNeQj5Vd7z4cw2UPTn/eIJ1DEk226SjzheggJJOuZui1c6zaYJdgDjjPPDC
	 Og0wedy8aVac8H0SEtB7S1AISjdBfF801bCRGu8Xu5+CihX6MzjBfSlbAXy8HSyiWQZMU
	 HSKj8ClJVJ72wR43sYN3edgHfVU6080lUMMw0aPJh2CzHho6Z1LKj1x8bdqFrVFI1Sz5U
	 cyGHOctCflNeABi2fWugLCVJlsLiAC0CpIUAfA+Wg/g8RJXlpyPmgvr3mBKh5gBHuTjsO
	 nxDZgdSmR8lSGasL4+BsgMUb5b4gwRDPBMFBuXl/C8K8yeATkHBcB6hn8LfasFCBHhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX4+nvUF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE2C606FC75
	for <linux-sctp@vger.kernel.org>; Mon,  7 Dec 2026 16:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE2C606FC75
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX4+nvUF
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1847458b3a.3
        for <linux-sctp@vger.kernel.org>; Mon, 07 Dec 2026 08:11:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796659916; cv=none;
        d=google.com; s=arc-20260327;
        b=NDEh/XseQcz7kwJh/uEfoRehBIOMDmrc4tX4s1U7e3OECRH4ultT7IWZvSr1uXDRQ+
         fB+t9LexZLHiQUczH9N3WDPFVdpINF8QollamKax4tBmaeSwzEi9+9NldgV1IqWzCsKQ
         FiaqzZOAar2uEkPkUbOwlxDj/WbSwcy0S40bQSMBBrQzNxWS3Wh41UX28/WXCG5U9mYD
         Nd2QhT7ACC+0fwN3ObPfIAUPZ3MQMmqrEOYsYDfeSuR+wQa2/CKYnArQgcWK46fPwQ7r
         8Urm0ux2cTnDrRAlcJeiqBs8ZvkICbr0fYBXigQM4fJmCWdCLnzXJNI60L+e000YPqUI
         /zLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dYtzk1kQGoFVuPme87msDkmzeuB2Gxp4ijJ5Zhjilmc=;
        fh=XXIpJU7SsVsy1UJRVfLeW+SG/axuxxfW+WIPguzJS3w=;
        b=MVV4CTIsW+VDFFToCb7D4X9StbhZLuWkyKo7SFicd9KIXVkDUUe0/LAzfeXZCR1qZw
         GaofJcA76ntegB3UXtyMejeb9TJaTanSQSeEf+nDbzvVpKKwxFB+NLozHIKLNhXQj+L8
         YPerTcDkj6hiOr2aCPrsmStzqGzJuHh4oW3u9K1fnEUFE0ZM44M7C3hAhohBugnCOYTW
         APze8XZqIjarnkj15rjtUCIFTf814pedrq6Sbkx1YwQMAchy90XDC64h0TLDH+mB0pfE
         bb5XqwmeHcwWbZHMp8u2u2yv8JL1jq9f1WSsIXhUhQ8CF5dxedXj+fUAYGGB0eClaZKp
         HOkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659916; x=1797264716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dYtzk1kQGoFVuPme87msDkmzeuB2Gxp4ijJ5Zhjilmc=;
        b=JX4+nvUF3k+CG2iholSmYwGZ6vBd1MQoB91skn+mRIZnEt7jn/yuIIrwWzyLNOwJah
         NZHrWwWBTfVTzijk6++mEqZ7AWKFTh4gw5mvxeFqt8NQe9DnT9HhsSHPMaI+9ux356Ls
         K0q+wmI2AjfJljB6O3FFxWYgeOrZHZxG/vwUXlXUstWEeCd+Gd/LAvQTp+zdo8PdK5cD
         OKLbtVcNeMOOl0WWx+7EuIYkLmf26pQrABNkH5lP7MgWRCnL1I44OZVpyMEn7kLGnN6X
         Ymb/vfTHQJyahvhe6kd7p6jBVawBREBYgeEZ0xhN4CPO5nvY8M3EEvV1epLvwwVWtdDS
         slKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659916; x=1797264716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dYtzk1kQGoFVuPme87msDkmzeuB2Gxp4ijJ5Zhjilmc=;
        b=2PQpFVEAVvRV8p1Dkymc/nsp6j66wU9jHuEfU46K6RYpwK65x98pNQyianuvz3lJUk
         VCTDz48o3vysQNJwdouK9bO3p2tdg0rPdPoZIkaGvAGtuH8q/ujOA2I3eYwS113AvtYG
         jONNT/kkuj7uCxmzEpyI+DnTMF3SNFJrUIy2EnLHSBOLq6uUQ+xFpmFEaJXUQgsZp6E9
         L8WE8AztARpWAvH21GY1bE/Ffl3cC9Kj9K5kWnoFCwNAFCR96hQpJm+e6mBYM+XLq4+3
         eKM5dxeF6w2UTnFNiQA/w/EAfKUoEfLL1OsHYq9SvMudSZm3kxKzjUIMugFcLQmw+Qel
         JvuA==
X-Forwarded-Encrypted: i=1; AL+hErH46IpBVBoWiamGwc02cEpqEXIvai2cZhVRQcUEX/1viIulE7LIZ8aFaqiEHWe3yzUT8pwmUt8x/qax@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ9LaFXF10Bt0roYyYjAos0phmZQ3CKKD97oE7Z9x3Pmt3vCZd
	hTWYTLhTEfNWBQdTU4AeKce4agohXR1Aunlmzbw6rDeaWir5fgXVTy54U/YtwWrrOcrjk49JleO
	vA5J1+ajykrnYoGmvdfOvTU3xSgbV1MY=
X-Gm-Gg: AZFdTZdHTwOuSr1fTMfOC1UyoHtHpIMhHU4DEmYRaV3mN833SUbbVQBlGoTjnjmhZ8b
	6v4mEpTmRWHkl9RpnmZInkRgomPiQL/p1cPVXKEvDLKHwCeDMAYXYyqqt8zMRBqYABgDb1UxzzX
	APFYG1oa+2O5u84a39qzJ1Sirvz87eoRRv2GgqVVdFnWeBgWSdndWp70ked/MNGg9Z4e5WpL9Nc
	/DtOLv+QmKJPMzD4epiaB/PwI+n+HhqC3tgwNwhabNA7WcBAuLB9cvgYI9zRwzihWS/38apx1ln
	KqP6OdeJYSZtVgQZj3Tvutoh+wIAIeGAyFeqUG+oygo9fsXZAmb+Obyr4lMl3OfGIKJpuGXRtdC
	U5EVRdibfRDZqo2+nGSoDvb+cZEXOqYTn3WhjqJonOcqKLc21pJiSKBuXDRw2iYkV5t4j5/zQ1H
	s5IPhsY3cjZzAQvrrlXUNEj84YIJDxgU8EXQeR
X-Received: by 2002:a17:90b:2dc3:b0:3a6:f1d2:57f8 with SMTP id
 98e67ed59e1d1-3b5e0537a71mr9280542a91.2.1796659916078; Mon, 07 Dec 2026
 08:11:56 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202165010.50048-1-bugs@stellman-greene.com>
In-Reply-To: <20261202165010.50048-1-bugs@stellman-greene.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 7 Dec 2026 11:11:42 -0500
X-Gm-Features: Aa3M54qmKmoBo8i7W2jjUJQf3JODOGtplDWIRTkU0iqoRjcN4ssAg0FOkLaRwUw
Message-ID: <CADvbK_fvg4J1C4JEothfZBFDpKRtb2iSnTOGkw+a4_1k0K3w_Q@mail.gmail.com>
Subject: Re: [PATCH net] sctp: validate the Unrecognized Chunk cause length
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:50=E2=80=AFAM Andrew Stellman
<bugs@stellman-greene.com> wrote:
>
> From: Andrew Stellman <astellman@stellman-greene.com>
>
> sctp_cmd_process_operr() reads the chunk type inside an Unrecognized
> Chunk cause without checking the cause length. A 4-byte cause passes
> sctp_walk_errors(), so the type byte is read from past the cause. In
> the case run, it comes from an ASCONF chunk bundled after the 8-byte
> ERROR chunk, and asconf_capable is cleared.
>
> Check that the cause holds a chunk header before reading its type. A
> short cause no longer disables ASCONF.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested only on net-next 19c484e12ed2 in arm64 QEMU with KASAN, with a
> debug print added and an injected ERROR chunk: asconf_capable changed
> from 1 to 0 without the fix and stayed 1 with it.
> Found with Quality Playbook
> (https://github.com/andrewstellman/quality-playbook) running Claude Opus
> 5; the fix was drafted with OpenAI GPT-6 (Codex).
> A reproducer is available on request.
>
>  net/sctp/sm_sideeffect.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
> index 35f540fb15fc..e9c77577dc0c 100644
> --- a/net/sctp/sm_sideeffect.c
> +++ b/net/sctp/sm_sideeffect.c
> @@ -997,6 +997,10 @@ static void sctp_cmd_process_operr(struct sctp_cmd_s=
eq *cmds,
>                 {
>                         struct sctp_chunkhdr *unk_chunk_hdr;
>
> +                       if (ntohs(err_hdr->length) <
> +                           sizeof(*err_hdr) + sizeof(*unk_chunk_hdr))
> +                               break;
> +
>                         unk_chunk_hdr =3D (struct sctp_chunkhdr *)(err_hd=
r + 1);
>                         switch (unk_chunk_hdr->type) {
>                         /* ADDIP 4.1 A9) If the peer responds to an ASCON=
F with
> --
> 2.53.0
>

Acked-by: Xin Long <lucien.xin@gmail.com>
