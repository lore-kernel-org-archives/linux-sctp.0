Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214614;
	b=5oaHMwKMRH0Q30tgum52AS15GvcIaMjMRr4AH/HvTCnhpj4qFjnS/gaCBz+1OjkKOCrg
	 Z6ko8uZCbExBwSbn6fDEoUX7MywSN/9H3YcSjAEXx7Sh3jQIrQT57ge5cSjNOQylh59xF
	 T1OY79iYcx8OKoJv5EA3uabgW+WVNI+3ida8/QkEHgrwkR4SYWPj3R/ti9qG2JU/H6248
	 DzAmA6GjPu8nCU/+bsx97JaPySJBLZByl6J/563vNjXGR/ViWpLBL4/r/qQ08M0PZqIhW
	 6r/CW9L4zYB4RRMEwcBRwNedGWGF94DDSNKPpYcj834xhSZNvLRjDU1QufU6/F11CIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214614;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=sgWUoPcaA330np81yKxPZfUJ42EOKjXq9k+qoVJbC8Q=;
	b=IhFTj+vqNEDPVfsvLgX+PWr2lHJnjJmKRavBu0k0rcdcJ+LQaogMDeGWXzbQDAdeMsXF
	 fZbFkEeyMzy2ysMmpLJx7R9kmIeUEt18HGJKCwkx01jx68S5XfRtSJN4i/QLph9zIWI6a
	 TZWGJmw7ixAKwuyq/VPlUacWYtWkkAkKwQaABmPPgA+8XzPMH1gHrDf73/mfXYQ+dljVX
	 Dss4CHdWFvBJxfxcxZOxHPmOEqtmXpZeT2gXvh8jOEB1WVH9k0jfz9xiHK2Vb6FlD8A9V
	 sTBh5O2Y1pqT5oRAmEITHYAbCZORsr+eknxPA3pgviE3fPJBqUij43xlLsbrjMfYSbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FozrmHn6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0CF606A323
	for <linux-sctp@vger.kernel.org>; Wed,  2 Dec 2026 12:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B0CF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FozrmHn6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796214614;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sgWUoPcaA330np81yKxPZfUJ42EOKjXq9k+qoVJbC8Q=;
	b=FozrmHn6CfdCKzJJcxWpqeivUEZwTsSg+vHlgXqsae+7kFKO6b9v25bf4W2oVt0ebPwYEF
	Fm4v5VNxkUPhWhfa5KD7h+rnPw6kggj5auMlXJp7HqqkvepNWVfZS0DT1wdTkap5ZVZP7R
	oYaLftK5CF/DC1dd4InN4Trdf13PSSo=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-513-vNEqn6FMNjqzMPYKJbdiXw-1; Wed, 2 Dec 2026 12:30:11 +0000
X-MC-Unique: vNEqn6FMNjqzMPYKJbdiXw-1
X-Mimecast-MFC-AGG-ID: vNEqn6FMNjqzMPYKJbdiXw_1796214610
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso88314075e9.0
        for <linux-sctp@vger.kernel.org>; Wed, 02 Dec 2026 04:30:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214610; x=1796819410;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sgWUoPcaA330np81yKxPZfUJ42EOKjXq9k+qoVJbC8Q=;
        b=pjYsB6G5AhkQTYfwESnN+cNtx+amDEdBjA1scEaX3hAkmRYmoQtYxaErKG1fYAVSbm
         3/eKeFQrm9LQ/omz/LSxsZhOvXcTqd6LquwFKl9Sb/lGdWJd0nCMHChY70CpjUtQjhyM
         Rg9SjK2pFmonsIeF37nTnCSWB2cPRWGZEJrwXcxMfG6KvPzEkR0a6cNnfiscq6o853mB
         0rHXYA2bYH+j9QFqUI9/Sv7u20UvaPnBvc4c1NSLtnQ9FmWw120bjO4hK2YVpF2FGqhe
         6JJugkE3DgSayWsi0TtYakrZyp45WAwU6kjR39aVzoWK2kI8fcPfWDnI3Vk3uKmOv/3k
         3N/A==
X-Forwarded-Encrypted: i=1; AL+hErGJMieTOHLpB2y4PUsqRPy1hS/GEiS37gvi2MN03l/84UDyNrY0Ju4s6cBQ97dqyo2XcbOYfLY9mx99@vger.kernel.org
X-Gm-Message-State: APuU4Z8gQZjoXU6SayC0PiaDMjB7fgxyJ+nXIbdCk+TwrZU/3UIaqRB5
	475V38IMNiCDkFt1+evpM3cObUiKLVLVKlvq6ABy6qgYLmQa607SZXrvbfZZ+x6XY3vF8I2Wt8Q
	MnvwZ4OsKPJSJDI5xlMSTZoiQZU4y0/EPHz6YM9FOOLU0M49hjRxbGc8tRgyyNcY=
X-Gm-Gg: AZFdTZdBROpsR4u3V/F6cjVi3A2VtjiLjkFx3AMmLcxAV6mvg4J3BuGpQvJWIvj42x3
	hIWkPmHgNpO2KGgkLqZCdS16a2T+j6RDgb8+JalieJvtFhyi0OQeZV/beuoEF2leQAhfP3I4G1+
	nvcFgFHG1sQqX9IKP8Ie5x8Txyoo5idiy5idgfoE3SslW13/EsBMPg/teuidbjqKH/tYAk7P8NW
	iCU3JF4yUOpu6AZftEwwTOdq0sstXnZ8LqZf+3S3+v4JbV0+gLSOvDQ/mR2vTocCJyu6IZzpHz4
	cLG2j3hNpd3Y1Kr8V41PCa7Jewy7MhdxvrXcSMOSGSRiaHTdOPV+1ZXLdFA4X/mHWUM2tTgHDUc
	8C13eJGsYE9ZUqOS833lhLlHpBKTLm6k42Y0KU0FZ6qNN93eXSN6dH11uWm63mtnqJLgY/lmXav
	2F1mNLDtikO22ED6/5QV//DalFEq5FLSH3Qa6gdhI2sH4=
X-Received: by 2002:a05:600c:b8a:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bb88818156mr791224295e9.16.1796214610277;
        Wed, 02 Dec 2026 04:30:10 -0800 (PST)
X-Received: by 2002:a05:600c:b8a:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bb88818156mr791223475e9.16.1796214609761;
        Wed, 02 Dec 2026 04:30:09 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1724853695e9.14.2026.12.02.04.30.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:30:09 -0800 (PST)
Message-ID: <f9f9fec5-e197-4d4e-808c-241b3ef6e499@redhat.com>
Date: Wed, 2 Dec 2026 13:30:08 +0100
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] sctp: diag: fix stack garbage in IPv6 scope_id
 during dump_one lookup
To: Xin Long <lucien.xin@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, davem@davemloft.net,
 kuba@kernel.org, edumazet@kernel.org, horms@kernel.org,
 marcelo.leitner@gmail.com
References: <7cc69548f249ff63527a663c22d9dc918d3c3e84.1795621751.git.lucien.xin@gmail.com>
 <179570816138.3135.14968815049241245107@kernel.org>
 <CADvbK_fMso1BKZrdX54zph5ZbCgsmiecCm7HS88gA_PePPwRSw@mail.gmail.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CADvbK_fMso1BKZrdX54zph5ZbCgsmiecCm7HS88gA_PePPwRSw@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bZiccRtC50d6pNOOqV0-QSQ0wqWc8eMN1g1Ywo8k0Z8_1796214610
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/26/26 21:27, Xin Long wrote:
> On Thu, Nov 26, 2026 at 10:49 AM <netdev-bot+sashiko@kernel.org> wrote:
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 0 · Medium: 1 · Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [Medium] The commit message justifies the wildcard scope_id with: "The
>>    dif check in sctp_addrs_lookup_transport() already filters by…
>>
>> --
>>
>> sctp: diag: fix stack garbage in IPv6 scope_id during dump_one lookup
>>
>> This commit zero-initializes the laddr and paddr lookup addresses in
>> sctp_diag_dump_one(). As a result, sin6_scope_id and sin6_flowinfo no
>> longer hold stack garbage. A zero sin6_scope_id then acts as a wildcard in
>> __sctp_v6_cmp_addr(), and idiag_if is used only as a dif filter.
>>
>>> diff --git a/net/sctp/diag.c b/net/sctp/diag.c
>>> index c2a0de2adf6fd..564a5b51e6ce3 100644
>>> --- a/net/sctp/diag.c
>>> +++ b/net/sctp/diag.c
>>> @@ -433,7 +433,7 @@ static int sctp_diag_dump_one(struct netlink_callback *cb,
>>>        struct sk_buff *skb = cb->skb;
>>>        struct net *net = sock_net(skb->sk);
>>>        const struct nlmsghdr *nlh = cb->nlh;
>>> -     union sctp_addr laddr, paddr;
>>> +     union sctp_addr laddr = {}, paddr = {};
>>>        int dif = req->id.idiag_if;
>>
>> [Severity: Medium]
>>
>> The commit message says:
>>
>>    The dif check in sctp_addrs_lookup_transport() already filters by
>>    sk_bound_dev_if, so scope_id on the lookup addresses is unnecessary.
>>
>> Does this hold for SCTP the way it does for TCP and UDP?
>>
>> For TCP, connect() to a link-local peer binds the socket to the scope
>> interface, so a dif filter on sk_bound_dev_if is enough. SCTP does not
>> seem to set sk_bound_dev_if from the peer's scope. The scope is kept only
>> in the transport address:
>>
>> net/sctp/ipv6.c:sctp_v6_get_dst() {
>>      ...
>>          if (ipv6_addr_type(&daddr->v6.sin6_addr) & IPV6_ADDR_LINKLOCAL)
>>                  fl6->flowi6_oif = daddr->v6.sin6_scope_id;
>>          else if (asoc)
>>                  fl6->flowi6_oif = asoc->base.sk->sk_bound_dev_if;
>>      ...
>> }
>>
>> On the dump side, idiag_if also reports something other than
>> sk_bound_dev_if:
>>
>> net/sctp/diag.c:inet_diag_msg_sctpasoc_fill() {
>>      ...
>>          r->id.idiag_if = dst ? dst->dev->ifindex : 0;
>>      ...
>> }
>>
>> For a link-local peer, this is in effect the peer's scope interface.
>>
>> On the lookup side, the call chain
>> sctp_transport_lookup_process()->sctp_addrs_lookup_transport() passes dif
>> to sctp_sk_bound_dev_eq(). For an unbound socket (bound_dev_if == 0),
>> inet_bound_dev_eq() returns !sdif || l3mdev_accept. That is true by
>> default, so any dif passes.
>>
>> With sin6_scope_id now always 0, __sctp_v6_cmp_addr() matches link-local
>> transports on every interface. sctp_hash_transport() treats two different
>> non-zero scope_ids as distinct. So an unbound socket can hold associations
>> to fe80::X%ethA and fe80::X%ethB on the same port at the same time.
> This is very uncommon.
> 
> I would rather NOT set sin6_scope_id from req->id.idiag_if to support this case.
> 
> Even if we want to support it, it should go to a separate patch in the future.
BTW please note that this kind of changes - broken from day1 long time in the
past, with little impact, are net-next material at this point of the cycle.

/P
