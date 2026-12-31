Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798679496;
	b=5ap2NFsCuMOF9Tp74KKydG4oQFXj0fGjjqo8fYEuyCr46EAd1BSI50mfgzyn2+xRGx2m
	 Z7obn2DFnvVYQOPxzlVVJW3MsS5MehEj7Wd0T1TnkO4vylANXasSjoGU/Lv2qhAPQfU/B
	 GGlsMViZ535Ngv4/MBLaNOfRiNlVAEMLmDZvUuPWCRfnQOX+qxi4oAB4w9KlsVhwAUXlO
	 8OoKja9EGaTWxEIES5Ic/+vZ6L7SQXEDCZ8HrSnKyaOztNaOUDhDBwFkqRrBMZfLMhXZv
	 CK+2Nj3yD6OhuYErV2K0cSvD2BQBa/9BNTNaiWr+k+RKtHFvHDrfVA8jMpUGKU05dbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
	b=DZsxAJ7dS2Kt8ZbEM7j7duWzHd6tYKFkcDIrYEXNfcwogOQaKib0hBHDb+dHKoFZbDn1
	 S94B67s+W7gfcOTIeDoWOyGsDUyReRilke9cjPD43F4iRANz76g5qmVBhKP+2CNVhAzob
	 OFMSC2Km+wv8I/l3XDHw6Dye72NaOPNhdS+NrQcD+MhjEhoT8AaC/9eoYi2/Cmx1CgWyq
	 EFYdTCgED7eFrqJd1M9qVlOmegJffTJ2z/Ec8btsLUTP2WfEUSW1PSvQNdlBPk8jMRwUc
	 igvSqy0QPBT9UJJDK2yYyMBU1Kw87c8mc19A9WBplR+hDxA2oKST26syOCsKxYgm0Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcEhbvbQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791AA606A683
	for <linux-sctp@vger.kernel.org>; Thu, 31 Dec 2026 01:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791AA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcEhbvbQ
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so8293921b3a.0
        for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 17:11:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798679495; cv=none;
        d=google.com; s=arc-20260327;
        b=m9K/K/187T9mk/onJN5te+9YN7k/rHnad/ks1V9DC31cyg6lEmqCUJs8IEUU2pKX+k
         TsYHOgxKGlXQ6JzenTHUR4tkDf3tVM6wt3WpG2oZUVt7CgyXRjThasehLuKjxW+SOG6j
         8iiE1ydIzmxtwKAF7LIZdw+PWfUztIFuNrCYjLsW4GeAeHLix7ZtjhfhbVGhaXp/rorc
         cy3abFlViI+B6oA5ECeZPKzsMlYo7hxk8Oum2pCk+nw02koEnCnWWyRuYi+PmUQJGtTm
         Zf+A2p31I7G01KswsLKVgtWSihd3Eu9/j4/S7eH0WIKQK3tZQlIOPKhslLvciIuWRnzx
         YhSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
        fh=GNIrJaiJc0d3TZ+oHLb88cy8trdRg4NqOG8TT4EuNyY=;
        b=Q/kFN6sNYnBAtvYDSlWI/Upcpt/qLqJ1BrpBjXPkJWKg6zJdUxStshRfQKreMDLRV3
         Uy0Bx2Ogl/SaoPIoIc0kJh7KVLAK0xl9tmcxLSG4nnDJr699IqabpKkXDQed7vr7KQCd
         sU3EWVMcHqLR3dcGIg6iX3YWV6UOteKEMwydTSvlHmGNTaTvE0gwItz3/89nkccfgsHG
         YNLO4KEtp9+A/n1CgjbVPA5NoM+N1RjRGR7Lgp3uXRPcsvBGGKQxmiya9eV0W7JKHuMV
         yzDn4D6OKl/JH3U1aOOKF3/bXcYrxX/EfzXcqHm9yaZ4t2o2DCMDS2O+3HV1yZCPecqb
         jAnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798679495; x=1799284295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
        b=FcEhbvbQ5NPMpsNwELSqKw/pqIytInuPfI/P6OKKy4Jq7pNpfMGNN9r7DXBRaFpUFJ
         osyYq0yr8otIOJrxn1w7Jbi0tf0GpblzVy9lJ3JwUgOlcwr+8y5wUaKm48O65Cd/vp7A
         H3+vUyKkphT8rYe+8lM5/3I16CzDWRLgCY3Zb9ep8AZPanXcnGVmcHEbGe21IHJhY5kw
         TRS4AunhDsk3WKBE++y8xMRKLez85uWPMSVPMAHsuDL3dmlUxu+9aK/Dbr2JvF6N7JpS
         BMG9IzFd7rzSrp9jI8QWZ18uw8i5a5cutGH+7lWGkJ+yKAYwoXqYTCzmdCnSoxAGArKI
         R6IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798679495; x=1799284295;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
        b=y6+o9bIB4OsMv5LBMhSFS3cF4NGlzwozEughclNKskCM1Y456ebyi5Xo0zEMHQIbOb
         yBW1OpTo/hNyG3uLBhsS1oOdF67BcX7Aqwg8kGDTpODbFq7AA8KRvifnA2S1esB3sAsd
         AvPsejpBp6Mr2tB1JhIMdos4bjQeLleSDKGlT09nWr40okqwgtn3uHzvgTi+XQ6mEAOZ
         4L4qGhOuUaPXMBJA1EhcMQ/0vcuQ2fHbqLdI2NRxLz/HIhpXB26nTJyo8qhZIMGujaBZ
         +uGB/Jm42i2XFjKn5CXIoX+1syG8V5n4cffnzK6TWVSW6csjXjq/QNKRDYgOJUufzB2n
         qVmg==
X-Forwarded-Encrypted: i=1; AL+hErFH3eBinaU8cVSYu7ADTkNiiyK/U6RnZLnu++cqefj4/RGq4/ScjjEuZmVFwlxENlKg3S9Od3wqjvMu@vger.kernel.org
X-Gm-Message-State: AB4q+uHVT7lPKftimrRLk3Y8dpcaxHlSEWQCqMd3Oz2xUSVL1vz0sYJJ
	kpKbCh2uNvO/N1Tl6EUqXHvh1d6HElsjoqhQcFOmiEGOp8ATiye5mBPWj6S9kARWLv1b506Aufi
	uWnt25GHRtGBYOBURh94NQVBKkKPcDfGTDK8K
X-Gm-Gg: AZFdTZeGRlUdMS5/cBGB5vBWxzktIWiIeuHGN2+P9o6oazEU04RFpy0rAdh3I++P14u
	CYxcNoXmZ7IfApPbucFsTdO2676k5C8im5itcsAM80AGPOOP4ZkGPfdIKTvrSbOOtARsCH5Mn5o
	PtZOM+wM3hXnpbfU1cGoiamvmoWTskAad+ORPzlQ54E1TFi0921rf+0TWsNLGPGGmyiwvQRzSHl
	Zw0vjvTvkvL3n8PYKhC+c2i+GiSrAUhk3TiSqHkIQ2RzQfl41VuJxYbWdZvJphsKOCuZVZNp1VE
	dDsRpZI9Q2KTDUYqBHXjABPpgNfIQ3jRTBksoFDzv0XfyY+8hgwl7t82VI5RsNNxqHMxj9CziSk
	s86WrhQKhAppMWUXrdni9QoExlHT+kcGNU1XozVG5Lkv+PPu88HKcnnyCBo2EklUWfaneVkXmbI
	jwLrPs9zCjGiFUrb6AZSl6tVt3TISIAPmEU/j/i37Jjr4/n7nNfmpKGg==
X-Received: by 2002:a05:6a00:4f93:b0:879:2178:b312 with SMTP id
 d2e1a72fcca58-8f274dca539mr21648798b3a.21.1798679494706; Wed, 30 Dec 2026
 17:11:34 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226235438.466890-1-austin.linux@gmail.com>
In-Reply-To: <20261226235438.466890-1-austin.linux@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 30 Dec 2026 20:11:22 -0500
X-Gm-Features: Aa3M54rmzAxIN9OFmO7dXmTlPycObtzFfySabwBZzPo6lqbM-onFvN2FV0xP4sg
Message-ID: <CADvbK_cojusAiNF8j4os4OySWirK7FF85MR95F_JmbCyQp-nMQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: take the RCU read lock in sctp_bind_addr_state()
To: Austin Schuh <austin.linux@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 6:54=E2=80=AFPM Austin Schuh <austin.linux@gmail.co=
m> wrote:
>
> With CONFIG_PROVE_RCU_LIST, an ABORT that arrives while the application
> is using the socket can trigger this warning:
>
>   WARNING: suspicious RCU usage
>   net/sctp/bind_addr.c:419 RCU-list traversed in non-reader section!!
>   1 lock held:
>    #0: (sk_lock-AF_INET){+.+.}-{0:0}, at: sctp_setsockopt
>   Call Trace:
>    sctp_bind_addr_state
>    sctp_sf_do_9_1_abort
>    sctp_do_sm
>    sctp_assoc_bh_rcv
>    sctp_backlog_rcv
>    __release_sock
>    release_sock
>    sctp_setsockopt
>
> sctp_bind_addr_state() used to take the RCU read lock itself.  That was
> removed because its callers were thought to always hold it, as the
> packet receive path does.  But if the application owns the socket when a
> packet arrives, the packet goes on the socket backlog.  release_sock()
> processes it later, without the RCU read lock.
>
> We found no way for this to cause more than the warning.  The backlog
> runs with the socket lock held, and addresses are only removed from an
> association's list under that lock.
>
> Take the RCU read lock in sctp_bind_addr_state() again, as
> sctp_bind_addr_match() and sctp_bind_addr_conflict() do.
>
> Found by the tests of our userspace SCTP message bridge application, on
> a kernel with lockdep.  A small program that aborts associations while
> other threads call setsockopt() on them triggers the warning on net/main
> in every 20-second run, and in none with this patch.
>
> Fixes: 3cab2afb149c ("sctp: remove rcu_read_lock from sctp_bind_addr_stat=
e")
> Signed-off-by: Austin Schuh <austin.linux@gmail.com>
> ---
> The fix and this message were written by an LLM coding agent (Claude)
> working with me.  I reviewed them before posting.
>
> Tested on net/main in a virtme-ng VM with KASAN, lockdep and kmemleak:
> the reproducer above, sctp_ifwdtsn.sh, sctp_vrf.sh, lksctp-tools
> func_tests (v4 and v6) and the bridge's own tests pass without reports.
>
>  net/sctp/bind_addr.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>
> diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> index 31737f144c7f..0b20dac2df1e 100644
> --- a/net/sctp/bind_addr.c
> +++ b/net/sctp/bind_addr.c
> @@ -411,19 +411,24 @@ int sctp_bind_addr_state(const struct sctp_bind_add=
r *bp,
>  {
>         struct sctp_sockaddr_entry *laddr;
>         struct sctp_af *af;
> +       int state =3D -1;
>
>         af =3D sctp_get_af_specific(addr->sa.sa_family);
>         if (unlikely(!af))
> -               return -1;
> +               return state;
>
> +       rcu_read_lock();
>         list_for_each_entry_rcu(laddr, &bp->address_list, list) {
>                 if (!laddr->valid)
>                         continue;
> -               if (af->cmp_addr(&laddr->a, addr))
> -                       return laddr->state;
> +               if (af->cmp_addr(&laddr->a, addr)) {
> +                       state =3D laddr->state;
> +                       break;
> +               }
>         }
> +       rcu_read_unlock();
>
> -       return -1;
> +       return state;
>  }
>
>  /* Find the first address in the bind address list that is not present i=
n
>
> base-commit: d1073e098336e9e00a8621ca7b39ea029e87bc31
> --
> 2.47.3
>

This is actually a revert of the commit in the 'Fixes' tag, which assumed
sctp_backlog_rcv() is called with rcu_read_lock() incorrectly.

Acked-by: Xin Long <lucien.xin@gmail.com>
