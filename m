Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779212;
	b=VA4xeJ9sAwW/QzEQByG+54dT2RpR0dacxCh+DSYNWSVr+voQVQjJZkDgiVswjF+7WY6b
	 r3nqJayfuVhUV1EgzlcV/TEEZGvoOCzDXa3XOxsN8ZRqoCKdp3h9aWxB+z9y5aYV7WiNf
	 YpKsbVJGb6mEmkGCzzOQWsWmlDSek/gjfB99tBjG7dSKoOh9wwfzIVD2OhVedzTfNdblJ
	 gRFZIu3gnK8WNVnEmdRjOlaNmxtJntNSW/RUWzlBcVp9+yTwUIzaovWVQAQbvrdgfKioI
	 8O2TFV/4d9xF9wT1vY30vmefiPMIcN1hJaBvLd+KFSQhBHNKZrPtbnNV2wfCkSlXkcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779212;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u0TZokz46hI7QUHZcvsXwjRZwDxjRcipcrd4cnh5dFo=;
	b=qH48zGycXyOQqNSZcpYlwejIrXBHiL9cqz5yVDOvoUkSjGMOLBjO6+ktQnsgszCYSGoF
	 85Ic9GsnavJmaK2SZxHAW9ozrK5DrHUjU6HYCgDqjZ89KoaGV4BXrK9F3XYvdxgOiAETm
	 tNd97HOdyzToT76p2zOSlkUwNV5lrjih0efrPGHN+if4MTc8IN0RHCmHHSJ+WF2XUhenL
	 RSf1GYBJ2rxSRi5UWXvcfdoHPPeLJ70GIDaWY4AQOZDdsmySHB1TwBgVBnqQ2JOE3LxVK
	 X9FpZnRt3lkg0u+vudKPCjOpDi9Cz3YqyxdmBJuyF+a6xb8UAbraczyJuZUDQ7h7l6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8+LbyGl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37249606A31A;
	Sun, 20 Dec 2026 15:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8+LbyGl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89CE01F000D9;
	Sun, 20 Dec 2026 15:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779212;
	bh=u0TZokz46hI7QUHZcvsXwjRZwDxjRcipcrd4cnh5dFo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l8+LbyGlUJFyVpZHJr5emAbZVZEG+SsJ1OhIuZ32lWgqsyE2f/aKHARl7jfpZWSOl
	 ZWokQg1jQS62zUHOkoVM1jbpz9wIhYBFw0ExTMCGNDIgOinyL3hP7WQQbJETFp1bt+
	 Y+TlC/CXy8XsV1HQXh4IFWsWhONn5jPl0m69M9IS7JzmFE72YKQ4Sqv1/r0BpLEsa0
	 fofhF2l3LAQ6m4fB2WCoQr4RyXVDDvDEZjJZ9o85SUTB4E2OZRmwKqkoBiF6/gE+V6
	 ikktyHz2sVoSJ2Qv3cEmS4Yc9jVLjo97HojwU0r1LB5UMy+2Hzg3rWe7cLnyl2O2F6
	 okDr0jK6yPsIg==
Subject: Re: [PATCH net RESEND v4] sctp: fix use-after-free after association
 migration
From: netdev-bot+sashiko@kernel.org
To: pkfxxxing@gmail.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 15:06:51 +0000
Message-ID: <179777921110.3147.17268079823052618083@kernel.org>
In-Reply-To: <20261217030320.1656545-1-pkfxxxing@gmail.com>
References: <20261217030320.1656545-1-pkfxxxing@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch moves the "does this PMTU actually lower anything?"
  filter out of sctp_icmp_frag_needed() (net/sctp/input.c) and into…

--

sctp: fix use-after-free after association migration

The SCTP timer callbacks and the ICMP error handlers now recheck
asoc->base.sk after taking the BH socket lock. If the association has
migrated, they defer or skip processing. The PMTU "does this lower
anything" check moves from sctp_icmp_frag_needed() into
sctp_transport_update_pmtu(), and asoc->base.sk is now published with
WRITE_ONCE() in sctp_assoc_migrate().

> diff --git a/net/sctp/input.c b/net/sctp/input.c
> index 9494cfa51106c..555695718abf9 100644
> --- a/net/sctp/input.c
> +++ b/net/sctp/input.c

[ ... ]

> @@ -372,12 +372,7 @@ static int sctp_add_backlog(struct sock *sk, struct sk_buff *skb)
>  void sctp_icmp_frag_needed(struct sock *sk, struct sctp_association *asoc,
>  			   struct sctp_transport *t, __u32 pmtu)
>  {
> -	if (!t ||
> -	    (t->pathmtu <= pmtu &&
> -	     t->pl.probe_size + sctp_transport_pl_hlen(t) <= pmtu))
> -		return;
> -
> -	if (sock_owned_by_user(sk)) {
> +	if (sock_owned_by_user(sk) || sk != READ_ONCE(asoc->base.sk)) {
>  		atomic_set(&t->mtu_info, pmtu);
>  		asoc->pmtu_pending = 1;
>  		t->pmtu_pending = 1;

[Severity: Medium]
With the filter moved out of sctp_icmp_frag_needed(), can a PTB that
lowers nothing now overwrite an earlier pending reduction in
t->mtu_info?

Before this patch, only values that could lower pathmtu reached the
deferral branch. Now every ICMP_FRAG_NEEDED or ICMPV6_PKT_TOOBIG value
is stored whenever the socket is user-owned or the association has
migrated.

Take an example where pathmtu is 1500 and the socket is user-owned:

  PTB mtu=1200  -> mtu_info = 1200, pmtu_pending = 1
  PTB mtu=9000  -> mtu_info = 9000  (the parent commit dropped this one)

When the owner releases the socket, sctp_assoc_sync_pmtu() consumes
only the last stored value:

net/sctp/associola.c:sctp_assoc_sync_pmtu() {
    ...
		if (t->pmtu_pending && t->dst) {
			sctp_transport_update_pmtu(t,
						   atomic_read(&t->mtu_info));
			t->pmtu_pending = 0;
		}
    ...
}

sctp_transport_update_pmtu() rejects 9000 with the relocated check, but
pmtu_pending is still cleared. Is the 1200 reduction then lost, so the
association keeps sending oversized packets until another PTB arrives?

> @@ -410,7 +405,8 @@ void sctp_icmp_redirect(struct sock *sk, struct sctp_transport *t,

[ ... ]

> diff --git a/net/sctp/transport.c b/net/sctp/transport.c
> index 6ea55b9fbde45..2124e73f7e794 100644
> --- a/net/sctp/transport.c
> +++ b/net/sctp/transport.c
> @@ -404,6 +404,10 @@ bool sctp_transport_update_pmtu(struct sctp_transport *t, u32 pmtu)
>  	}
>  	pmtu = SCTP_TRUNC4(pmtu);
>  
> +	if (t->pathmtu <= pmtu &&
> +	    t->pl.probe_size + sctp_transport_pl_hlen(t) <= pmtu)
> +		return false;
> +

The relocated check also runs after the SCTP_DEFAULT_MINSEGMENT clamp
and SCTP_TRUNC4(). Was that intended?

A report below 512 (including mtu=0 from older routers) is now raised
to 512 before the comparison. If pathmtu is already at or below 512,
that report now returns false here, where before it went on to
dst->ops->update_pmtu().

Neither change seems to be needed for the use-after-free fix. The
commit message only says:

  "Skip socket error reporting after migration and check PMTU only under
  the owning socket's lock."

It doesn't mention that filtering now happens after the value has been
recorded for deferred processing. Since this is tagged for stable,
would it be better to keep the original filter ahead of the deferral
branch in sctp_icmp_frag_needed()? Alternatively, could the commit
message describe the behaviour change?

>  	if (sctp_transport_pl_enabled(t))
>  		return sctp_transport_pl_toobig(t, pmtu - sctp_transport_pl_hlen(t));
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217030320.1656545-1-pkfxxxing%40gmail.com
