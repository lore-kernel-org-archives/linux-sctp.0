Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485408;
	b=IXzOaAVRR7l5od7kTFy4gsBMUercHsxbnJ8nrC19Akm8+QqyA3tn/do8AZSswryWNJkE
	 8BAPnuZ3d/hKD2vofUp6PndbTZxCAI2B616ttjxTPm2qRzUIpkzjCPBQqNzhHN+VxKlQ5
	 jFbGDIkT1jwn8uF7Mmci0V12qQj6AacEYCW6tOQZrUCLAPgUg1DAwVIP9NDmTFGs70ySg
	 dH3cpTCj0vwsYuuAaY3oVZ9hx0sC579tTpNGz/S238oqkdNs/T5aFkNlEnh93LYUL7/1E
	 o0/+TDLZI0ChKUkCMGvvlNimlf5PzYxF4b8+URQoBAzCVgF+lo/xHBJicgEyezsKSIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485408;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Y+/5GxaEzDOGjXYqkr2rILOWJW4xQ25nyCdplS+nbIw=;
	b=DIeNIQfMS5+UTnPZH4ogXo5JwTlxQimzCi1HCtNfaQkPmsMRTZQY1/5pUAryHPCsr5VU
	 oLF37dKnUNEjIx6QECeThNU9g1qekoMKz2NMoRSE4Z5EuYHVZikqlojoZXaDT+MY+CE6W
	 bZmNypw+OVotyZcY5Dr7GZSCAxfwHsJ5UAIYkF/oGJ86Xt7U0wpD1XUUjCJrMw4gIkGGg
	 qR7aP/QxndVUUMCzslDz11CdV/NNJPF1cPjXHSDNx6Z3CYci6+IJKGRUjJE/ose4PYi7e
	 xPVDBsAYFRcVgnOV57UR72mkwm+bFjyqbiMJ7Rus3tISsd/sDz4nAsSLiQp/cq1N+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1lnnVds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673BB606A31D;
	Thu, 17 Dec 2026 05:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1lnnVds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A95D1F00936;
	Thu, 17 Dec 2026 05:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485408;
	bh=Y+/5GxaEzDOGjXYqkr2rILOWJW4xQ25nyCdplS+nbIw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K1lnnVdsIe7QwAAxZfINfvLAVWDD55TnkBVhCEHz3wKOyAT0Jq088ZSbhY117IRSL
	 lSyAHP6XoxAj1YphNt1V9eIK+xvyg9u0sJ1dk6Sifg6btwEayC9lM0FO4akXSF+UzB
	 VMJluNwgb3ThX+4+yxaONLcYTtnjrg0rx3oY1Oq0bvOEo5nZBIca3qicwTjhvKFJXx
	 DVDfVuvBv2hKYw8sSgJgysnjoLkp1v1jFt6NfSDBEPHIRa54FEenz+A6PlgVpjG78A
	 D1EdNpxHLzClCuXeou+1I1BwipszqafNQt7cH4Tco4f7OLQYoHMpPWe+0wG4E/x8W2
	 jfN5oPHdinlIw==
Subject: Re: [PATCH] sctp: validate flow labels on transmit
From: netdev-bot+sashiko@kernel.org
To: foresthhys@163.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 05:30:06 +0000
Message-ID: <179748540688.3147.13152482387167297761@kernel.org>
In-Reply-To: <20261214142903.790373-1-foresthhys@163.com>
References: <20261214142903.790373-1-foresthhys@163.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 4 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new check in sctp_v6_xmit() (net/sctp/ipv6.c:238-248) calls
  fl6_sock_lookup() on every packet that carries an explicit flow label.
- [High] The new lease check in sctp_v6_xmit() runs against skb->sk.
- [Medium] SCTP accepts an unleased flow label at configuration time and
  reports success.
- [Medium] Every other IPv6 transmit path reads sin6_flowinfo only when
  IPV6_FLOWINFO_SEND (SNDFLOW) is set: udpv6_sendmsg (udp.c:1580),…
- [Medium] After this patch, the same transport flow label is checked
  twice with fl6_sock_lookup(), and the two checks follow different…
- [Medium] sctp: per-packet fl6_sock_lookup() in sctp_v6_xmit() regresses
  TX performance

--

sctp: validate flow labels on transmit

This patch adds a fl6_sock_lookup() check of the cached transport flow
label in sctp_v6_xmit(). The check is not gated on IPV6_FLOWINFO_SEND.
If the lookup fails, the dst and skb are released and -EINVAL is
returned before either the direct or the UDP-encapsulated transmit path
runs.

> diff --git a/net/sctp/ipv6.c b/net/sctp/ipv6.c
> index ad5c951efdf06..679cfaafc1d0c 100644
> --- a/net/sctp/ipv6.c
> +++ b/net/sctp/ipv6.c
> @@ -235,6 +235,18 @@ static int sctp_v6_xmit(struct sk_buff *skb, struct sctp_transport *t)
>  	if (t->dscp & SCTP_DSCP_SET_MASK)
>  		tclass = t->dscp & SCTP_DSCP_VAL_MASK;
>  
> +	if (fl6->flowlabel & IPV6_FLOWLABEL_MASK) {
> +		struct ip6_flowlabel *flowlabel;
> +
> +		flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);

[Severity: Medium]
Is a lease lookup on every transmitted packet intended here?

sctp_packet_transmit() calls tp->af_specific->sctp_xmit() once per
packet. Once ipv6_flowlabel_exclusive is enabled and
flowlabel_has_excl is set in the netns, every IPv6 SCTP packet with an
explicit label goes through __fl6_sock_lookup(). Any exclusive,
process, user or option-carrying lease sets that flag, including one
taken by the SCTP application itself, and nothing clears it.

__fl6_sock_lookup() does the following on each call:

 - takes rcu_read_lock()
 - walks inet_sk(sk)->ipv6_fl_list, which holds up to FL_MAX_PER_SOCK
   entries, or more with CAP_NET_ADMIN
 - does atomic_inc_not_zero(&fl->users)
 - writes fl->lastuse = jiffies unconditionally

fl6_sock_release() then immediately does atomic_dec(&fl->users).
sctp_v6_xmit() never uses the returned object. The only result is the
pass/fail decision, which is the same for every packet on that
transport until the label changes.

The cost is worse for IPV6_FL_S_PROCESS and IPV6_FL_S_USER leases.
ipv6_flowlabel_get() links every sharing socket to the same struct
ip6_flowlabel. Concurrent senders on different CPUs would then bounce
the cachelines holding fl->users and fl->lastuse on every packet.

The other connected IPv6 users check the lease once, when the route
is set up, not per packet. That covers tcp_v6_connect(),
ip6_datagram_dst_update() for connected UDP, and sctp_v6_get_dst()
itself. In SCTP, t->fl.u.ip6.flowlabel is filled in from t->flowlabel
in sctp_v6_get_dst(). t->flowlabel only changes on control paths
(peer params setsockopt, peer address addition, sendmsg address
handling).

Could the check be done on those paths instead? Dropping the SNDFLOW
gate in sctp_v6_get_dst() and refreshing the route when the label
changes would be one option. The commit message does not mention the
per-packet cost. If it is accepted deliberately, please say so and
include some numbers.

[Severity: High]
Does this check also reject labels that nobody else has leased?

fl6_sock_lookup() does not check whether another socket holds the label
exclusively. It only looks for the label on this socket's own
ipv6_fl_list:

include/net/ipv6.h:fl6_sock_lookup() {
	if (static_branch_unlikely(&ipv6_flowlabel_exclusive.key) &&
	    READ_ONCE(sock_net(sk)->ipv6.flowlabel_has_excl))
		return __fl6_sock_lookup(sk, label) ? : ERR_PTR(-ENOENT);

	return NULL;
}

fl_create() sets flowlabel_has_excl for any exclusive, process-, user- or
option-carrying lease, and nothing clears it:

net/ipv6/ip6_flowlabel.c:fl_create() {
    ...
	if (fl_shared_exclusive(fl) || fl->opt) {
		WRITE_ONCE(sock_net(sk)->ipv6.flowlabel_has_excl, 1);
		static_branch_deferred_inc(&ipv6_flowlabel_exclusive);
	}
    ...
}

An unprivileged user in the netns can call
setsockopt(IPV6_FLOWLABEL_MGR) with IPV6_FL_F_CREATE and IPV6_FL_S_EXCL
on any unrelated label. After that, any SCTP-over-IPv6 association that
set a label with SPP_IPV6_FLOWLABEL or sin6_flowinfo, without leasing it
on its own socket, would have every outgoing packet dropped here. That
includes INIT, DATA, SACK, HEARTBEAT and ABORT.

This happens even when no other socket holds that particular label.
Before this patch these sockets worked with SNDFLOW off. The comment
above sctp_setsockopt_peer_addr_params() documents spp_ipv6_flowlabel as:

 *                     label.  This setting has precedence over any IPv6-layer
 *                     setting.

The commit message describes the problem as transmitting "a label
exclusively leased to another socket". The testing notes say "the
no-exclusive-lease path remained unchanged". Are these descriptions
accurate, given that conflict-free unleased labels are now rejected
whenever any exclusive lease exists anywhere in the netns?

[Severity: Medium]
When SNDFLOW is off, should SCTP ignore sin6_flowinfo, as the other IPv6
transmit paths do?

udpv6_sendmsg(), rawv6_sendmsg(), l2tp_ip6 and tcp_v6_connect() only read
sin6_flowinfo when SNDFLOW is set:

net/ipv6/udp.c:udpv6_sendmsg() {
    ...
		if (inet6_test_bit(SNDFLOW, sk)) {
			fl6->flowlabel = sin6->sin6_flowinfo&IPV6_FLOWINFO_MASK;
    ...
}

sctp_assoc_add_peer() copies any non-zero sin6_flowinfo into
peer->flowlabel without checking SNDFLOW. The sendv cmsg path in
net/sctp/socket.c behaves the same way:

net/sctp/associola.c:sctp_assoc_add_peer() {
    ...
	if (addr->sa.sa_family == AF_INET6) {
		__be32 info = addr->v6.sin6_flowinfo;

		if (info) {
			peer->flowlabel = ntohl(info & IPV6_FLOWLABEL_MASK);
			peer->flowlabel |= SCTP_FLOWLABEL_SET_MASK;
    ...
}

Take an application that leaves SNDFLOW off and passes a stale
sin6_flowinfo to connect(), sendmsg() or connectx(). With this patch it
keeps working on UDP, TCP and raw sockets. On SCTP, every packet to that
peer is dropped once any exclusive lease exists in the netns.

For the sin6_flowinfo case, would gating the copy in sctp_assoc_add_peer()
on SNDFLOW match the other protocols and avoid this?

[Severity: High]
What happens here for associations that accept() or peeloff has moved to
a new socket?

skb->sk is the socket that currently owns the association.
sctp_clone_sock() does not copy the lease list to the new socket:

net/sctp/socket.c:sctp_clone_sock() {
    ...
		newinet->pinet6 = &((struct sctp6_sock *)newsk)->inet6;
		newinet->ipv6_fl_list = NULL;
    ...
}

sctp_assoc_migrate() then sets assoc->base.sk = newsk. The transports
keep their cached t->fl.u.ip6.flowlabel. That value came from
sp->flowlabel -> asoc->flowlabel -> peer->flowlabel, or from
sin6_flowinfo.

Now consider a TCP-style listener that correctly leases label L with
IPV6_FL_S_EXCL, which also sets flowlabel_has_excl, and then sets
SPP_IPV6_FLOWLABEL=L. After accept():

sctp_packet_transmit()
  sctp_v6_xmit()                   /* skb->sk == newsk */
    fl6_sock_lookup(newsk, L)
      __fl6_sock_lookup()          /* newsk->ipv6_fl_list is empty */
      returns ERR_PTR(-ENOENT)
    kfree_skb(skb)

Wouldn't every packet on the accepted or peeled-off association be
dropped, even though the application leased the label correctly? For
comparison, TCP does not re-check leases on the child sockets created by
tcp_v6_syn_recv_sock().

> +		if (IS_ERR(flowlabel)) {
> +			dst_release(dst);
> +			kfree_skb(skb);
> +			return -EINVAL;

[Severity: Medium]
Does anything ever see this -EINVAL?

The only caller, sctp_packet_transmit(), uses the return value only to
decide whether to clear dst_pending_confirm, and it always returns 0:

net/sctp/output.c:sctp_packet_transmit() {
    ...
	if (tp->af_specific->sctp_xmit(head, tp) >= 0 &&
	    tp->dst_pending_confirm)
		tp->dst_pending_confirm = 0;
    ...
}

The label was accepted earlier with no error. sctp_apply_peer_addr_params()
stores spp_ipv6_flowlabel without a lease lookup, and
sctp_assoc_add_peer() stores sin6_flowinfo the same way.

So setsockopt() or connect() succeeds, and then every packet is freed
here. The chunks are retransmitted and dropped until the association
times out and aborts. No MIB counter is incremented either. The
!tp->dst drop in sctp_packet_transmit() does count one:

	if (!tp->dst) {
		IP_INC_STATS(sock_net(sk), IPSTATS_MIB_OUTNOROUTES);
		kfree_skb(head);
		goto out;
	}

udpv6_sendmsg(), rawv6_sendmsg() and tcp_v6_connect() return -EINVAL for
this condition directly from the syscall. Should SCTP report the
rejection to userspace, or at least count it?

[Severity: Medium]
The same transport label is now checked twice with fl6_sock_lookup(),
under different policies. sctp_v6_get_dst() still checks only when
SNDFLOW is set:

net/sctp/ipv6.c:sctp_v6_get_dst() {
    ...
	if (inet6_test_bit(SNDFLOW, sk) &&
	    (fl6->flowlabel & IPV6_FLOWLABEL_MASK)) {
		struct ip6_flowlabel *flowlabel;

		flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);
		if (IS_ERR(flowlabel))
			goto out;
		fl6_sock_release(flowlabel);
	}
    ...
}

When that check fails, t->dst stays NULL. sctp_packet_transmit() then
drops the packet and counts IPSTATS_MIB_OUTNOROUTES. With SNDFLOW off, the
new check in sctp_v6_xmit() drops the same unleased label with -EINVAL
and no counter.

With SNDFLOW on, a failing label never reaches the new check because
routing has already failed. Should the two checks be reconciled, so the
same violation is handled and counted the same way whatever SNDFLOW is
set to?

> +		}
> +		fl6_sock_release(flowlabel);
> +	}
> +

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214142903.790373-1-foresthhys%40163.com
