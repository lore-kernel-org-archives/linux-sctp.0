Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831253;
	b=ALS+ZBUb3kuF2brBrmpkgPof94TL1ReqATwX2IextMxPY4/iYXLNP/e9zewuLzHsvf4f
	 d4j9OIWYUXahl6WoeR+qqDgjWb83q+RqvLhMYhOb8pcbFYLFlACDGQbza0V3zlSLaSwkp
	 qJr00EUjJIxAPfU0Oo3Ni1TH4GjyZNM20kkfAWW+rE2ehaKGnv3N3rG/WqIaSmAsO89u9
	 YklmyYTaPKiT2eK3ZZmnIycRLaDYV1AWymXGvF6ggu9t2R8dVFj+5bjHtwCr06O5UPAw/
	 ZVHmInZzMmJL989RSyFagD5Oumb1MqzeJpRRIwTUteOCDzrbYJngHFLALrDhtFUSSZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831253;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C1Bt5uOrW0GdxZKvI4201oVpRXJsXY4+dpMMhsl3W4U=;
	b=ozSzpe8rSUVelmxydYvd3AuzHwNXPblxmdt11RBjDX2R+i/DtLdUrnDipyAg3y4qlOK2
	 ZVm6kHWfMNf0Tq1oaU7d9ANl5CrwtgvIkPBQSn6tPRFzBTttrKcLTib7orscJn6AGqrlQ
	 7df9qXPfKMykgYJeqvkmOocKZVoalm1cEgb4MuxKdpx9IE1DGbUBkW8yrjcMHU4jcwBZW
	 QRiKT6W4E8pxNuNIZrrZ+ojfWvkZif0NtV1a6Rc22UvCWcvj6Nd41azRniKRpxa5gc6y6
	 XihQn/zjIqvM+oUQxCspBAzTf7ZZ2xSE0E+k7qCH4VwhiZPy7i6pfx5y6dxC+difP0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBRn9dav;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6D9606A33C;
	Wed,  9 Dec 2026 15:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBRn9dav
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21C71F0092B;
	Wed,  9 Dec 2026 15:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831253;
	bh=C1Bt5uOrW0GdxZKvI4201oVpRXJsXY4+dpMMhsl3W4U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EBRn9davUD6T1dGugV7s4R4doJyhoT+IVgdzcaGZ4wZeRP05BE6jDkhRoYgX/QEo1
	 mI9Cq5vMxoKwnLXUwXZpR1XoGPOJF3SE7tP91o5wyHRHpCpnwbXt3yX8Tjr5v5V6Am
	 EahWEZ+vGBv0p2BaTKbz3hRXWmJmCs2SjNoSYhbvVQjvUEoeExpAj7IQp1BjUKQReZ
	 WxHjyEbQF2YnZZp/bBsbUe1ITOahrP5pvtlPM1IfWhlA3WW1eETfZRxaKgHKbk7zi/
	 8r3Gz4J4Yz60yhhmau6kEnJQnQCXR/cwRODovb2K9dXM7SZDQu6J981LMtNA/IflG2
	 qmnh9h3hZoW/w==
Subject:
 Re: [PATCH net 2/2] sctp: admit remote error notifications like received data
From: netdev-bot+sashiko@kernel.org
To: kq5y@proton.me
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 09 Dec 2026 15:47:32 +0000
Message-ID: <179683125243.3148.15522037471336125915@kernel.org>
In-Reply-To: <20261205144434.28458-2-kq5y@proton.me>
References: <20261205144434.28458-2-kq5y@proton.me>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] sctp: sctp_ulpevent_make_remote_error() thrashes memory on
  unsubscribed sockets
- [Medium] sctp: per-cause skb alloc and memcg reclaim loop under memory
  pressure

Pre-existing issues:
- [High] The patch adds receive-buffer admission (the sk_rcvbuf check
  plus sk_rmem_schedule()) to only one place:…

--

sctp: admit remote error notifications like received data

This commit adds a receive buffer check and sk_rmem_schedule() to
sctp_ulpevent_make_remote_error(), matching how DATA is admitted, so that
SCTP_REMOTE_ERROR notifications no longer go past sk_rcvbuf. It also makes
sctp_cmd_process_operr() keep walking the error causes when a notification
can't be built, so causes such as an unrecognized ASCONF still get handled.

> diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
> index da899e8168d91..394f776c71d13 100644
> --- a/net/sctp/ulpevent.c
> +++ b/net/sctp/ulpevent.c

[ ... ]

> @@ -389,16 +391,29 @@ sctp_ulpevent_make_remote_error(const struct sctp_association *asoc,
>  	/* Pull off the ERROR header.  */
>  	skb_pull(chunk->skb, sizeof(*ch));
>  
> +	/* One notification is queued per cause.  Admit it to the receive
> +	 * queue as sctp_ulpevent_make_rcvmsg() admits DATA.
> +	 */
> +	if (asoc->ep->rcvbuf_policy)
> +		rx_count = atomic_read(&asoc->rmem_alloc);
> +	else
> +		rx_count = atomic_read(&sk->sk_rmem_alloc);
> +	if (rx_count >= READ_ONCE(sk->sk_rcvbuf))
> +		goto drop;
> +
>  	/* Copy only this cause into the notification, not the rest of the
>  	 * chunk.
>  	 */
>  	event = sctp_ulpevent_new(sizeof(*sre) + elen, MSG_NOTIFICATION, gfp);
> -	if (!event) {
> -		skb_pull(chunk->skb, elen);
> -		goto fail;
> -	}
> +	if (!event)
> +		goto drop;
>  
>  	skb = sctp_event2skb(event);
> +	if (!sk_rmem_schedule(sk, skb, skb->truesize)) {
> +		kfree_skb(skb);
> +		goto drop;
> +	}
> +

[Severity: Medium]
What happens here when the socket is still under sk_rcvbuf, but the
global SCTP memory limit or the socket's memcg is exhausted?

The rx_count check passes and sctp_ulpevent_new() allocates the skb
with GFP_ATOMIC. sk_rmem_schedule() then fails, firing
trace_sock_exceed_buf_limit(), and the skb is freed again.

sctp_cmd_process_operr() no longer returns on a NULL event, so the
loop does the same for the next cause, and the next. A maximum size
ERROR chunk can hold roughly 16k 4-byte causes. One chunk from the
peer becomes up to 16k alloc_skb() / __sk_mem_schedule() /
kfree_skb() cycles with the socket lock held. Nearly all of those
notifications will be rejected too, since the memory situation is
unlikely to change between two causes.

In the backlog path (__release_sock() -> sctp_backlog_rcv())
softirqs are enabled, so gfp_memcg_charge() returns GFP_KERNEL. Each
failed mem_cgroup_sk_charge() can then go into try_charge_memcg()
direct reclaim. The process that owns the socket would stall for the
whole chunk.

Before this patch the first failure ended the walk, so this
amplification could not happen. The cost was that the ASCONF
handling got skipped, which you rightly want to keep.

sctp_ulpevent_make_rcvmsg() checks sk_rmem_schedule() before it
clones anything, while here the check comes after the allocation.
Could the admission be done before sctp_ulpevent_new()?
Alternatively, sctp_cmd_process_operr() could stop building
notifications for the rest of the chunk once one is rejected, and
still walk the causes for the SCTP_ERROR_UNKNOWN_CHUNK handling.

[Severity: Medium]
Does this need to check whether the association actually wants
SCTP_REMOTE_ERROR before doing any of this work?

sp->subscribe starts out as 0 in sctp_init_sock(). On a default
socket, every cause in an ERROR chunk still builds a notification
here. enqueue_event() then throws it away in sctp_ulpq_tail_event()
or sctp_enqueue_event() when sctp_ulpevent_is_enabled() fails.

Before this patch that cost an alloc, an sk_mem_charge() and a free.
sk_forward_alloc dipped to -truesize and came back to 0.

Now sk_rmem_schedule() runs first. With sk_forward_alloc at 0 it
goes through __sk_mem_schedule() and __sk_mem_raise_allocated().
That bumps the global sctp_memory_allocated, calls
mem_cgroup_sk_charge(), and may call sk_enter_memory_pressure().

When the event is freed right after, the path is sctp_sock_rfree()
-> sk_mem_uncharge() -> sk_mem_reclaim(). It sees a full page of
forward alloc and calls __sk_mem_reclaim(). sk_forward_alloc is
back to 0 for the next cause, and the whole cycle repeats.

A peer can pack roughly 16k minimal 4-byte causes into one 64KB
ERROR chunk. That is up to 16k charge/uncharge round trips per chunk
against the global counter and the memcg, for notifications nobody
asked for.

The chunk may be processed from the backlog via __release_sock() ->
sctp_backlog_rcv(). There softirqs are enabled, so
gfp_memcg_charge() hands GFP_KERNEL to mem_cgroup_sk_charge(). Each
round trip can then enter memcg direct reclaim while the socket is
owned.

One possible fix is to check
sctp_ulpevent_type_enabled(asoc->subscribe, SCTP_REMOTE_ERROR) right
after pulling the error header, and go to drop when it is not set.
That would skip the allocation, the copy and the accounting on
unsubscribed associations. Would that work, or is there a reason the
notification has to be built anyway?

[Severity: High]
This isn't a bug introduced by this patch, but the same problem exists in
other notification builders that a peer can trigger. The admission check
only lives in this one builder. Should the other peer-triggered builders,
or the shared notification path, get the same treatment?

In sctp_sf_eat_auth() in net/sctp/sm_statefuns.c, every authenticated AUTH
chunk whose key id is not the active one builds a notification:

	if (asoc->active_key_id != ntohs(auth_hdr->shkey_id)) {
		struct sctp_ulpevent *ev;

		ev = sctp_ulpevent_make_authkey(asoc, ntohs(auth_hdr->shkey_id),
				    SCTP_AUTH_NEW_KEY, GFP_ATOMIC);

Nothing updates active_key_id here. A peer using a valid non-active key can
therefore queue one SCTP_AUTH_NEW_KEY event per packet.
sctp_ulpevent_make_authkey() calls only sctp_ulpevent_new() and
sctp_ulpevent_set_owner(), with no sk_rcvbuf or sk_rmem_schedule() check.

sctp_process_strreset_outreq() in net/sctp/stream.c has the same issue. It
builds a stream reset event for each RECONF out-request whose request_seq
matches strreset_inseq, and strreset_inseq is then incremented:

	asoc->strreset_inseq++;
	...
	*evp = sctp_ulpevent_make_stream_reset_event(asoc,
		SCTP_STREAM_RESET_INCOMING_SSN, nums, str_p, GFP_ATOMIC);

The peer controls request_seq, so it can step it forward without limit. The
other sctp_ulpevent_make_stream_reset_event(), assoc reset and stream change
call sites in stream.c look similar.

sctp_ulpq_tail_event() only checks the subscription and RCV_SHUTDOWN before
it splices the event into sk_receive_queue.

sctp_skb_set_owner_r() only calls sk_mem_charge(). It never raises
sk_memory_allocated or charges memcg.

So a subscriber to SCTP_AUTHENTICATION_EVENT or SCTP_STREAM_RESET_EVENT that
doesn't read its socket would still keep notifications beyond its receive
buffer and outside the SCTP memory limits. That is the failure the commit
message describes for SCTP_REMOTE_ERROR.

>  	sre = skb_put_zero(skb, sizeof(*sre));
>  	skb_put_data(skb, chunk->skb->data, elen);
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205144434.28458-1-kq5y%40proton.me
