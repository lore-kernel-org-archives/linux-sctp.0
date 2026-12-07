Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661441;
	b=4doIDZREwPoLQd08l+jB2sA9jdjExq4VeUaCpIn4EMr/Jr7y5LMkFlc+JCbqB7hpVlHB
	 Hmq79JVPeRb71lz3Yik/Q4RH4uLG7tkMsbYYtlGmJ6IEB/6WxtZtuxX/cYN9dafwE1fd+
	 kqUranjTmqEFPQmKsiRs1VhE9kAyajuxBF24P3gwzQmyaV3Fya6TM1+WN+M09S2/PCq4u
	 Hfcy87F73VsAOSAlvfxZSegNqBRhEsOy2xl70ZHsgH+0PuPbp9+NNy4GG00VzIUzjLIPU
	 5g4qiRLM1evLPe2FDpzXhxmZ5W5as4jfK0z7OdTaNu4Z0IIGB+oYEsn+teHATEeQyyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4RnfqiggJ8Nl3iWCSwP7NeMKyUq0hX+yuZ2PtE5m4F8=;
	b=zxVvMsX4+k1ZWYpIf0k5AI9P6nZ2SOy6lkFD4Z/BD8zDZloR6Ui48OGo18U58l/5o6Vb
	 v99dDEjYrKRi/1sTDyZRThTvkcx5m2bnQ//vkrSb2Fuxg3g2S0jy65eOctbuCDccO4rsq
	 8y8vjuFQgihJllxm3KJfUCUyVJbS8OeseqAy+YaCoVfdLszviFw3JwTYXArOouLxzf7cx
	 Vr8kGTXkf6keZwnrryRODMFHFz+f6qCuacQFHP/YyTsy2whHOsmmLvuR9n9LEBJ/yX/n4
	 cqWUd2gUEZVYL6MrHSmODqoRPCxPXq1IueH3JFPBlGq5XbHD2nDoVExnGay6pqv/2cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdWOjRjz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268E9606A321
	for <linux-sctp@vger.kernel.org>; Mon,  7 Dec 2026 16:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268E9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdWOjRjz
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so1698541a12.1
        for <linux-sctp@vger.kernel.org>; Mon, 07 Dec 2026 08:37:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796661439; cv=none;
        d=google.com; s=arc-20260327;
        b=mHi5IrDh29W/Gqvga990c+0Uk/GI5f8XzaXPTq6vhohGSF8EUGVZwkK7l9cl63Gbmg
         C5Z0j3gSpMFCUe3847RU2TavOrOJ3fkjpHbbjAYDqHymtJhoWFvXPgzgHS57gzxsgHdF
         ms1Q/md5TfX3czMRs6azlqMb4Z7RHeb/TfYoWEhDhmr5mToKaJiJ+3BvYOUl9qIdcEZN
         FdBDyMKTQq2DB6uRCfuxIHE82+vJ3GLK2IHLXjODlvpjPVeJ37yFeqEZCf6f4vybrpbs
         DnHPdZ1F2ifD/AZgjQs9260oAQebjVtcZ+no8kE3hhKGEMQQegxRSje8k3K/OErhhb61
         KBHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4RnfqiggJ8Nl3iWCSwP7NeMKyUq0hX+yuZ2PtE5m4F8=;
        fh=91rqR9oF0Rg6OMYOkjDntC3hXkYYymodowH69opoF0E=;
        b=p768K1mNwbdt/zVTnoSogqiju3GFN0CwvaweySw2RvWaE2fvlv/EGWLZK/FUZ31uFH
         ysOYBxpVqecbEScdBTEoMz4BohgbefqLsV3EtEf9JatFRgWmPrk63V6rV9i/1wDfd/Ky
         L6iG1Y0hXm8/GeKFJIWk1xrEh/t5ekKIJBYtCw8KzsuEDhdbW6RB4r4eA92NF4LdCtq1
         4fCQEYNl0J+wU+xhXZQRMhn8ri0R0wp8lMhZF1vpLmGG0QFMxJHC4bOb7S/Ps7R82Bcp
         grgxhGC0HsQj4jJrj+joFy7x1yvjU0gUM2SYWwX9mW0FZ6PtArYijptaGMAXj/6XKwTf
         zKOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796661439; x=1797266239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4RnfqiggJ8Nl3iWCSwP7NeMKyUq0hX+yuZ2PtE5m4F8=;
        b=TdWOjRjzG/e8J39kL0cT9cmS/cy8ASQzw1UMWzvfDvt6AxxP7pstTphI0xE5JIjn5O
         X8QB4DQ6JxL0qCPV+YX1EI+1N4zsJRqtebFQbsgWhT+qc0QqA6b9Jm6PQ+X708C1wKHA
         mKucGdqWLWCDy6QLxUr7hgFJZwJ/MRY3OsdDgNfoRqkTm1CV3wPScljo+OFWgRDVe8TP
         9ZrxgeIRvRgWpWR0L8YPbkD7JtoeAJ/xkHscOwQkKV8EY16jKyVKnoKqES18VR8XY+v+
         noqoSucLG41swoSKWBJFRE7keDoJWhv64sNCpWGABNhRN1xI/02LS/C8AguAuRQbOlMY
         Ty/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661439; x=1797266239;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4RnfqiggJ8Nl3iWCSwP7NeMKyUq0hX+yuZ2PtE5m4F8=;
        b=xm8IRFVABwFqZpBNFiGNEJ2eDXOo8nhHeLX8GZStZzNW6SfRxBjZeEzWs/de0BH2p2
         2dDBPCRhqu3XsT6HT9+3V0VEIRYtCGClU3QXV/53+WWvB01KjPq3GK0o/ABj0YP0V4Rw
         j0/JuKqdHWpk3t3Yi+tucmHPSG4jW8bed+RgHlqy1eV9HpNBTp2DEocFhb9jocVQdYkc
         UzinwGyryNQ5DPhjQ9AIsuCq6eNQFplaKJN6NPrFNyP+ykre36Du+gwq2lNXxDIYqByR
         +Nx62qdv2bXDXSHB4TkLcLcUQ0PrSph/xuKK23TPvBAxp3cQWECDxbnH6ay5Fl7kq0KN
         1CBg==
X-Forwarded-Encrypted: i=1; AL+hErECC+I0eu+JaTLUl808rSD1GY72ao5B1kAkWxz0obQnrXGaHYHc/SxW7rHh5nEEReNGyF8j7+QEbues@vger.kernel.org
X-Gm-Message-State: APuU4Z9+W5kDILnkalJ/r8ok5fL7y4Z5hq7QJIJDPvnxuZjwlgI5VAhT
	d6+leqzIX5APOCcLtCO0VWx7cWvY1tZpeJGzls7yYYtVF2RfrGc2oRdU9lP4RyAkhkeiCFFXfOD
	tD2IHR9Q2Q2ht2k0IKKKTRO1vcJnj4rryVzM2z7o=
X-Gm-Gg: AZFdTZcr6IsZILOCDuMLgThH0d5pUhgo6MuH0Tyzikq4il6d656hbRsC/93CMSLQv+t
	5c102LvLJK7XniFf/wlO4ImP3Co7hTRtunv3WwQr02fLJWNI/rAHpO16LJzVdXbggvd7helP3Ys
	IzzGemp4S8Sr79oNuMwJx0zXB2mEwEGv4H0ww6aGjp4HHhrrXKCrmq2vpV4MwJPsN8VTjQ535xX
	0EgRt7XQceZsEsHgRwljRP/vWNzJ0kCvKU3n5aIvmR2YMy1lwnilSSbk8xAkzXC2WPeWCAC7OUj
	WCVWu4QlIuBIFbHudf3KHX5GW456bUdRtYVbHTNEcq2TD/BPr3tnbBBDxURHylUwWHw/Vop8XNk
	pkP8wYt8o1Yb5GXolWLsPrCywhaGmHavwaNZVcSTzdohozDTtMJDLi+U1rKmWqpP+uTowMHH+6O
	qTdpTniQva1CJ0Dl9jpUKTFiIzXdEeDw8QrLUF
X-Received: by 2002:a05:6a20:2585:b0:400:78ff:badc with SMTP id
 adf61e73a8af0-41561b3221cmr12318661637.47.1796661439262; Mon, 07 Dec 2026
 08:37:19 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179634185399.673697.10672277502364413487@skku.edu>
In-Reply-To: <179634185399.673697.10672277502364413487@skku.edu>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 7 Dec 2026 11:37:07 -0500
X-Gm-Features: Aa3M54r6q31kNNJ3UNOAveAt7S0SWMlfg_Vis8WhAulSvvPz4q9scNsVIr0MrvU
Message-ID: <CADvbK_dJLdrymUmumqMa0o7v-DasEywLtg1nSahu22O0jYKAJQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: use GFP_ATOMIC for ASCONF primitives
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Michio Honda <micchie@sfc.wide.ad.jp>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:10=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> wr=
ote:
>
> The auto-ASCONF address work queue invokes sctp_primitive_ASCONF() from i=
ts
> timer while holding the address work queue and socket spinlocks.  The
> generated primitive wrapper passes GFP_KERNEL to sctp_do_sm(), so transmi=
t
> allocation can enter reclaim from softirq context:
>
>   BUG: sleeping function called from invalid context at
>     include/linux/sched/mm.h:322
>   Call Trace:
>    <IRQ>
>    __alloc_skb (net/core/skbuff.c:705)
>    sctp_packet_transmit (net/sctp/output.c:604)
>    sctp_outq_flush (net/sctp/outqueue.c:1177 net/sctp/outqueue.c:1225)
>    sctp_do_sm (net/sctp/sm_sideeffect.c:1826 net/sctp/sm_sideeffect.c:121=
1)
>    sctp_primitive_ASCONF (net/sctp/primitive.c:198)
>    sctp_send_asconf_add_ip (net/sctp/socket.c:695)
>    sctp_addr_wq_timeout_handler (net/sctp/protocol.c:648)
>
> Use GFP_ATOMIC for the ASCONF primitive.  Keep GFP_KERNEL for the other
> primitive wrappers, which are not called by this timer path.
>
> Fixes: 9f7d653b67ae ("sctp: Add Auto-ASCONF support (core).")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> This issue was found by an LLM-guided test generator used in our research=
 prototype.
> A reproducer is available on request.
>
>  net/sctp/primitive.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/net/sctp/primitive.c b/net/sctp/primitive.c
> index 782d673c3fba..fb35db712202 100644
> --- a/net/sctp/primitive.c
> +++ b/net/sctp/primitive.c
> @@ -48,7 +48,8 @@ int sctp_primitive_ ## name(struct net *net, struct sct=
p_association *asoc, \
>         ep =3D asoc ? asoc->ep : NULL; \
>         \
>         error =3D sctp_do_sm(net, event_type, subtype, state, ep, asoc,  =
 \
> -                          arg, GFP_KERNEL); \
> +                          arg, SCTP_PRIMITIVE_ ## name =3D=3D SCTP_PRIMI=
TIVE_ASCONF ? \
> +                          GFP_ATOMIC : GFP_KERNEL); \
>         return error; \
>  }
>
> --
> 2.43.0
>

The better option is to pass gfp to sctp_primitive_ ## name(), but it's too=
 much
change, and should go to net-next.git

Acked-by: Xin Long <lucien.xin@gmail.com>
