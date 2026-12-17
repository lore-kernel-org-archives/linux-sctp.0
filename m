Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491931;
	b=FVTxuk37VNXNf0lOfY5p3cJqJMUPmUAzRmqOUe1X4n0PVYRKvXw5AG/P/0hL7Rb5NTuw
	 fEzKGuJs6my3UmE/bt8Kg/r7ESXRVDWfxbkbRtPECXAgKLcCCG21wuEwJur5zPxRiF/jW
	 m3ItGaxfnwV9Dl2j1w26jQYzxajmJ39EgysvckPnybGBi2jhDZx0sex/ta4dd1h6jKnpc
	 sr+kUIuHz8H2NxFiYOALqTmtSaiIVf0KoqPOpnb4oxUvH/PFgnNZ3B+4RmgLtBcA8Y3lA
	 mK58+C/BET7tXFgNCFFlLFGTP/rSdp6fTHEZP+lijxlpg4vJomas0vsci+1hrH9G1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491931;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hDaMlAiCMZoV3BiWRbCY7WoAC+q2dUoRjJEPFrE8gn8=;
	b=vUHAmxGqNC8+tBT/LR9T9V8xL4+SjrkYYVUGrIxDUYEVrmF7NopoFrrRbPk+88qe5l16
	 Yf2/j+KsooJS/RIdZ7f+ZkSYXpJGIgkrwLhncTUpm6kgnsu9nsgd4W6c70hoG5lHXV+y+
	 JgBOj37pHQaZL8LeQjimh5tKCpjlVvwseysrvN1+rgNrDoLyU2D1spRyzndX2F1YWBCdD
	 87erfs1Fi0JXxWG+gZ23jvktzd4UGW6RR5oMIZfr2CQi/3td2go7xD5zZxb1a0xktCxLM
	 M5QWgbA9mNBi7LUO6aySOli0OA324aXItdzZtPq4lYkjspN+enoumuxbPctALRDSSKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOdEnj5q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01953606A31D;
	Thu, 17 Dec 2026 07:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOdEnj5q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111521F00936;
	Thu, 17 Dec 2026 07:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491930;
	bh=hDaMlAiCMZoV3BiWRbCY7WoAC+q2dUoRjJEPFrE8gn8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bOdEnj5qmuWzvU3bQj2tnGCWxLkt0ADd0aMg/+uiFY++uq3j9GYvBJVb6QIkOogNR
	 MnehbAXF1PEhT/ILGvqxnNzv7ETwGhDr8xKzAQZAFOFg2nD/D1lL1Jtb8u4zaYPMfY
	 Q3ib/FAdRlYjiyy2n5D5VcpI6UDCrPS/ukqrBiCiWzWYitoAGFxubCqSHw4PCvd7L9
	 BMLe4zDuI/48XprODSW+Jex3kJXewSxzaEV9cwcApi0ISZU4Njp3GxNPPxabiRdrha
	 J6WcKvKK3Lru9iPiINUrPIvIxtLwjWqc3jw8KAabHwOO+Ru7Ye4j1AisObE5dRPX+1
	 HoBq3Oyzd51Pw==
Subject: Re: [PATCH RESEND] sctp: validate flow labels on transmit
From: netdev-bot+sashiko@kernel.org
To: foresthhys@163.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 07:18:49 +0000
Message-ID: <179749192960.3147.5892826658976727253@kernel.org>
In-Reply-To: <20261214161645.951042-1-foresthhys@163.com>
References: <20261214161645.951042-1-foresthhys@163.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new check in sctp_v6_xmit() (net/sctp/ipv6.c:238-248) is too
  broad, and an unprivileged local user can use it to black-hole other…
- [Medium] Associations moved to a new socket by accept() or peeloff can
  no longer transmit when they use a label that was legitimately leased…
- [Medium] The commit message says the patch makes SCTP "fail with
  -EINVAL when the lease lookup fails".
- [Low] net/sctp/ipv6.c now holds two lease checks on the same label that
  disagree.

--

sctp: validate flow labels on transmit

This commit adds a flow label lease check to sctp_v6_xmit(). The check
runs whatever IPV6_FLOWINFO_SEND is set to. If fl6_sock_lookup() fails
for the cached transport flow label, the dst and skb are released and
-EINVAL is returned. The existing check in sctp_v6_get_dst() is still
gated on SNDFLOW.

> diff --git a/net/sctp/ipv6.c b/net/sctp/ipv6.c
> index ad5c951efdf06..679cfaafc1d0c 100644
> --- a/net/sctp/ipv6.c
> +++ b/net/sctp/ipv6.c
> @@ -235,6 +235,18 @@ static int sctp_v6_xmit(struct sk_buff *skb, struct sctp_transport *t)
>  	if (t->dscp & SCTP_DSCP_SET_MASK)
>  		tclass = t->dscp & SCTP_DSCP_VAL_MASK;
>  
> +	if (fl6->flowlabel & IPV6_FLOWLABEL_MASK) {

[Severity: Low]
This isn't a bug, but net/sctp/ipv6.c now has two lease checks on the
same label, and they are gated differently. sctp_v6_get_dst() still has:

	if (inet6_test_bit(SNDFLOW, sk) &&
	    (fl6->flowlabel & IPV6_FLOWLABEL_MASK)) {
		...
		flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);
		if (IS_ERR(flowlabel))
			goto out;

With SNDFLOW set, the label is checked twice, and each check fails in a
different way. The get_dst check leaves t->dst unset, which
sctp_packet_transmit() counts as OUTNOROUTES. The new check calls
kfree_skb() on each packet. With SNDFLOW clear, only the new check runs.

Should the two checks be unified so the file applies one policy?

> +		struct ip6_flowlabel *flowlabel;
> +
> +		flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);

[Severity: High]
Can an unprivileged local user use this check to black-hole other users'
SCTP/IPv6 associations?

fl6_sock_lookup() only searches the calling socket's own ipv6_fl_list:

include/net/ipv6.h:fl6_sock_lookup() {
	if (static_branch_unlikely(&ipv6_flowlabel_exclusive.key) &&
	    READ_ONCE(sock_net(sk)->ipv6.flowlabel_has_excl))
		return __fl6_sock_lookup(sk, label) ? : ERR_PTR(-ENOENT);
	...
}

It doesn't check whether another socket actually holds the label
exclusively.

fl_create() sets the netns flag for any EXCL, PROCESS or USER share
label, or any label with options. There is no capability check, and
nothing clears the flag:

net/ipv6/ip6_flowlabel.c:fl_create() {
	...
	if (fl_shared_exclusive(fl) || fl->opt) {
		WRITE_ONCE(sock_net(sk)->ipv6.flowlabel_has_excl, 1);
		static_branch_deferred_inc(&ipv6_flowlabel_exclusive);
	}
	...
}

So the sequence would be:

1. A victim socket sets a label with SNDFLOW off and no lease. The label
   comes either from SPP_IPV6_FLOWLABEL in sctp_apply_peer_addr_params()
   or from sin6_flowinfo in sctp_assoc_add_peer().
2. Any process in the same netns calls setsockopt(IPV6_FLOWLABEL_MGR,
   IPV6_FL_A_GET | IPV6_FL_F_CREATE) on any label, with
   flr_share = IPV6_FL_S_EXCL.
3. Every INIT, DATA, SACK, HEARTBEAT and ABORT the victim sends is now
   freed here. This includes associations that are already established.

Before this patch, these associations worked with SNDFLOW off.

This also rejects labels nobody has leased, including labels in the
RFC 6437 stateless range. ipv6_flowlabel_get() refuses to lease those
when flowlabel_state_ranges is set:

	if (READ_ONCE(net->ipv6.sysctl.flowlabel_state_ranges) &&
	    (freq->flr_label & IPV6_FLOWLABEL_STATELESS_FLAG))
		return -ERANGE;

An SCTP socket using such a label can therefore never pass this check.

Would it be more precise to reject only labels that another socket
actually holds exclusively?

[Severity: Medium]
Does this break associations moved to a new socket by accept() or
peeloff, when the parent socket legitimately leased the label?

sctp_clone_sock() starts the new socket with no leases:

	newinet->ipv6_fl_list = NULL;

sctp_sock_migrate()->sctp_assoc_migrate() then moves the association. It
keeps asoc->flowlabel, t->flowlabel and the cached
t->fl.u.ip6.flowlabel, so skb->sk here is the new socket.

The parent created an exclusive lease, so flowlabel_has_excl and the
static key are both set. fl6_sock_lookup(newsk, label) then returns
ERR_PTR(-ENOENT) on every packet.

For an IPV6_FL_S_EXCL label, the new socket has no way to recover.
Requesting the same label through IPV6_FLOWLABEL_MGR fails with -EPERM
in ipv6_flowlabel_get():

	if (fl1->share == IPV6_FL_S_EXCL ||

So this seems to drop the lease holder's own traffic. Before this patch,
with SNDFLOW off, this case worked.

> +		if (IS_ERR(flowlabel)) {
> +			dst_release(dst);
> +			kfree_skb(skb);
> +			return -EINVAL;

[Severity: Medium]
The commit message says:

    Release the clone and skb and fail with -EINVAL when
    the lease lookup fails; release a successful lookup before sending.

Does the -EINVAL reach anyone? The only caller of ->sctp_xmit() is
sctp_packet_transmit(). It uses the return value only for
dst_pending_confirm, and it always returns 0:

net/sctp/output.c:sctp_packet_transmit() {
	...
	if (tp->af_specific->sctp_xmit(head, tp) >= 0 &&
	    tp->dst_pending_confirm)
		tp->dst_pending_confirm = 0;
	...
	return 0;
}

setsockopt(SPP_IPV6_FLOWLABEL), connect(), and sendmsg() with
sin6_flowinfo all still succeed. The skbs are then freed here with
SKB_DROP_REASON_NOT_SPECIFIED. INIT or DATA is retransmitted until
max_init_attempts or pathmaxrxt runs out, and then the association
aborts.

IPv6 UDP and raw sockets reject the same case synchronously at sendmsg
time.

Could the commit message describe this silent drop? It could also
mention that established associations can start failing once an
exclusive label exists in the netns. The testing notes only cover the
case where no exclusive lease exists.

The enforcement lasts only while some exclusive or option-carrying label
exists on the system, because fl_free() drops the deferred static key.

The existing SNDFLOW-gated check in sctp_v6_get_dst() also fails
silently. This patch extends that silent failure to the default case
where SNDFLOW is off.

> +		}
> +		fl6_sock_release(flowlabel);
> +	}
> +

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214161645.951042-1-foresthhys%40163.com
