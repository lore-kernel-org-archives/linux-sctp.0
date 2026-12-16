Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380443;
	b=zAy1dGsEo3yh2Nn/jhWdW5ifxi1sjj3QJBVAlnEFtKlb0YIk8AtkL3p+fCfX/ctolUbk
	 YaGQHaABg+Y9RkecXbNEgedj26Ljwg159XXyKvJA/MMx5GEZW2vBCxcX/moQ2tzqs7Now
	 tZfg5rlvchTWNivpX95n1T5vfrvxZKGoDEz0P5e5C7dXjLIGniYx1jLQQ4gfcEBM9yEDu
	 SJzUFAr77gZ0ijsOdXtxbhj3muUhaWZvTmZellMMpv0Y1Otf+wKvCMmoGjP8Q4lzgAeEJ
	 30TldZX8gT2nC0GgHFr7epapUs8A3S1yYTHaWRlyBc0uZd2B/sYItPg538tGh/iJzzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380443;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=D50+Rmuz2AyVd9DO0PaUxoFqV/2AGQn2fwQDLTiFO0s=;
	b=C07WibOiTY8SDbIAyzV1VKWP52GGw0gUu1wV3ZAAVkdknthfF1etdCCJZNcujlQ0ObRO
	 iwDCz2QXYnxhoFRtwwVl7UBJt30gFs2c7YNvUJkZmu4fLvr1iqH7IHErWNzCMqL/KGfb2
	 rv9NeT6MIEcMq//C9IxOynl9QAhwCAl1Avvet8N5WLB9Ftonk8cLeEwxWh7HoOKmOQKN4
	 w41sUmYLK2pKQrMyog0pODOFPXWkl6riboOMRTYTHqAQXDeDVxg5uQhIKtJcZWWnLC0wz
	 UI9cDxhqLLMWBQEQJ5+b3SEexrW0i9F0d05JR34+HkUp8fGd+g+d15bGldHUUMyIqag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NllqqYE4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D16D606A31D;
	Wed, 16 Dec 2026 00:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NllqqYE4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216B21F00936;
	Wed, 16 Dec 2026 00:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380442;
	bh=D50+Rmuz2AyVd9DO0PaUxoFqV/2AGQn2fwQDLTiFO0s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NllqqYE47Iynhu7ExmeWC0uYaR+yfMdlMZMqsF9+3Y1bcYWdNXOjwEj979LScLUVw
	 QLdXzPcyTxFfxQ4NKOYD6VRSx70I7XegrG2m4N3cbEveWgd5XUymW77kgscxbFilBf
	 /v4deqNiRXvm+zJ3WsSqsQh2/BIljIFk+aVkoZbg+iNvB4Y389cr8HxBTb4bo4oeI5
	 R0+g9edaxV5uTViyOF3zK73qqnebnm2j+v5cwyZfVGenu9CiHPSyJyq1UxR+33psrk
	 +KWgxlj9t8cB+UPmYiRqJKbdehPywJ7GUe7gYW/XdF0zpTuvUBU8TqT7PhqoOtTISJ
	 SKid5TG9acXzg==
Subject: Re: [PATCH net] sctp: auth: discard packet after delayed AUTH failure
From: netdev-bot+sashiko@kernel.org
To: Jeremy.Jean@oss.cyber.gouv.fr
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 16 Dec 2026 00:20:41 +0000
Message-ID: <179738044167.3136.17815725644617485927@kernel.org>
In-Reply-To: <20261213141916.3880967-2-Jeremy.Jean@oss.cyber.gouv.fr>
References: <20261213141916.3880967-2-Jeremy.Jean@oss.cyber.gouv.fr>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix leaves collision case 'C' unprotected.
- [Medium] sctp: sctp_auth_chunk_verify() checks ep->auth_enable instead
  of auth_capable
- [Low] The first hunk switches the AUTH-capability test in
  sctp_auth_chunk_verify() from net->sctp.auth_enable to…
- [Low] After this patch, sctp_auth_chunk_verify()
  (net/sctp/sm_statefuns.c:640) no longer reads its `struct net *net`…

--

sctp: auth: discard packet after delayed AUTH failure

With this patch, the duplicate COOKIE ECHO handlers for actions A, B and
D call sctp_sf_pdiscard() when the delayed AUTH check fails, so the rest
of the packet is dropped. sctp_auth_chunk_verify() now checks
asoc->ep->auth_enable instead of net->sctp.auth_enable.

> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index 6a4205de0aa69..1d992be397550 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -653,7 +653,7 @@ static bool sctp_auth_chunk_verify(struct net *net, struct sctp_chunk *chunk,
>  	 */
>  
>  	/* Make sure that we and the peer are AUTH capable */
> -	if (!net->sctp.auth_enable || !asoc->peer.auth_capable)
> +	if (!asoc->ep->auth_enable || !asoc->peer.auth_capable)
>  		return false;

[Severity: Medium]
Can asoc->ep->auth_enable disagree with what was negotiated for an
association that already exists?

asoc->peer.auth_capable is only set in sctp_process_ext_param() when
asoc->ep->auth_enable was set while the INIT or INIT ACK was processed.
sctp_process_init() clears it again if the peer did not send RANDOM and
HMAC-ALGO. So the endpoint test does not seem to add anything over the
auth_capable test. There are, however, at least two ways for the
endpoint bit to change after the association is up.

On accept() and peeloff, sctp_clone_sock() gets a fresh endpoint from
sctp_endpoint_new(), and sctp_endpoint_init() takes auth_enable from
net->sctp.auth_enable. As far as I can see, neither sctp_clone_sock()
nor sctp_sock_migrate() copies oldsp->ep->auth_enable. Then
sctp_assoc_migrate() points asoc->ep at the new endpoint. A socket that
enabled AUTH with SCTP_AUTH_SUPPORTED while the sysctl was 0 ends up
with peer.auth_capable set but asoc->ep->auth_enable clear.

On a one-to-many socket, setsockopt(SCTP_AUTH_SUPPORTED) with
SCTP_FUTURE_ASSOC and a value of 0 clears ep->auth_enable in
sctp_setsockopt_auth_supported(). Associations that already negotiated
AUTH keep using it.

In both cases, a correctly authenticated duplicate COOKIE ECHO handled
by sctp_sf_do_dupcook_d() fails sctp_auth_chunk_verify(), because that
path checks the existing asoc. With the new sctp_sf_pdiscard() call,
any DATA or control chunks bundled after it are dropped as well. The
second case worked before this patch, because net->sctp.auth_enable
stayed at 1.

sctp_sf_eat_auth() only checks asoc->peer.auth_capable for ordinary
AUTH chunks. Would it be enough to do the same here and drop the
auth_enable test, rather than switching it to the endpoint bit?

[Severity: Low]
The commit message says "Use the endpoint AUTH setting for the delayed
check". However, sctp_auth_chunk_verify() is also called from the
first-time COOKIE ECHO path:

net/sctp/sm_statefuns.c:sctp_sf_do_5_1D_ce() {
    ...
	if (!sctp_auth_chunk_verify(net, chunk, new_asoc)) {
		sctp_association_free(new_asoc);
		return sctp_sf_pdiscard(net, ep, asoc, type, arg, commands);
	}
    ...
}

Before this patch, this check always failed for a socket that turned on
AUTH with SCTP_AUTH_SUPPORTED while the sysctl was 0, or whose sysctl
was cleared later. The packet was then dropped. Now the HMAC is actually
verified, both in the initial handshake and for duplicate cookies.

The change itself looks correct. Could the commit message explain why it
is needed? Is the reason that, without it, the new whole-packet discard
would drop legitimate restart or collision packets in that setup?

Since this is going to stable, could the message also say that
sctp_sf_do_5_1D_ce() behaves differently now?

[Severity: Low]
This isn't a bug, but after this change sctp_auth_chunk_verify() no
longer uses its net argument. Its four callers still pass it:
sctp_sf_do_5_1D_ce(), sctp_sf_do_dupcook_a(), sctp_sf_do_dupcook_b() and
sctp_sf_do_dupcook_d().

Could the parameter be dropped, maybe in a follow-up cleanup so that the
stable fix stays small?

[ ... ]

> @@ -2130,7 +2134,9 @@ static enum sctp_disposition sctp_sf_do_dupcook_d(
>  	 */
>  
>  	if (!sctp_auth_chunk_verify(net, chunk, asoc))
> -		return SCTP_DISPOSITION_DISCARD;
> +		return sctp_sf_pdiscard(net, ep, asoc,
> +					SCTP_ST_CHUNK(SCTP_CID_COOKIE_ECHO),
> +					chunk, commands);

[Severity: Medium]
With A, B and D fixed, does collision case C still leave the packet
marked as authenticated?

When AUTH is followed by COOKIE ECHO, sctp_assoc_bh_rcv() sets
chunk->auth before the HMAC is checked:

net/sctp/associola.c:sctp_assoc_bh_rcv() {
    ...
			if (next_hdr->type == SCTP_CID_COOKIE_ECHO) {
				chunk->auth_chunk = skb_clone(chunk->skb,
							      GFP_ATOMIC);
				...
				chunk->auth = 1;
				continue;
			}
    ...
}

sctp_inq_pop() clears chunk->auth only when a new packet starts. The flag
therefore stays set for the rest of the packet unless pdiscard is set.

sctp_sf_do_dupcook_c() never calls sctp_auth_chunk_verify() and never
queues SCTP_CMD_DISCARD_PACKET:

net/sctp/sm_statefuns.c:sctp_sf_do_dupcook_c() {
	/* The cookie should be silently discarded.
	 * The endpoint SHOULD NOT change states and should leave
	 * any timers running.
	 */
	return SCTP_DISPOSITION_DISCARD;
}

Deleting the temporary new_asoc at the end of sctp_sf_do_5_2_4_dupcook()
doesn't set pdiscard either. At that point the interpreter's asoc is
new_asoc, not chunk->asoc:

net/sctp/sm_sideeffect.c:sctp_cmd_interpreter() {
    ...
		case SCTP_CMD_DELETE_TCB:
			...
			if (event_type == SCTP_EVENT_T_CHUNK &&
			    chunk->asoc == asoc)
				chunk->pdiscard = 1;
    ...
}

So chunks bundled after a case C COOKIE ECHO would get past this check
in sctp_assoc_bh_rcv() without a verified HMAC:

		if (sctp_auth_recv_cid(subtype.chunk, asoc) && !chunk->auth)
			continue;

sctp_unpack_cookie() requires the packet vtag to match the cookie's
my_vtag, and case C requires that value to differ from asoc->c.my_vtag.
Because of this, the per-chunk sctp_vtag_verify() checks in the handlers
for protected chunks seem to drop these chunks today.

That vtag check would be the only protection left, though, and the
commit message says this kind of hole is closed.

Could the delayed check be done once in sctp_sf_do_5_2_4_dupcook()
before the switch on action? Alternatively, sctp_sf_do_dupcook_c() could
call sctp_sf_pdiscard() when chunk->auth_chunk is set.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213141916.3880967-2-Jeremy.Jean%40oss.cyber.gouv.fr
