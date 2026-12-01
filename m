Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092905;
	b=NIvIIlzawqacvb6pqbU2ElyvzHYDX8lz5CRUtBJUdyiy59QSD3mP7AV5JGIcjrVxkPth
	 12ySH5PC7tgqVUa39NZTPTeI5LT0XXCWUbyf3LTCmGMpaTYp8W3zvajELQF5ZHufPTWOk
	 vAg5Ca8IQQV/eKBphVdQ0Ptd401K+1Pk+UP5k+xACNSwMQ1ysRkMbp3sHT8b5AZuvf2Yz
	 TZ9hqRVixNTZIVZK9SggzGYABqne9ufSfw10G5pDNR5ppzellzBnKzFNrz1bSeaD9ftwg
	 n5QB/GeQ10Cg/OBEx3HkB0toIWK/qfVy1YOUM/rKwlOLM207al8HR/gvgOVwW/lDKEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=or4Nfa6aP/IxpUA71n8eOhQwTrVm/Hvz7/ZY7srVPdc=;
	b=dgYkLchp1PaU5JhZpG13x5IWdXCkv2j/1jiqVUNS+p9Rn0hVqPM45t1X8GnSk+uYPebm
	 eD2F3d81QlWkDM/GBSTAcOxqUe83W/cpDIVEIY2D6jieEDDL2ymGKb/YQIfJWWoCFNk+I
	 G+5NvqUSo8HNeAdhPdOgm5DIoevysgGK4SbUlzxGnGMWF3CRExs7C0GpHojg76rbcouX9
	 yhxw2bpFul6jz7PCyw8RWI8ER/4dXIlFqncYo5FIAHdudIA+FU1LKcSw42pLfLk1ZrW8h
	 JENJQrUui3fIV3WwJpW1EVhLBbzs6msWla5A5PzslpV+U1Cv/wVV+G24o9JsYivknhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ju0W/nXH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27DC606A325
	for <linux-sctp@vger.kernel.org>; Tue,  1 Dec 2026 02:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27DC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ju0W/nXH
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so6644453b3a.1
        for <linux-sctp@vger.kernel.org>; Mon, 30 Nov 2026 18:41:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796092904; cv=none;
        d=google.com; s=arc-20260327;
        b=r8GOF6rpvEpUUzvxA8bVq09mgpJMlE6k+hpiYYYPtnIon14lilNI2f4n0GGLk4cmTr
         ffvbKGr/Griej0XvFdgwW1Pz7zXW6H0C8av/0aDLGVIzgRc+/EcdTEfdzT64KgRytSJJ
         jqKl6nj7zGdyIJw5Lsec5L81mSIJoFJt13wufLjZe73sMTn7x9cSafhEvxM8mxYfboBu
         eTtyM8Pz6q5mOe8p/RkdEzPn0C2nw0+qBnxVvDEQRG0wlgCJ8Tj5kNFZdou+aG3cPHhU
         OjR/IW9pTefAVx6yPbo5rfwFt9Os0UVz+aglGcJwxDH2AhicPgPIwEVkiKr1egV5iDPp
         p/Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=or4Nfa6aP/IxpUA71n8eOhQwTrVm/Hvz7/ZY7srVPdc=;
        fh=E4dVDKKqX9yZMYiXNxmA7G60Sk4rKSdTOV4nKoNiftc=;
        b=DU/m5A/PiNNPJcRjNwKhvS2/mzTrpelqPzSry4INFQ/QAPQcTGgXR3/mQDlV+hSsvU
         yPIFnnb+K8IIVOZUYEtgQSyjj1KSQXNfryfaASFRtZXJzv3JwUfS8xcDGJrGFTkcd8cf
         IlNYhW5hI6JrH7EC+jwaGuFyO4R9pkHApoq2JWCYNJbAcRZ8zTfMTLMWIzumJjU3lwfV
         2LRKh5e9t+VBE5t9dHKnnAeNeCBEso+l/QDkIl7BHOBGWsDqWSfEm7tYa5Wx+NHKO3Wy
         WrTF240wqEOQgbCU9Bx/QPs0WyIoajeztjXA9l+zXddnp4VxqxwjXRgQQbuqlA8q9tDv
         nWZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092904; x=1796697704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=or4Nfa6aP/IxpUA71n8eOhQwTrVm/Hvz7/ZY7srVPdc=;
        b=ju0W/nXHp8c79rCwHQW+sY/YOkB07diVwR/i7ilzX43ijo5fDMNkIGBffYXTWPUzl6
         uTo/OsbnhP0e0RkTKVnGbt1d8311cx2zqg7QQJd80QPzG82GOoYe6/j8LzrscJ8lBD7I
         TlEKxHNQIhKlNxgB2h8e434Lw+tdEgXruvV/x9ppIRzQjQ05ISCuKlhv85MP3Opuk98T
         2pmdfgPGQma0xcpXmNmVqZFoTVO8SCWs5fojZ01F/Be+bke49P/6r9SChBB7QZ443z67
         tuIJ2wLb8VZnG6dnixDw3+FtKTbzC60qpb9XeYiJlPd6s8bmNUKF5b+5Nk74g0Z7Yuct
         PO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092904; x=1796697704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=or4Nfa6aP/IxpUA71n8eOhQwTrVm/Hvz7/ZY7srVPdc=;
        b=izWgWQnXmBNnm6k0YcFcNlt8OZ26uaF3kSeIOy0vleq2+Et//pAUQYZUNQWtYkdlOV
         uvzlPhmm8AtiEQZ0gx2l0zQXbWpIdl+z1KvjB0PcEwzlMiloLf/vnrb/RXHZfFO/jsze
         RTXUjxiVXRyaVhYTHBbGXM9Y0te+z1pUPlXBfNADgsfYCDpA0aO9ISgkFBZ+eK+nkLHp
         j9eHRLIOSZ5A4t25m9FeFHARgR0XGEyoEpq6fwzh0QE2798VkSQmOoyZggriZRDMZfFH
         6+hu3nf29U59e7sgSKft9jFs7qpciHT5c0LtlcQd2S+9GvC42TMtUxbOLW5wYPOzypZa
         d6HQ==
X-Forwarded-Encrypted: i=1; AL+hErF7CsSaoJ4//1FoXsU3gCVM8l8q3LJ+HfmoysXHYRhFkHCL1Ki2HgKsbk/B+siZ7PHS8wyHYeclY5UA@vger.kernel.org
X-Gm-Message-State: APuU4Z/qwqZvhbTegHr4obkB6/9k73MUGQCL6xXcz2oeDuW2HG7ccptk
	bxhXWWsMYFbR0gPMOhzGEnP8DCnF/ECdVKQuzeerkuzZjIIvO5eLYXRB3DL1ULZi7R415AXNfK8
	Ebp2ot32VilpSZ4jCokxKTtP4DDrUMJs=
X-Gm-Gg: AZFdTZctigYuyX7xhJg3xHu6bNWuWr9GEsEVLtRSrpxBTzWUTbZoeN1hks1eo+qGKw8
	+NBogTrIINMRBZczT4g6eZgHb/1eTrkpvf2kDAt+P1YBI3RpwkXsRehrdP7gdq9vxSzq4plEHUW
	j56pCJsy5MvQxA4anISESpE3DdBLLPemh1hClsDpULtWwVgLXZqRVWv+kbhK04bL+hdoiAEbuo6
	096terUb2RVl3oJaF6NwzA0zKlNijE4KeJqYhJAgu56Jbyva/x6rNWAZoyvdUI1L23QZOHyTuUx
	fojgYZnYPj7C3EvHSQA1NM4cxWiMMNeWMJNmHdeT1UJTP1Qk/KL2VtRoujCdnRGkSsPr33K1xhf
	S1RqFvr6WVuDD1I/bAZR/CFtLj0vRcChb1NDhCHT9Z3P2bj7y4NAvHx6scgEzgcItCxtDsGbeYr
	145VLdtZqoXcfFgwBr5qL9W2ClwePyOvwTHw==
X-Received: by 2002:a05:6a00:84d:b0:8b6:1f6a:14e7 with SMTP id
 d2e1a72fcca58-8c7ddfaf873mr26082156b3a.31.1796092904095; Mon, 30 Nov 2026
 18:41:44 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <112afb6053d880d08bc768ecc72853357240ce29.1795789564.git.lucien.xin@gmail.com>
 <179587870513.3135.6948385293009459924@kernel.org>
In-Reply-To: <179587870513.3135.6948385293009459924@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 21:41:32 -0500
X-Gm-Features: Aa3M54pMCo26jRio77Hs7-GLgXCFPKwC6d5k9cBJLz4jlOLc87qMY7O5LuC0ESQ
Message-ID: <CADvbK_fWETanysPD2d2qPerkC=OS30STQj+Zj7tisMmxbvZEbA@mail.gmail.com>
Subject: Re: [PATCH net v3] sctp: unshare GSO skb frag_list members instead of linearizing
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, davem@davemloft.net, 
	kuba@kernel.org, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	marcelo.leitner@gmail.com, Xinyuan Zhao <zhaoxinyuan24@mails.ucas.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 10:11=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch makes data buffers exclusive only for GSO skbs, but
>   the commit message's reason for doing so applies just as much to non-=
=E2=80=A6
> - [Medium] sctp: short GSO frag_list segment read in sctp_inq_pop() after
>   unshare
>
> --
>
> sctp: unshare GSO skb frag_list members instead of linearizing
>
> The patch stops linearizing SCTP GSO packets in sctp_rcv(). It adds
> sctp_gso_unshare(), which unclones the outer skb and takes exclusive
> ownership of each frag_list member, using pskb_copy() for shared members
> and skb_unclone() for the others. The stated goal is to keep data
> exclusive, so that sctp_sf_authenticate() can rewrite the HMAC digest in
> place without corrupting other readers.
>
> > diff --git a/net/sctp/input.c b/net/sctp/input.c
> > index 9494cfa51106c..89599fe4c2f1a 100644
> > --- a/net/sctp/input.c
> > +++ b/net/sctp/input.c
>
> [ ... ]
>
> > @@ -117,8 +153,14 @@ int sctp_rcv(struct sk_buff *skb)
> >        * it's better to just linearize it otherwise crc computing
> >        * takes longer.
> >        */
> > -     if (((!is_gso || skb_cloned(skb)) && skb_linearize(skb)) ||
> > -         !pskb_may_pull(skb, sizeof(struct sctphdr)))
> > +     if (!is_gso) {
> > +             if (skb_linearize(skb))
> > +                     goto discard_it;
> > +     } else if (sctp_gso_unshare(skb)) {
> > +             goto discard_it;
> > +     }
>
> [Severity: Medium]
> Can a trimmed trailing frag_list member end up being parsed as a
> chunk header with fewer than four valid bytes behind it?
>
> Both length checks in sctp_rcv() look only at the aggregate skb->len.
> One runs before the linearize/unshare step and the other after
> sk_filter(). Suppose ___pskb_trim() cuts a multi-segment GSO skb so
> that the last frag_list member keeps only 1 to 3 bytes. The total
> length still passes both checks, but that member cannot hold a struct
> sctp_chunkhdr.
>
> Before this patch, a cloned GSO skb in that state was linearized.
> sctp_inq_pop() only treats the remaining bytes as another chunk when
> chunk->chunk_end + sizeof(*ch) <=3D skb_tail_pointer(chunk->skb), so the
> short tail was ignored.
>
> Now the frag_list is kept. If the member was trimmed before
> sctp_gso_unshare() runs, pskb_copy() and skb_unclone() (through
> pskb_expand_head()) both allocate a new head and copy only up to the
> tail, which is p->len bytes. The bytes after that, up to
> sizeof(struct sctp_chunkhdr), are uninitialized.
>
> sctp_inq_pop() then moves on to that member with
> chunk->skb =3D chunk->skb->next and jumps to new_skb, which does:
>
>         ch =3D (struct sctp_chunkhdr *)chunk->skb->data;
>         ...
>         chunk->chunk_end =3D ((__u8 *)ch) + SCTP_PAD4(ntohs(ch->length));
>         skb_pull(chunk->skb, sizeof(*ch));
>
> Nothing checks chunk->skb->len against sizeof(*ch) first, so a few
> things follow:
>
> - ch->length is read from the uninitialized part of the new buffer,
>   which KMSAN would report.
>
> - skb_pull() returns NULL without advancing data.
>
> - If the chunk is then rejected for its length,
>   sctp_make_abort_violation() copies chunk->chunk_hdr->length into the
>   ABORT it sends. Two bytes of uninitialized heap go out on the wire,
>   and the association is torn down.
>
> Trimming a shared or cloned GSO skb before sctp_rcv() needs
> CAP_NET_ADMIN in some namespace, for example tc, netfilter, or TEE
> combined with AF_PACKET.
>
> A socket filter attached with SO_ATTACH_FILTER can produce the same
> short member from sk_filter(). That happens after sctp_gso_unshare(),
> so the bytes past the tail are stale rather than uninitialized. The
> header read past the member's len is still there in that case.
>
> Should sctp_gso_unshare() drop a GSO skb whose frag_list members are
> shorter than sizeof(struct sctp_chunkhdr)? Or should sctp_inq_pop()
> check chunk->skb->len at new_skb and discard that segment? The second
> option would also cover a trim done by sk_filter() after the unshare.
>
I didn't expect BPF to change the SCTP GSO skb structure.

The similar issue is also reported on:

https://lore.kernel.org/netdev/20261130022102.31794-1-zhaoxinyuan24@mails.u=
cas.ac.cn/

I may drop a SCTP GSO skb if it ever pulled some data from the frag_list.

> [Severity: Medium]
> Can the non-GSO path still write into a shared data buffer? The commit
> message gives this reason for the change:
>
>   "Data exclusivity matters because sctp_sf_authenticate() zeroes the
>   digest and writes the computed HMAC in place; shared data would corrupt
>   AF_PACKET readers or let a crafted packet pass AUTH on a second copy."
>
> On the !is_gso branch, only skb_linearize() runs. It returns 0 right away
> when !skb_is_nonlinear(skb). A cloned linear skb (dataref > 1) therefore
> reaches the AUTH handling still sharing its data with the other clone.
>
> Later, in sctp_sf_authenticate() in net/sctp/sm_statefuns.c:
>
>         memset(digest, 0, sig_len);
>
>         if (sctp_auth_calculate_hmac(asoc, chunk->skb,
>                                      (struct sctp_auth_chunk *)chunk->chu=
nk_hdr,
>                                      sh_key, GFP_ATOMIC)) {
>
> sctp_auth_calculate_hmac() in net/sctp/auth.c then writes the computed
> HMAC to digest =3D (u8 *)(&auth->auth_hdr + 1). Both writes go into the
> shared data area.
>
> This state looks common on ingress. With an AF_PACKET tap active:
>
> __netif_receive_skb_core()->deliver_skb()  (refcount_inc(&skb->users))
> packet_rcv()  (skb_shared(skb), so it queues skb_clone(skb))
> ip_rcv()->...->sctp_rcv()  (original arrives with cloned=3D1)
>
> A tc mirred mirror produces the same state through skb_clone().
>
> In that case, the AF_PACKET reader would see the digest field zeroed or
> replaced by the HMAC the receiver computed. If two clones of a forged
> packet reach the same association, the first fails AUTH but leaves a vali=
d
> HMAC in the shared data, and the second one could pass.
>
> The non-GSO behaviour existed before this patch. Since the commit message
> gives this exact hazard as its reason, should the non-GSO branch also cal=
l
> skb_unclone(), or something equivalent, before AUTH can write in place?
>
A legit one, although it's a pre-existing issue for non-GSO packets.

I will address it together in the next post by moving skb_unclone() to
sctp_rcv().

Thanks.

pw-bot: cr
