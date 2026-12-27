Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388032;
	b=Y5+C5UWkClEKw6e8FmHq/uJFoU1ICXgyV82Ia4CMHYK/d8EeUadeSbiQoHuW5ZcRhQuM
	 2ZTwdI4hXaxyET1JPpHDEbVtjumaaEDJwXLXluHdH8KwjczUem/qkdJ+4dbqGAn21pDF8
	 KjAcGvX92HrF5vfZJAszeGqudjKHuXiHhtR6VGK6f0N7Oazqb/m5VVHlNTDjB/AjUsq0l
	 jhQwnOxA33LPcPuxFYaGTW8BBKCTmXbG8ITEfJoAY4m+TyLQuJB+hr3OJwd7md2u01j4g
	 tmtKDGBN+7TWjyDKsmEi99Gfi+NUQStnHcEG0ubszQxX5v313s6dxTDgCYIOvln+4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lRLRHlQOCt+iVeUUKYClIflC1I71YSmeHgKvPljRnEQ=;
	b=4Emq8OYfqe/dbXUjyyUhDmbmAMA82Y0gxRZgBdLgbw/vEhplqfsZb1PuWeqFEPRZLzfu
	 OD6Gbts0P5Ms90Z8ncaLR06akatTjRGGcnQnh/s3xvmzCYfR8ImC+0qIJEzFDahFXpZ1L
	 wQvLibY9Muhz/lWbl8inVE/dcXsYHxo5SsfvALhJz4yP/NRgDOw+T7b2sVZDQkHQTJCZY
	 jFwoKoSWptPefGJGNiL6jHwD/jWERRBIjyJYX1lP5GjGphe9Ef3dWUtTDB2PFDrqpLXRi
	 VDF8ZpznpexlaJOUH7jxrWhL9g4mboiUOa9MAKQm8/uzAHb7XaHfPfnBu/ZD2utFquw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/YWQwIJ";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E99606A320
	for <linux-sctp@vger.kernel.org>; Sun, 27 Dec 2026 16:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E99606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/YWQwIJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so42272215e9.2
        for <linux-sctp@vger.kernel.org>; Sun, 27 Dec 2026 08:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388029; x=1798992829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lRLRHlQOCt+iVeUUKYClIflC1I71YSmeHgKvPljRnEQ=;
        b=e/YWQwIJruY94cO74asezzAGE//6Rz7FPi/a1WivZWeLTUymFkH2o28wBvFoDwR6dz
         RxlpgmgEEAjBhLWQLr4kgESzsrA7Mu+9JY29HZlmZf6VaXuHW9bPGBmiKCZbQG9JNhDZ
         vRQ/kt/BAnOWH4wBUw9VbgZ7bf4V6lMFtCPU/nTE0McyAapvmmj7KHaJ44qoJkqyp0hW
         vHyag3ZpO2K2mLmzVYKXISTYsiBPA6efxH+KT7lswW9bDNHW1yUQM+1sOYvpjHecJRy1
         R4dro6MpSg25r+y5HmnBRuOGaqYh39nKEImpBYa6fuedKXdh49zYpz51Dc716gdQNg32
         07LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388029; x=1798992829;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRLRHlQOCt+iVeUUKYClIflC1I71YSmeHgKvPljRnEQ=;
        b=fZCizI57pT7bOGeB5D5DhfjmjVeNr9b73r3vUgzhgl7sVKp9LdELDfDupQVn/BDocn
         D1ujFrKHPR4g90WjWCdEClOdo+EsHG4QNGb8vsjLPdbTmdqg+UX8aOU6qijuUj8hC8bj
         Av+8Mq6rgWyylQjAYl52FA+tDlgs1ra/XJ71wTJ0g3hidD/G7RfWqlunh/ID4GQh5A/U
         cksB3hKI0dUb62QaB04wIZ9/dHqw2Jic5rmd6QSGplNOhwWP79bhJBT8AzXUt63QWY6d
         fFIDDBVUtASmoSnzDsTUJbF5r6BSVRbgHqVa5iky0h3QkaiFzsT7NEitd86tj4/24DEl
         f8aA==
X-Forwarded-Encrypted: i=1; AL+hErFbCGzA2B82HOdMrOdKVf5ctyLYo+FM9Z4hlwZr3KDNzBNY5bvIjcaHRhyr1OWGgChW9xKi+iCseg3+@vger.kernel.org
X-Gm-Message-State: AB4q+uH1nR2ewkdncNTFCwlU27Nd6zI/8ETS3pEv8ENPLx123hh5C5eH
	cVekt+3wTrK7pSVzO1aF2k6/KK3IbFWvdxNErQL6pB4O5JF7Nk5TVv6a
X-Gm-Gg: AZFdTZej5mezFaQ9GcSCWwIwFdhNz2/m3Hent63KMPRsmWIZNpcH2xE2Lu58jmVkjSn
	jp7Xh7gxTIHlWF/O1eoBCJWjQJ9n4+pwn/+HHeB1umyE6pLpZ8jEKAa4SnTYWdua5YYnoLP2NO9
	aKtUKZuLMMYFVfbCMF+pN/dzV/r2qQN3wcfTQb8oMLijVxd57ZI2uDGlJExTsYSQqqDdd2Am1U6
	aUJbBWD0+TptvBepLwNBTtt/sTEpCewTrliuoEJ4FJos1FoIZASvRC027H8Xj0BGpDXpJ/OB5G7
	jHlXfxPSIiui6oKLGL+/dKsT5BUtB8CkDYeeMEZbFzKpkVGwr8m0l9KFJZMXHHEr1DkBdvm5EPz
	ujgpzMD4oI8Vuq3dVcB1y2JSoY/Nu7vxg1V53b7e8+yfX+W3HX72cjp2W+lUKwb7bJpEr1UhkAd
	9aVTUeZqd5UZ0dztIZCtS+MsSIcY9aI428g0lLlQ2+07d2VTPiOqCSnn5UhDKgFyoqENo+YFMXx
	ZML9u0zY9I30mrfF6Z5bC1grPJWiyha2zuZf6Ye2WSoVK/XDjOTDnubDYGb4n/8QCahtHwnf502
	OQ8w4RfsDGdx3v+QjMsDYRWNkBylIF+YuznlZW8fDKGgCdbNFhmj6EdGYhG/HfT8HNot8DDTKwL
	OFtA9tCdh39Q=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr207532365e9.13.1798388029318;
        Sun, 27 Dec 2026 08:13:49 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm209230835e9.0.2026.12.27.08.13.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:13:49 -0800 (PST)
Date: Sun, 27 Dec 2026 16:13:48 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Austin Schuh <austin.linux@gmail.com>
Cc: Xin Long <lucien.xin@gmail.com>, Marcelo Ricardo Leitner
 <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Willem de
 Bruijn <willemb@google.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] sctp: take the RCU read lock in
 sctp_bind_addr_state()
Message-ID: <20261227161348.670a663e@pumpkin>
In-Reply-To: <20261226235438.466890-1-austin.linux@gmail.com>
References: <20261226235438.466890-1-austin.linux@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 26 Dec 2026 15:54:38 -0800
Austin Schuh <austin.linux@gmail.com> wrote:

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

Performance-wise it would be better to take the RCU lock in this path
to avoid the cost of the extra atomic? inc/dec in the much more common
paths.

David

> 
> Found by the tests of our userspace SCTP message bridge application, on
> a kernel with lockdep.  A small program that aborts associations while
> other threads call setsockopt() on them triggers the warning on net/main
> in every 20-second run, and in none with this patch.
> 
> Fixes: 3cab2afb149c ("sctp: remove rcu_read_lock from sctp_bind_addr_state")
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
> @@ -411,19 +411,24 @@ int sctp_bind_addr_state(const struct sctp_bind_addr *bp,
>  {
>  	struct sctp_sockaddr_entry *laddr;
>  	struct sctp_af *af;
> +	int state = -1;
>  
>  	af = sctp_get_af_specific(addr->sa.sa_family);
>  	if (unlikely(!af))
> -		return -1;
> +		return state;
>  
> +	rcu_read_lock();
>  	list_for_each_entry_rcu(laddr, &bp->address_list, list) {
>  		if (!laddr->valid)
>  			continue;
> -		if (af->cmp_addr(&laddr->a, addr))
> -			return laddr->state;
> +		if (af->cmp_addr(&laddr->a, addr)) {
> +			state = laddr->state;
> +			break;
> +		}
>  	}
> +	rcu_read_unlock();
>  
> -	return -1;
> +	return state;
>  }
>  
>  /* Find the first address in the bind address list that is not present in
> 
> base-commit: d1073e098336e9e00a8621ca7b39ea029e87bc31

